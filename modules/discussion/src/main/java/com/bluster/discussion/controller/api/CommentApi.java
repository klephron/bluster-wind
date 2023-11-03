package com.bluster.discussion.controller.api;

import com.bluster.discussion.model.dto.CommentDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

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
    CommentDTO addComment(
        @PathVariable Long discussionId,
        @RequestBody CommentDTO commentRequest);
}
