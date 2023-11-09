package com.bluster.discussion.controller.api;

import com.bluster.discussion.model.dto.TagDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.ErrorResponse;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RequestMapping("/api/v1/tag")
@Tag(
    name = "Тэги",
    description = "TagApi"
)
@SecurityRequirement(name = "bearerAuth")
public interface TagApi {

    @GetMapping("/all")
    @Operation(
        summary = "Метод получения всех тэгов",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Тэги получены успешно"
            )
        }
    )
    List<TagDTO> getAllTags();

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
    @DeleteMapping("/{discussionId}")
    ResponseEntity<Void> deleteTag(@PathVariable Long discussionId, @RequestBody TagDTO tag);
}
