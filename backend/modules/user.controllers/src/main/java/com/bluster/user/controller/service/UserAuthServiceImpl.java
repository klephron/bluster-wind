package com.bluster.user.controller.service;

import com.bluster.user.exception.UserNotAuthenticatedException;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationToken;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class UserAuthServiceImpl implements UserAuthService {

    @Override
    public Long getUserId() {

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        if (authentication instanceof JwtAuthenticationToken) {
            Jwt jwt = ((JwtAuthenticationToken) authentication).getToken();
            Object id = jwt.getClaims().get("id");
            String stringToConvert = String.valueOf(id);
            return Long.parseLong(stringToConvert);
        } else {
            throw new UserNotAuthenticatedException();
        }
    }
}
