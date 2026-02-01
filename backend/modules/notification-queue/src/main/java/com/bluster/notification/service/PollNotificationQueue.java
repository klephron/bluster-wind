package com.bluster.notification.service;

import com.bluster.notification.model.NotificationData;

import java.util.Optional;

interface PollNotificationQueue {

    Optional<NotificationData> poll();

    boolean isEmpty();
}
