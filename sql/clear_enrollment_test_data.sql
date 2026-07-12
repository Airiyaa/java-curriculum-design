-- 清理student1的所有选课记录（方便测试）
USE sgm_enrollment;

-- 查看当前student1(ID=3)的选课记录
SELECT id, student_id, teaching_class_id, status, enroll_time, drop_time 
FROM enrollment 
WHERE student_id = 3;

-- 删除student1的所有选课记录
DELETE FROM enrollment WHERE student_id = 3;

-- 验证删除结果
SELECT COUNT(*) as remaining_records FROM enrollment WHERE student_id = 3;
