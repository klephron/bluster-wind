package com.bluster.discussion.controller.api;

import com.bluster.discussion.controller.model.TagDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Set;

@RequestMapping("/api/v1/tag/favorite")
@Tag(
    name = "Любимые тэги",
    description = "FavoriteTagApi"
)
@SecurityRequirement(name = "bearerAuth")
public interface FavoriteTagApi {

    @DeleteMapping("/{title}")
    @Operation(
        summary = "Метод удаления любимого тэга пользователя",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Тэг удален успешно"
            )
        }
    )
    ResponseEntity<Void> removeFavoriteTag(@PathVariable String title);

    @PostMapping("/add")
    @Operation(
        summary = "Метод добавления любимых тэгов пользователя",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "Тэги добавлены успешно"
            )
        }
    )
    ResponseEntity<Void> addFavoriteTags(@RequestBody Set<TagDTO> tagDTOS);

    @GetMapping("/tags/{userId}")
    @Operation(
        summary = "Получить все любимые тэги пользователя",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Любимые тэги получены успешно"
            )
        }
    )
    Set<TagDTO> getFavoriteTags(@PathVariable Long userId);
}
