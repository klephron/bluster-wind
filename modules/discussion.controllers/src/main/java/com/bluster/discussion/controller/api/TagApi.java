package com.bluster.discussion.controller.api;

import com.bluster.discussion.controller.model.TagDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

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

}
