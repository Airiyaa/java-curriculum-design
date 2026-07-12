package com.example.userservice.controller;

import com.example.userservice.common.ApiResponse;
import com.example.userservice.dto.AuthRequest;
import com.example.userservice.dto.AuthResponse;
import com.example.userservice.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 认证控制器
 * 说明：提供登录与注册接口。
 */
@RestController
@RequestMapping("/api/v1/auth")
@RequiredArgsConstructor
@Tag(name = "认证管理", description = "用户登录、注册认证相关接口")
public class AuthController {

    private final AuthService authService;

    /**
     * 用户登录
     * POST /api/v1/auth/login
     * @param request 登录请求
     * @return 认证响应（token、过期秒数）
     */
    @Operation(summary = "🔐 用户登录", description = "用户通过用户名和密码进行登录，获取JWT访问令牌\n\n" +
            "**测试账号：**\n" +
            "- 管理员：`admin` / `123456`\n" +
            "- 教师：`teacher1` / `123456`\n" +
            "- 学生：`student1` / `123456`\n\n" +
            "**使用说明：**\n" +
            "1. 在下方 'Request body' 中输入JSON\n" +
            "2. 点击 'Try it out' 按钮测试\n" +
            "3. 复制返回的token用于其他接口认证")
    @ApiResponses(value = {
        @io.swagger.v3.oas.annotations.responses.ApiResponse(responseCode = "200", description = "登录成功，返回JWT令牌",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = com.example.userservice.common.ApiResponse.class))),
        @io.swagger.v3.oas.annotations.responses.ApiResponse(responseCode = "400", description = "登录失败，用户名或密码错误",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = com.example.userservice.common.ApiResponse.class)))
    })
    @PostMapping("/login")
    public ApiResponse<AuthResponse> login(@Valid @RequestBody AuthRequest request) {
        try {
            AuthResponse response = authService.login(request);
            return ApiResponse.success("登录成功", response);
        } catch (RuntimeException e) {
            return ApiResponse.badRequest(e.getMessage());
        }
    }

    /**
     * 用户注册
     * POST /api/v1/auth/register
     * @param request 注册请求
     */
    @Operation(summary = "用户注册", description = "新用户注册账号，注册后可使用用户名密码登录")
    @ApiResponses(value = {
        @io.swagger.v3.oas.annotations.responses.ApiResponse(responseCode = "200", description = "注册成功",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = com.example.userservice.common.ApiResponse.class))),
        @io.swagger.v3.oas.annotations.responses.ApiResponse(responseCode = "400", description = "注册失败，用户名已存在或其他错误",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = com.example.userservice.common.ApiResponse.class)))
    })
    @PostMapping("/register")
    public ApiResponse<Void> register(@Valid @RequestBody AuthRequest request) {
        try {
            authService.register(request);
            return ApiResponse.success("注册成功", null);
        } catch (RuntimeException e) {
            return ApiResponse.badRequest(e.getMessage());
        }
    }
}
