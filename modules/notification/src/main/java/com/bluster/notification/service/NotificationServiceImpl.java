package com.bluster.notification.service;

import com.bluster.notification.model.NotificationData;
import com.bluster.notification.repository.NotificationRepository;
import com.bluster.notification.service.api.NotificationService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class NotificationServiceImpl implements NotificationService {

    private final NotificationRepository notificationRepository;


    @Override
    @Transactional
    public List<NotificationData> getLatestNNotifications(String recipient, int n) {
        return notificationRepository.findLatestNByRecipient(recipient, PageRequest.of(0, n)).getContent();
    }

    @Override
    @Transactional
    public List<NotificationData> getUnreadNotifications(String recipient) {
        return notificationRepository.findUnviewedByRecipient(recipient);
    }

    @Override
    @Transactional
    public void markAsRead(String id) {
        Optional<NotificationData> notification = notificationRepository.findById(id);
        notification.ifPresent(n -> {
            n.setViewed(true);
            notificationRepository.save(n);
        });
    }
}
