-- ==========================================
-- 全量测试数据填充脚本
-- 说明：此脚本会为各个微服务数据库填充大量测试数据
-- 注意：此脚本需要在所有数据库初始化完成后运行
-- 使用方法：在Navicat中运行此脚本，或使用 mysql -u root -p < sql/populate_full_data.sql
-- ==========================================

-- 统一密码 hash (123456)
-- $2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu

-- ==========================================
-- 1. 填充用户数据 (sgm.users)
-- ==========================================
USE sgm;

-- 添加更多教师 (teacher2 - teacher5)
INSERT INTO `users` (`username`, `password`, `email`, `real_name`, `role`, `status`) VALUES
('teacher2', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'teacher2@example.com', '王教授', 'TEACHER', 1),
('teacher3', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'teacher3@example.com', '刘讲师', 'TEACHER', 1),
('teacher4', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'teacher4@example.com', '陈副教授', 'TEACHER', 1),
('teacher5', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'teacher5@example.com', '赵老师', 'TEACHER', 1);

-- 添加更多学生 (student2 - student20)
INSERT INTO `users` (`username`, `password`, `email`, `real_name`, `role`, `status`) VALUES
('student2', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student2@example.com', '张三', 'STUDENT', 1),
('student3', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student3@example.com', '李四', 'STUDENT', 1),
('student4', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student4@example.com', '王五', 'STUDENT', 1),
('student5', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student5@example.com', '赵六', 'STUDENT', 1),
('student6', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student6@example.com', '孙七', 'STUDENT', 1),
('student7', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student7@example.com', '周八', 'STUDENT', 1),
('student8', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student8@example.com', '吴九', 'STUDENT', 1),
('student9', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student9@example.com', '郑十', 'STUDENT', 1),
('student10', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student10@example.com', '钱十一', 'STUDENT', 1),
('student11', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student11@example.com', '孙十二', 'STUDENT', 1),
('student12', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student12@example.com', '李十三', 'STUDENT', 1),
('student13', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student13@example.com', '周十四', 'STUDENT', 1),
('student14', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student14@example.com', '吴十五', 'STUDENT', 1),
('student15', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student15@example.com', '郑十六', 'STUDENT', 1),
('student16', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student16@example.com', '王十七', 'STUDENT', 1),
('student17', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student17@example.com', '冯十八', 'STUDENT', 1),
('student18', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student18@example.com', '陈十九', 'STUDENT', 1),
('student19', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student19@example.com', '褚二十', 'STUDENT', 1),
('student20', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'student20@example.com', '卫二一', 'STUDENT', 1);

-- ==========================================
-- 2. 填充课程数据 (sgm_course.course)
-- ==========================================
USE sgm_course;

-- 添加更多课程
INSERT INTO `course` (`course_code`, `course_name`, `credits`, `hours`, `course_type`, `description`, `status`) VALUES
('CS302', '操作系统', 4.0, 64, '必修', '操作系统原理与设计', 1),
('CS303', '计算机网络', 3.5, 56, '必修', '计算机网络体系结构与协议', 1),
('CS401', '人工智能导论', 3.0, 48, '选修', '人工智能基本概念与算法', 1),
('CS402', 'Web开发技术', 3.0, 48, '选修', '前端与后端开发技术栈', 1),
('CS403', '大数据处理', 3.0, 48, '选修', '大数据存储与计算框架', 1);

-- ==========================================
-- 3. 填充教学班数据 (sgm_course.teaching_class)
-- ==========================================
-- 假设 teacher2(id=4), teacher3(id=5), teacher4(id=6), teacher5(id=7)
-- 课程ID: 1-5 (原有), 6-10 (新增)

INSERT INTO `teaching_class` (`course_id`, `teacher_id`, `class_name`, `semester`, `class_time`, `classroom`, `capacity`, `enrolled`, `status`) VALUES
-- 操作系统 (Course 6) - teacher2, teacher3
(6, 4, '操作系统-2024秋-1班', '2024-2025-1', '周一 3-4节', 'A201', 60, 0, 1),
(6, 5, '操作系统-2024秋-2班', '2024-2025-1', '周二 1-2节', 'A202', 60, 0, 1),
-- 计算机网络 (Course 7) - teacher2, teacher4
(7, 4, '计算机网络-2024秋-1班', '2024-2025-1', '周三 3-4节', 'B301', 55, 0, 1),
(7, 6, '计算机网络-2024秋-2班', '2024-2025-1', '周四 5-6节', 'B302', 55, 0, 1),
-- 人工智能 (Course 8) - teacher5
(8, 7, '人工智能-2024秋-1班', '2024-2025-1', '周五 3-4节', 'C401', 40, 0, 1),
-- Web开发 (Course 9) - teacher1
(9, 2, 'Web开发-2024秋-1班', '2024-2025-1', '周一 7-8节', '机房1', 30, 0, 1),
-- 大数据 (Course 10) - teacher5
(10, 7, '大数据处理-2024秋-1班', '2024-2025-1', '周二 7-8节', '机房2', 30, 0, 1),
-- 为每个老师分配更多课程
-- teacher1 (id=2) 额外课程
(3, 2, 'Java程序设计-2024秋-2班', '2024-2025-1', '周五 7-8节', 'B203', 35, 0, 1),
(4, 2, '数据库原理-2024秋-2班', '2024-2025-1', '周六 1-2节', 'B204', 40, 0, 1),
-- teacher2 (id=4) 额外课程
(1, 4, '计算机科学导论-2024秋-3班', '2024-2025-1', '周三 7-8节', 'A105', 48, 0, 1),
(2, 4, '数据结构-2024秋-3班', '2024-2025-1', '周四 7-8节', 'A106', 42, 0, 1),
-- teacher3 (id=5) 额外课程
(3, 5, 'Java程序设计-2024秋-3班', '2024-2025-1', '周六 3-4节', 'B205', 38, 0, 1),
(6, 5, '操作系统-2024秋-3班', '2024-2025-1', '周三 5-6节', 'A203', 55, 0, 1),
-- teacher4 (id=6) 额外课程
(4, 6, '数据库原理-2024秋-3班', '2024-2025-1', '周五 5-6节', 'B206', 45, 0, 1),
(7, 6, '计算机网络-2024秋-3班', '2024-2025-1', '周六 5-6节', 'B303', 50, 0, 1),
-- teacher5 (id=7) 额外课程
(5, 7, '软件工程-2024秋-2班', '2024-2025-1', '周一 5-6节', 'C302', 28, 0, 1),
(8, 7, '人工智能-2024秋-2班', '2024-2025-1', '周二 5-6节', 'C402', 35, 0, 1),
(9, 7, 'Web开发-2024秋-2班', '2024-2025-1', '周三 7-8节', '机房2', 25, 0, 1),
(10, 7, '大数据处理-2024秋-2班', '2024-2025-1', '周四 7-8节', '机房3', 28, 0, 1);
-- 用户ID对应：
-- 1: admin, 2: teacher1, 3: student1
-- 4: teacher2, 5: teacher3, 6: teacher4, 7: teacher5
-- 8: student2, 9: student3, ...

-- ==========================================
-- 4. 填充选课数据 (sgm_enrollment.enrollment)
-- ==========================================
USE sgm_enrollment;

-- 假设 student1(id=3), student2(id=8) ... student20(id=26)
-- 教学班ID: 1-5 (原有), 6-12 (新增)

-- 为 student1 (id=3) 选课
INSERT INTO `enrollment` (`student_id`, `teaching_class_id`, `status`, `enroll_time`) VALUES
(3, 1, 0, NOW()), -- CS101-1
(3, 2, 0, NOW()), -- CS102-1
(3, 6, 0, NOW()); -- OS-1

-- 为 student2 (id=8) 选课
INSERT INTO `enrollment` (`student_id`, `teaching_class_id`, `status`, `enroll_time`) VALUES
(8, 1, 0, NOW()),
(8, 3, 0, NOW()),
(8, 7, 0, NOW());

-- 为 student3 (id=9) 选课
INSERT INTO `enrollment` (`student_id`, `teaching_class_id`, `status`, `enroll_time`) VALUES
(9, 2, 0, NOW()),
(9, 4, 0, NOW()),
(9, 8, 0, NOW());

-- 为 student4 (id=10) 选课
INSERT INTO `enrollment` (`student_id`, `teaching_class_id`, `status`, `enroll_time`) VALUES
(10, 5, 0, NOW()),
(10, 9, 0, NOW()),
(10, 10, 0, NOW());

-- 为 student5 (id=11) 选课
INSERT INTO `enrollment` (`student_id`, `teaching_class_id`, `status`, `enroll_time`) VALUES
(11, 1, 0, NOW()),
(11, 6, 0, NOW()),
(11, 11, 0, NOW());

-- 为新添加的成绩数据添加对应的选课记录
INSERT INTO `enrollment` (`student_id`, `teaching_class_id`, `status`, `enroll_time`) VALUES
-- teacher1的课程选课记录
(10, 1, 0, NOW()),
(11, 1, 0, NOW()),
(12, 2, 0, NOW()),
(13, 3, 0, NOW()),
(14, 4, 0, NOW()),
(15, 9, 0, NOW()),
-- teacher2的课程选课记录
(16, 6, 0, NOW()),
(17, 7, 0, NOW()),
(18, 12, 0, NOW()),
(19, 13, 0, NOW()),
(20, 2, 0, NOW()),
-- teacher3的课程选课记录
(8, 11, 0, NOW()),
(9, 14, 0, NOW()),
(10, 6, 0, NOW()),
-- teacher4的课程选课记录
(11, 15, 0, NOW()),
(12, 7, 0, NOW()),
(13, 16, 0, NOW()),
-- teacher5的课程选课记录
(14, 8, 0, NOW()),
(15, 17, 0, NOW()),
(16, 18, 0, NOW()),
(17, 19, 0, NOW()),
(18, 20, 0, NOW());

-- ==========================================
-- 5. 填充成绩数据 (sgm_grade.grade)
-- ==========================================
USE sgm_grade;

-- 为 student1 (id=3) 录入成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(3, 1, 85.0, 88.0, 90.0, 88.5, 'A-'),
(3, 2, 78.0, 80.0, 82.0, 80.6, 'B'),
(3, 6, 90.0, 92.0, 95.0, 93.1, 'A');

-- 为 student2 (id=8) 录入成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(8, 1, 70.0, 75.0, 72.0, 72.4, 'C'),
(8, 3, 88.0, 85.0, 86.0, 86.2, 'B+');

-- 为 student3 (id=9) 录入成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(9, 2, 95.0, 96.0, 98.0, 96.8, 'A+');

-- 为更多学生录入成绩（确保每个老师都有成绩管理数据）
-- teacher1 (id=2) 的课程成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(10, 1, 82.0, 85.0, 88.0, 85.6, 'B+'),
(11, 1, 75.0, 78.0, 80.0, 78.2, 'B-'),
(12, 2, 88.0, 90.0, 92.0, 90.4, 'A-'),
(13, 3, 91.0, 93.0, 95.0, 93.6, 'A'),
(14, 4, 79.0, 82.0, 85.0, 82.8, 'B'),
(15, 9, 86.0, 88.0, 90.0, 88.4, 'B+');

-- teacher2 (id=4) 的课程成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(16, 6, 84.0, 87.0, 89.0, 87.2, 'B+'),
(17, 7, 77.0, 80.0, 83.0, 80.6, 'B'),
(18, 12, 89.0, 91.0, 93.0, 91.4, 'A-'),
(19, 13, 92.0, 94.0, 96.0, 94.8, 'A'),
(20, 2, 81.0, 84.0, 87.0, 84.4, 'B+');

-- teacher3 (id=5) 的课程成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(8, 11, 83.0, 86.0, 88.0, 86.2, 'B+'),
(9, 14, 76.0, 79.0, 82.0, 79.6, 'B-'),
(10, 6, 90.0, 92.0, 94.0, 92.4, 'A-');

-- teacher4 (id=6) 的课程成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(11, 15, 85.0, 87.0, 89.0, 87.2, 'B+'),
(12, 7, 78.0, 81.0, 84.0, 81.6, 'B'),
(13, 16, 91.0, 93.0, 95.0, 93.6, 'A');

-- teacher5 (id=7) 的课程成绩
INSERT INTO `grade` (`student_id`, `teaching_class_id`, `regular_score`, `midterm_score`, `final_score`, `total_score`, `grade_level`) VALUES
(14, 8, 87.0, 89.0, 91.0, 89.2, 'B+'),
(15, 17, 80.0, 83.0, 86.0, 83.6, 'B'),
(16, 18, 93.0, 95.0, 97.0, 95.4, 'A'),
(17, 19, 88.0, 90.0, 92.0, 90.4, 'A-'),
(18, 20, 82.0, 85.0, 88.0, 85.6, 'B+');

-- 更新 sgm_course.teaching_class 的 enrolled 数量 (手动模拟)
USE sgm_course;
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 3 WHERE `id` = 1; -- 3个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 3 WHERE `id` = 2; -- 3个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 2 WHERE `id` = 3; -- 2个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 2 WHERE `id` = 4; -- 2个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 5; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 3 WHERE `id` = 6; -- 3个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 2 WHERE `id` = 7; -- 2个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 2 WHERE `id` = 8; -- 2个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 9; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 10; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 11; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 12; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 13; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 14; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 15; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 16; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 17; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 18; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 19; -- 1个学生
UPDATE `teaching_class` SET `enrolled` = `enrolled` + 1 WHERE `id` = 20; -- 1个学生
