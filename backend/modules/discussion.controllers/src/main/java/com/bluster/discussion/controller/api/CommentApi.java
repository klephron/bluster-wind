package com.bluster.discussion.controller.api;

import com.bluster.controller.model.ErrorResponse;
import com.bluster.discussion.controller.model.CommentCreateDTO;
import com.bluster.discussion.controller.model.CommentDTO;
import com.bluster.discussion.controller.model.ReactionsDTO;
import com.bluster.discussion.model.enums.ReactionEnum;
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
import org.springframework.web.bind.annotation.*;

@RequestMapping("/api/v1/discussion")
@Tag(
    name = "Комментарии",
    description = "CommentApi"
)
@SecurityRequirement(name = "bearerAuth")
public interface CommentApi {

    @PostMapping("/{discussionId}/comment")
    @Operation(
        summary = "Метод создания комментария",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Комментарий создан успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Родительский комментарий/Дискуссия не найдена",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    ResponseEntity<CommentDTO> addComment(
        @PathVariable Long discussionId,
        @RequestBody CommentCreateDTO commentRequest);

    @Operation(
        summary = "Метод для реакции на комментарий",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Реакция успешная"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Комментарий не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @PostMapping("/comment/react/{commentId}")
    ResponseEntity<ReactionsDTO> react(@PathVariable Long commentId, @RequestParam ReactionEnum reaction);

    @Operation(
        summary = "Метод для получения комментариев по дискуссии",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Комментарии получены успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Дискуссия/Комментарий не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @GetMapping("/{discussionId}/comments")
    Page<CommentDTO> getByDiscussion(@PathVariable Long discussionId, @RequestParam(defaultValue = "0") int page,
    @RequestParam(defaultValue = "5") @Min(1) @Max(100) int countOnPage);
}
