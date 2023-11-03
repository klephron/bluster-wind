package com.bluster.discussion.controller.api;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@RequestMapping("/api/v1/poll")
@Tag(
    name = "Опросы",
    description = "PollApi"
)
@SecurityRequirement(name = "bearerAuth")
public interface PollApi {

    @Operation(
        summary = "Метод для голосования в опросе",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Вы успешно проголосовали в опросе"
            )
        }
    )
    @PostMapping("{pollId}/vote")
    ResponseEntity<Void> vote(@PathVariable Long pollId, @RequestParam Long pollOptionId);
}
