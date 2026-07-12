package com.example.userservice.dto;

import com.example.userservice.vo.UserVO;

/**
 * 认证响应 DTO
 * 说明：封装认证结果，如 token 与过期秒数。
 */
public class AuthResponse {
    private String token;
    private long expireInSeconds;
    private UserVO user;

    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }

    public long getExpireInSeconds() {
        return expireInSeconds;
    }

    public void setExpireInSeconds(long expireInSeconds) {
        this.expireInSeconds = expireInSeconds;
    }

    public UserVO getUser() {
        return user;
    }

    public void setUser(UserVO user) {
        this.user = user;
    }

    public AuthResponse() {
    }

    public AuthResponse(String token, long expireInSeconds, UserVO user) {
        this.token = token;
        this.expireInSeconds = expireInSeconds;
        this.user = user;
    }
}

