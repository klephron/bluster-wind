package com.bluster.notification.model;

import com.bluster.notification.model.enums.NotificationType;
import lombok.*;
import org.springframework.data.annotation.CreatedDate;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import org.springframework.data.mongodb.core.mapping.Field;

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

    @CreatedDate
    @Field("createdAt")
    @Indexed(name="dateFieldIndex", expireAfterSeconds = 2592000)
    private Date createdAt;

    @Field("type")
    private NotificationType type;
}
