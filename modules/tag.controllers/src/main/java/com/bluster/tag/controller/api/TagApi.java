package com.bluster.tag.controller.api;

import com.bluster.controller.model.ErrorResponse;
import com.bluster.tag.controller.model.TagDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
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
        summary = "Метод создания тэга",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Тэг создан успешно"
            ),
            @ApiResponse(
                responseCode = "400",
                description = "Тэг уже существует",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @PostMapping("/create")
    ResponseEntity<Void> createTag(@RequestBody TagDTO tagDTO);


    @Operation(
        summary = "Метод получения тэга",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Тэг получен успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Тэг не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @GetMapping("/{title}")
    TagDTO findByTitle(@PathVariable String title);
}
