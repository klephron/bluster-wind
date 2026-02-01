package com.bluster.report.controller.api;

import com.bluster.controller.model.ErrorResponse;
import com.bluster.report.controller.model.CommentReportDTO;
import com.bluster.report.controller.model.DiscussionReportDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

@RequestMapping("/api/v1/report")
@Tag(
    name = "Жалобы",
    description = "ReportApi"
)
@SecurityRequirement(name = "bearerAuth")
@Validated
public interface ReportApi {

    @Operation(
        summary = "Пожаловаться на дискуссию",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Жалоба создана успешно"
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
    @PostMapping("/discussion/{discussionId}")
    ResponseEntity<DiscussionReportDTO> reportDiscussion(@PathVariable Long discussionId, @RequestBody DiscussionReportDTO discussionReportDTO);

    @Operation(
        summary = "Пожаловаться на комментарий",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Жалоба создана успешно"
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
    @PostMapping("/comment/{commentId}")
    ResponseEntity<CommentReportDTO> reportComment(@PathVariable Long commentId, @RequestBody CommentReportDTO commentReportDTO);
}
