package com.bluster.user.controller.api;

import com.bluster.user.request.LoginRequest;
import com.bluster.user.request.RegisterRequest;
import com.bluster.user.response.LoginResponse;
import com.bluster.user.model.dto.UserDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

@Tag(
    name = "Регистрация и аутентификация",
    description = "AuthApi"
)
@RequestMapping("/api/v1/auth")
public interface AuthApi {

    @Operation(
        summary = "Метод для регистрации пользователи"
    )
//    @Operation(
//        summary = "Метод для регистрации",
//        responses = {
//            @ApiResponse(
//                responseCode = "200",
//                description = "Регистрация прошла успешно"
//            ),
//            @ApiResponse(
//                responseCode = "401",
//                description = "Пользователь не зарегистрирован",
//                content = {
//                    @Content(
//                        mediaType = MediaType.APPLICATION_JSON_VALUE
//                    )
//                }
//
//            ),
//            @ApiResponse(
//                responseCode = "400",
//                description = "Ошибка при регистрации",
//                content = {
//                    @Content(
//                        mediaType = MediaType.APPLICATION_JSON_VALUE,
//                        schema = @Schema(implementation = ErrorResponse.class)
//                    )
//                }
//            )
//
//
//        }
//    )
    @PostMapping("/register")
    ResponseEntity<UserDTO> register(@RequestBody RegisterRequest request);

    @Operation(
        summary = "Метод метод для аутентификации пользователя"
    )
    @PostMapping("/login")
    ResponseEntity<LoginResponse> login(@RequestBody LoginRequest request);
}
