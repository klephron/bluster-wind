package com.bluster.discussion.controller.api;

import com.bluster.discussion.controller.model.CommentDTO;
import com.bluster.discussion.controller.model.ReactionsDTO;
import com.bluster.discussion.model.enums.ReactionEnum;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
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
                description = "Комментарий добавлен успешно"
            )
        }
    )
    ResponseEntity<CommentDTO> addComment(
        @PathVariable Long discussionId,
        @RequestBody CommentDTO commentRequest);

    @Operation(
        summary = "Метод для реакции на комментарий",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Реакция успешная"
            )
        }
    )
    @PostMapping("/comment/react/{commentId}")
    ResponseEntity<ReactionsDTO> react(@PathVariable Long commentId, @RequestParam ReactionEnum reaction);
}
