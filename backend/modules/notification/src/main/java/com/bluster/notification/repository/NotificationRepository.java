package com.bluster.notification.repository;

import com.bluster.notification.model.NotificationData;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface NotificationRepository extends MongoRepository<NotificationData, String> {

    Page<NotificationData> findLatestNByRecipient(String recipient, Pageable pageable);

    List<NotificationData> findByViewed(boolean viewed);

    List<NotificationData> findUnviewedByRecipient(String recipient);
}
