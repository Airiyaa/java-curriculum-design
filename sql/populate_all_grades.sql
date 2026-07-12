-- ==========================================
-- 根据选课记录批量生成所有学生的样例成绩
-- 执行前请确认：
--   1. sgm_grade.grade 表已存在（可通过 sql/sgm_grade_init.sql 创建）
--   2. sgm_enrollment.enrollment 中已包含学生的选课记录
-- 脚本作用：
--   - 为每个选课记录生成一次成绩（若已存在则更新）
--   - 成绩值基于 CRC32 哈希生成，保证稳定可重复
--   - 自动计算总评与等级
-- ==========================================

USE sgm_grade;

START TRANSACTION;

INSERT INTO grade (
    student_id,
    teaching_class_id,
    regular_score,
    midterm_score,
    final_score,
    total_score,
    grade_level,
    remark
)
SELECT
    e.student_id,
    e.teaching_class_id,
    ROUND(60 + (CRC32(CONCAT(e.student_id, '-', e.teaching_class_id, '-regular')) % 4000) / 100.0, 2) AS regular_score,
    ROUND(60 + (CRC32(CONCAT(e.student_id, '-', e.teaching_class_id, '-midterm')) % 4000) / 100.0, 2) AS midterm_score,
    ROUND(60 + (CRC32(CONCAT(e.student_id, '-', e.teaching_class_id, '-final')) % 4000) / 100.0, 2) AS final_score,
    NULL AS total_score,
    NULL AS grade_level,
    CONCAT('auto-generated (status=', e.status, ')') AS remark
FROM sgm_enrollment.enrollment e
LEFT JOIN grade g
  ON g.student_id = e.student_id
 AND g.teaching_class_id = e.teaching_class_id
WHERE g.id IS NULL
  AND e.student_id IS NOT NULL
  AND e.teaching_class_id IS NOT NULL;

-- 对于已有成绩的记录执行更新，保持与上方逻辑一致
UPDATE grade g
JOIN sgm_enrollment.enrollment e
  ON g.student_id = e.student_id
 AND g.teaching_class_id = e.teaching_class_id
SET g.regular_score = ROUND(60 + (CRC32(CONCAT(e.student_id, '-', e.teaching_class_id, '-regular')) % 4000) / 100.0, 2),
    g.midterm_score = ROUND(60 + (CRC32(CONCAT(e.student_id, '-', e.teaching_class_id, '-midterm')) % 4000) / 100.0, 2),
    g.final_score   = ROUND(60 + (CRC32(CONCAT(e.student_id, '-', e.teaching_class_id, '-final')) % 4000) / 100.0, 2),
    g.remark        = CONCAT('auto-generated (status=', e.status, ')');

-- 计算总评成绩（30% 平时 + 30% 期中 + 40% 期末）
UPDATE grade
SET total_score = ROUND(
        COALESCE(regular_score, 0) * 0.30 +
        COALESCE(midterm_score, 0) * 0.30 +
        COALESCE(final_score, 0) * 0.40,
        2
    );

-- 根据总评成绩自动生成等级
UPDATE grade
SET grade_level = CASE
        WHEN total_score >= 90 THEN 'A'
        WHEN total_score >= 80 THEN 'B'
        WHEN total_score >= 70 THEN 'C'
        WHEN total_score >= 60 THEN 'D'
        ELSE 'F'
    END;

COMMIT;

-- 查看生成的成绩行数以及示例内容
SELECT COUNT(*) AS total_grade_records FROM grade;
SELECT student_id,
       teaching_class_id,
       regular_score,
       midterm_score,
       final_score,
       total_score,
       grade_level,
       remark,
       update_time
FROM grade
ORDER BY student_id, teaching_class_id
LIMIT 100;
