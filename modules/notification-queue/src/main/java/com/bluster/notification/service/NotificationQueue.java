package com.bluster.notification.service;

import com.bluster.notification.model.NotificationData;
import com.bluster.notification.repository.NotificationRepository;
import com.bluster.notification.service.api.PutNotificationQueue;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;
import java.util.concurrent.ConcurrentLinkedQueue;

@Service
@RequiredArgsConstructor
public class NotificationQueue implements PutNotificationQueue, PollNotificationQueue {
    private final ConcurrentLinkedQueue<NotificationData> queue = new ConcurrentLinkedQueue<>();
    private final NotificationRepository notificationRepository;

    @Override
    public Optional<NotificationData> poll() {
        return Optional.ofNullable(queue.poll());
    }

    @Override
    public boolean isEmpty() {
        return queue.isEmpty();
    }

    @Override
    @Transactional
    public void put(NotificationData notificationData) {
        notificationRepository.save(notificationData);
        queue.add(notificationData);
    }
}

