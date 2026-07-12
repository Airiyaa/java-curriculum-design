package com.example.userservice.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;

/**
 * 登录/注册请求 DTO
 * 说明：封装认证接口的请求参数。
 */
@Schema(description = "用户认证请求", example = """
{
  "username": "student1",
  "password": "123456"
}
""")
public class AuthRequest {

    @Schema(description = "用户名", example = "student1", required = true)
    @NotBlank(message = "用户名不能为空")
    private String username;

    @Schema(description = "密码", example = "123456", required = true)
    @NotBlank(message = "密码不能为空")
    private String password;

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
