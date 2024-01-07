package com.bluster.user.controller.api;

import com.bluster.controller.model.ErrorResponse;
import com.bluster.user.controller.model.AnotherUserDTO;
import com.bluster.user.controller.model.UserDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Tag(
    name = "Пользователь",
    description = "UserApi"
)
@SecurityRequirement(name = "bearerAuth")
@RequestMapping("/api/v1/user")
public interface UserApi {

    @Operation(
        summary = "Метод для получения профиля пользователя",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Профиль пользователя получен успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Пользователь не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @GetMapping("/profile")
    ResponseEntity<UserDTO> getProfile();

    @Operation(
        summary = "Отписаться от пользователя",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Отписка прошла успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Пользователь не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @PostMapping("/unfollow/{followId}")
    void unfollowUser(@PathVariable Long followId);

    @Operation(
        summary = "Подписаться на пользователя",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Подписка прошла успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Пользователь не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @PostMapping("/follow/{followId}")
    void followUser(@PathVariable Long followId);

    @Operation(
        summary = "Метод для получения профиля другого пользователя по id",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Профиль другого пользователя получен успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Пользователь не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @GetMapping("/{userId}")
    ResponseEntity<AnotherUserDTO> getAnotherProfileById(@PathVariable Long userId);

    @Operation(
        summary = "Метод для получения профиля другого пользователя по имени пользователя",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Профиль другого пользователя получен успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Пользователь не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @GetMapping
    ResponseEntity<AnotherUserDTO> getAnotherProfileByUsername(@RequestParam String username);

}
