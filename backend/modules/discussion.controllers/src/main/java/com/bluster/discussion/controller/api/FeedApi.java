package com.bluster.discussion.controller.api;

import com.bluster.controller.model.ErrorResponse;
import com.bluster.discussion.controller.model.DiscussionFeedDTO;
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
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@RequestMapping("/api/v1/feed")
@Tag(
    name = "Лента дискуссий",
    description = "FeedApi"
)
@SecurityRequirement(name = "bearerAuth")
@Validated
public interface FeedApi {

    @Operation(
        summary = "Метод для получения ленты дискуссий с пагинацией",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Лента получена успешно"
            )
        }
    )
    @GetMapping()
    Page<DiscussionFeedDTO> getFeed(@RequestParam(defaultValue = "0") int page,
                                @RequestParam(defaultValue = "5") @Min(1) @Max(100) int countOnPage);

    @Operation(
        summary = "Метод для получения ленты дискуссий от подписок с пагинацией",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Лента получена успешно"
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
    @GetMapping("/subscriptions")
    Page<DiscussionFeedDTO> getSubscriptionFeed(@RequestParam(defaultValue = "0") int page,
                                                @RequestParam(defaultValue = "5") @Min(1) @Max(100) int countOnPage);
}
