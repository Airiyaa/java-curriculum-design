-- ==========================================
-- 学生成绩样例数据填充脚本
-- 执行前请确保 sgm_grade 数据库以及 grade 表已创建
-- 可使用 MySQL Workbench 或 mysql 客户端运行本脚本
-- ==========================================

USE sgm_grade;

START TRANSACTION;

-- 1. 插入 / 更新学生成绩数据
--    如果成绩已存在（student_id + teaching_class_id 唯一），会自动更新最新分数
INSERT INTO grade (
    student_id,
    teaching_class_id,
    regular_score,
    midterm_score,
    final_score,
    total_score,
    grade_level,
    remark
) VALUES
    (3, 6, 86.00, 88.00, 92.00, NULL, NULL, 'student1-操作系统-2024秋1班'),
    (3, 8, 84.00, 87.00, 90.00, NULL, NULL, 'student1-计算机网络-2024秋1班'),
    (4, 7, 78.00, 81.00, 85.00, NULL, NULL, 'student2-操作系统-2024秋2班'),
    (4, 9, 88.00, 85.00, 91.00, NULL, NULL, 'student2-人工智能导论-2024秋1班'),
    (5, 10, 92.00, 89.00, 94.00, NULL, NULL, 'student3-Web开发技术-2024秋1班'),
    (5, 11, 80.00, 82.00, 86.00, NULL, NULL, 'student3-大数据处理-2024秋1班')
ON DUPLICATE KEY UPDATE
    regular_score = VALUES(regular_score),
    midterm_score = VALUES(midterm_score),
    final_score = VALUES(final_score),
    total_score = VALUES(total_score),
    grade_level = VALUES(grade_level),
    remark = VALUES(remark),
    update_time = CURRENT_TIMESTAMP;

-- 2. 计算总评成绩（30% 平时 + 30% 期中 + 40% 期末）
UPDATE grade
SET total_score = ROUND(
        COALESCE(regular_score, 0) * 0.30 +
        COALESCE(midterm_score, 0) * 0.30 +
        COALESCE(final_score, 0) * 0.40,
        2
    )
WHERE total_score IS NULL;

-- 3. 根据总评成绩生成等级
UPDATE grade
SET grade_level = CASE
        WHEN total_score >= 90 THEN 'A'
        WHEN total_score >= 80 THEN 'B'
        WHEN total_score >= 70 THEN 'C'
        WHEN total_score >= 60 THEN 'D'
        ELSE 'F'
    END
WHERE grade_level IS NULL;

COMMIT;

-- 4. 查询插入结果
SELECT id,
       student_id,
       teaching_class_id,
       regular_score,
       midterm_score,
       final_score,
       total_score,
       grade_level,
       remark,
       create_time,
       update_time
FROM grade
WHERE student_id IN (3, 4, 5)
ORDER BY student_id, teaching_class_id;
