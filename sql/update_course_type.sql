-- 检查课程表中的课程类型数据
SELECT id, course_code, course_name, course_type, credits 
FROM sgm_course.course 
LIMIT 10;

-- 如果 course_type 为空，执行以下更新
UPDATE sgm_course.course SET course_type = '必修' WHERE id <= 3;
UPDATE sgm_course.course SET course_type = '选修' WHERE id > 3;

-- 验证更新
SELECT id, course_name, course_type FROM sgm_course.course;
