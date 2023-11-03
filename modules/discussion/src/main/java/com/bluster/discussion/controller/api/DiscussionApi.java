package com.bluster.discussion.controller.api;

import com.bluster.discussion.model.dto.DiscussionCreateDto;
import com.bluster.discussion.model.dto.DiscussionDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import org.springframework.data.domain.Page;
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

    @PostMapping("/create")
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
    ResponseEntity<Void> createDiscussionWithPoll(@RequestBody DiscussionCreateDto request);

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
}
