package com.bluster.poll.controller.api;

import com.bluster.poll.controller.model.PollDTO;
import com.bluster.poll.controller.model.SummaryDTO;
import com.bluster.poll.model.SummaryData;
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
import com.bluster.controller.model.ErrorResponse;
import org.springframework.web.bind.annotation.*;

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
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Опрос/Вариант ответа отпроса не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @PostMapping("{pollId}/vote")
    ResponseEntity<Void> vote(@PathVariable Long pollId, @RequestParam Long pollOptionId);

    @Operation(
        summary = "Метод для удаления варианта ответа в опросе",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Вариант ответа удален успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Опрос не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            ),
            @ApiResponse(
                responseCode = "403",
                description = "Нет доступа к опросу",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @DeleteMapping("{pollId}/option")
    ResponseEntity<PollDTO> deleteOption(@PathVariable Long pollId, @RequestParam Long pollOptionId);

    @Operation(
        summary = "Метод создания послесловия",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Послесловие добавлено успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Опрос не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            ),
            @ApiResponse(
                responseCode = "400",
                description = "Опрос не завершен",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @PostMapping("/{pollId}/summary/add")
    ResponseEntity<Void> addSummary(@PathVariable Long pollId, @RequestBody SummaryDTO summaryDTO);

    @Operation(
        summary = "Метод для получения послесловия по опросу",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Послесловие полученп успешно"
            ),
            @ApiResponse(
                responseCode = "404",
                description = "Опрос не найден",
                content = {
                    @Content(
                        mediaType = MediaType.APPLICATION_JSON_VALUE,
                        schema = @Schema(implementation = ErrorResponse.class)
                    )
                }
            )
        }
    )
    @GetMapping("/{pollId}/summary")
    ResponseEntity<SummaryDTO> getSummaryByPoll(@PathVariable Long pollId);
}
