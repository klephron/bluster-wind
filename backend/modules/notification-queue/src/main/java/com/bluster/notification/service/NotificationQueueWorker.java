package com.bluster.notification.service;

import com.bluster.controller.model.NotificationDTO;
import com.bluster.notification.model.NotificationData;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.util.Optional;
import java.util.concurrent.TimeUnit;

@Service
@Slf4j
@RequiredArgsConstructor
public class NotificationQueueWorker {

    private final NotificationQueue notificationQueue;
    private final SimpMessagingTemplate messagingTemplate;

    private static final int SENDING_NOTIFICATIONS_SEC = 3;

    @Scheduled(fixedDelay = SENDING_NOTIFICATIONS_SEC, timeUnit = TimeUnit.SECONDS)
    public void sendNotifications() {
        while (true) {
            Optional<NotificationData> notificationDataOptional = notificationQueue.poll();
            if (notificationDataOptional.isEmpty()) {
                break;
            }
            NotificationData notificationData = notificationDataOptional.get();
            NotificationDTO notificationDTO = NotificationDTO.builder()
                .content(notificationData.getContent())
                .isViewed(notificationData.isViewed())
                .type(notificationData.getType())
                .createdAt(notificationData.getCreatedAt()).build();
            messagingTemplate.convertAndSendToUser(notificationData.getRecipient(), "/specific", notificationDTO);
        }
    }
}
