package com.bluster.notification.service.api;

import com.bluster.notification.model.NotificationData;

import java.util.List;

public interface NotificationService {

    List<NotificationData> getLatestNNotifications(String userId, int n);

    List<NotificationData> getUnreadNotifications(String recipient);

    void markAsRead(String id);
}
