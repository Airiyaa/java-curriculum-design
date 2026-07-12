-- ==========================================
-- 更新所有微服务数据库数据脚本
-- 此脚本会更新现有数据库的数据，不会删除数据库
-- 使用方法：在Navicat中运行此脚本，或使用 mysql -u root -p < sql/update_all_data.sql
-- ==========================================

-- 清空现有数据（保留表结构）
USE sgm;
DELETE FROM user_role;
DELETE FROM role_permission;
DELETE FROM permission;
DELETE FROM role;
DELETE FROM users;

USE sgm_course;
DELETE FROM teaching_class;
DELETE FROM course;

USE sgm_enrollment;
DELETE FROM enrollment;

USE sgm_grade;
DELETE FROM grade;

USE sgm_log;
DELETE FROM operation_log;

USE sgm_notification;
DELETE FROM notification;

USE sgm_statistics;
DELETE FROM course_statistics;

-- 重新创建所有数据库结构和数据
SOURCE sgm_user_init.sql;
SOURCE populate_full_data.sql;
SOURCE add_test_admin.sql;

-- 验证结果
SELECT 'Database data update completed successfully!' AS status;
