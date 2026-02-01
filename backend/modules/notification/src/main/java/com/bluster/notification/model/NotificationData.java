package com.bluster.notification.model;

import com.bluster.notification.model.enums.NotificationType;
import jakarta.persistence.PrePersist;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import org.springframework.data.mongodb.core.mapping.Field;

import java.time.Instant;
import java.time.LocalDateTime;
import java.util.Date;


@Document(collection = "notifications")
@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class NotificationData {

    @Id
    @Field("id")
    private String id;

    @Field("content")
    private String content;

    // Получатель
    @Field("recipient")
    private String recipient;

    @Builder.Default
    @Field("isViewed")
    private boolean isViewed = false;

    @Field("createdAt")
    @Indexed(name = "createdAtIndex", expireAfterSeconds = 2592000)
    private Date createdAt;

    @Field("type")
    private NotificationType type;
}
