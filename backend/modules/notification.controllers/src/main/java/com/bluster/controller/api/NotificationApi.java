package com.bluster.controller.api;

import com.bluster.controller.model.NotificationDTO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@RequestMapping("/api/v1/notification")
@Tag(
    name = "Уведомления",
    description = "NotificationApi"
)
@SecurityRequirement(name = "bearerAuth")
public interface NotificationApi {


    @GetMapping()
    @Operation(
        summary = "Метод взятия уведомлений",
        operationId = "",
        responses = {
            @ApiResponse(
                responseCode = "200",
                description = "Уведомления взяты успешно"
            )
        }
    )
    List<NotificationDTO> getNotifications(@RequestParam(defaultValue = "10") int countNotification);
}
