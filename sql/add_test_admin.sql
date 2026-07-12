-- 添加测试管理员账号
-- 用户名: testadmin
-- 密码: admin
USE sgm;

-- 删除可能存在的旧数据
DELETE FROM user_role WHERE user_id IN (SELECT id FROM users WHERE username = 'testadmin');
DELETE FROM users WHERE username = 'testadmin';

-- 插入新的管理员用户（密码：123456）
INSERT INTO users (username, password, email, real_name, role, status, create_time, update_time)
VALUES ('testadmin', '$2a$10$m.c5RGqGp/XDnZwcexrtUeB/3lbN2dpJnVWe3hyKSYPwZgCI7nbgu', 'testadmin@example.com', '测试管理员', 'ADMIN', 1, NOW(), NOW());

-- 关联管理员角色
INSERT INTO user_role (user_id, role_id)
VALUES (LAST_INSERT_ID(), 1);

-- 验证插入结果
SELECT id, username, email, role, status FROM users WHERE username = 'testadmin';
