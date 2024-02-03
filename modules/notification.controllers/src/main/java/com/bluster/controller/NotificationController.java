package com.bluster.controller;

import com.bluster.controller.api.NotificationApi;
import com.bluster.controller.mapper.NotificationMapper;
import com.bluster.controller.model.NotificationDTO;
import com.bluster.notification.service.NotificationServiceImpl;
import com.bluster.security.UserDetailsImpl;
import com.bluster.user.model.UserData;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@Controller
@RequiredArgsConstructor
public class NotificationController implements NotificationApi {

    private final NotificationServiceImpl notificationService;
    private final NotificationMapper notificationMapper;

    @MessageMapping("/markAsRead")
    public void markAsRead(String notificationId) {
        notificationService.markAsRead(notificationId);
    }

    @Override
    public List<NotificationDTO> getNotifications(int countNotification) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        UserData user = userDetails.getUser();

        return notificationService.getLatestNNotifications(user.getUsername(), countNotification).stream()
            .map(notificationMapper::mapFromNotificationData)
            .collect(Collectors.toList());
    }

}
