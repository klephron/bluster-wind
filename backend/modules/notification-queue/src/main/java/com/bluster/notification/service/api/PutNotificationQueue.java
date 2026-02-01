package com.bluster.notification.service.api;

import com.bluster.notification.model.NotificationData;

public interface PutNotificationQueue {

    void put(NotificationData notificationData);
}
