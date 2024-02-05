package com.bluster.controller;

import com.bluster.controller.api.NotificationApi;
import com.bluster.controller.mapper.NotificationMapper;
import com.bluster.controller.model.NotificationDTO;
import com.bluster.notification.service.NotificationServiceImpl;
import com.bluster.user.controller.service.UserAuthService;
import com.bluster.user.model.UserData;
import com.bluster.user.service.api.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@Controller
@RequiredArgsConstructor
public class NotificationController implements NotificationApi {

    private final NotificationServiceImpl notificationService;
    private final UserAuthService userAuthService;
    private final UserService userService;
    private final NotificationMapper notificationMapper;

    @MessageMapping("/markAsRead")
    public void markAsRead(String notificationId) {
        notificationService.markAsRead(notificationId);
    }

    @Override
    public List<NotificationDTO> getNotifications(int countNotification) {
        Long userId = userAuthService.getUserId();
        UserData user = userService.findById(userId);

        return notificationService.getLatestNNotifications(user.getUsername(), countNotification).stream()
            .map(notificationMapper::mapFromNotificationData)
            .collect(Collectors.toList());
    }

}
