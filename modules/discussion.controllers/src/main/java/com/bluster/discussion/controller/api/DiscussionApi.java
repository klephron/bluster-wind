package com.bluster.discussion.controller.api;

import com.bluster.controller.model.ErrorResponse;
import com.bluster.discussion.controller.model.*;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.tag.controller.model.TagDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import org.springframework.data.domain.Page;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

@RequestMapping("/api/v1/discussion")
@Tag(
    name = "Дискуссии",
    description = "DiscussionApi"
)
@SecurityRequirement(name = "bearerAuth")
@Validated
public interface DiscussionApi {

    @PostMapping("")
    @Operation(
        summary = "Метод создания дискуссии",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "Создание поста прошло успешно"
            )
        }
    )
    ResponseEntity<Void> createDiscussion(@RequestBody DiscussionCreateDTO request);

    @PostMapping("/poll")
    @Operation(
        summary = "Метод создания дискуссии с прикрепленным опросом",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "Создание поста прошло успешно"
            )
        }
    )
    ResponseEntity<Void> createDiscussionWithPoll(@RequestBody DiscussionCreateDTO request);

    @PostMapping("/survey")
    @Operation(
        summary = "Метод создания дискуссии с прикрепленными опросами",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "201",
                description = "Создание поста прошло успешно"
            )
        }
    )
    ResponseEntity<Void> createDiscussionWithPagePoll(@RequestBody DiscussionCreateWithPollsDTO request);

    @GetMapping("/{tagName}")
    @Operation(
        summary = "Метод поиска дисскусий по тегу",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Дискуссии по тегу получены успешно"
            )
        }
    )
    Page<DiscussionDTO> findByTag(@PathVariable String tagName,
                                  @RequestParam(defaultValue = "0") int page,
                                  @RequestParam(defaultValue = "10") @Min(1) @Max(100) int size);

    @GetMapping("post/{discussionId}")
    @Operation(
        summary = "Метод поиска дисскуси по id",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Дискуссия по id получена успешно"
            )
        }
    )
    DiscussionDTO findById(@PathVariable Long discussionId);

    @Operation(
        summary = "Метод для реакции на дискуссию",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Реакция поставлена успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Дискуссия не найдена",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @PostMapping("/react/{discussionId}")
    ResponseEntity<ReactionsDTO> react(@PathVariable Long discussionId, @RequestParam ReactionEnum reaction);

    @Operation(
        summary = "Метод для удаления дискуссии",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Дискуссия удалена успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Дискуссия не найдена",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            ),
            @ApiResponse(
                responseCode = "403",
                description = "Нет доступа к дискуссии",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @DeleteMapping("/{discussionId}")
    ResponseEntity<Void> deleteDiscussion(@PathVariable Long discussionId);

    @Operation(
        summary = "Метод для удаления тэга",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Тэг удален успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Тэг/дискуссия не найдены",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            ),
            @ApiResponse(
                responseCode = "403",
                description = "Нет доступа к дискуссии",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @DeleteMapping("/tags/{discussionId}")
    ResponseEntity<Void> deleteTag(@PathVariable Long discussionId, @RequestBody TagDTO tag);

    @Operation(
        summary = "Метод для получения дискуссий пользователя (сортировка по дате по умолчанию)",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Дискуссии пользователя получены успешно"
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
    @GetMapping("/user/{userId}")
    Page<DiscussionDTO> getDiscussionsByUser(@PathVariable Long userId,
                                             @RequestParam(defaultValue = "0") int page,
                                             @RequestParam(defaultValue = "10") @Min(1) @Max(100) int size);

    @Operation(
        summary = "Метод для поиска дискуссии по заголовку",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Получен результат поиска (данный код возвращается всегда)"
            )
        }
    )
    @PostMapping("/search")
    Page<DiscussionFeedDTO> findByTitle(@RequestParam String title,
                                        @RequestParam(defaultValue = "0") int page,
                                        @RequestParam(defaultValue = "10") @Min(1) @Max(100) int size);
}
