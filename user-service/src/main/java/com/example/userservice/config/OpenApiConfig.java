package com.example.userservice.config;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;
import io.swagger.v3.oas.models.servers.Server;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.List;

/**
 * Swagger/OpenAPI 配置
 * 访问地址: http://localhost:8080/swagger-ui.html
 */
@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI customOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("学生成绩管理系统 API")
                        .version("1.0")
                        .description("完整的微服务架构学生成绩管理系统\n\n" +
                                "**快速测试账号：**\n" +
                                "- 管理员：admin / 123456\n" +
                                "- 教师：teacher1 / 123456\n" +
                                "- 学生：student1 / 123456\n\n" +
                                "**测试步骤：**\n" +
                                "1. 先调用登录接口获取token\n" +
                                "2. 点击右上角 'Authorize' 按钮\n" +
                                "3. 输入 'Bearer {token}' (注意Bearer后有空格)\n" +
                                "4. 就可以测试其他接口了")
                        .contact(new Contact()
                                .name("开发团队")
                                .email("dev@example.com")))
                .servers(List.of(
                        new Server().url("http://localhost:8080").description("用户服务"),
                        new Server().url("http://localhost:8081").description("课程服务"),
                        new Server().url("http://localhost:8082").description("选课服务"),
                        new Server().url("http://localhost:8083").description("成绩服务"),
                        new Server().url("http://localhost:9000").description("API网关")
                ))
                .addSecurityItem(new SecurityRequirement().addList("bearerAuth"))
                .components(new Components()
                        .addSecuritySchemes("bearerAuth",
                                new SecurityScheme()
                                        .type(SecurityScheme.Type.HTTP)
                                        .scheme("bearer")
                                        .bearerFormat("JWT")
                                        .description("JWT认证令牌，格式：Bearer {token}")));
    }
}
