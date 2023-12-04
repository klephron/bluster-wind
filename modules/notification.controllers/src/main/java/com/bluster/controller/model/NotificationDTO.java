package com.bluster.controller.model;

import com.bluster.notification.model.enums.NotificationType;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Date;

import static com.bluster.controller.model.NotificationDTO.*;


@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Notification")
@JsonPropertyOrder({
    CONTENT_PROPERTY, VIEWED_PROPERTY, CREATED_PROPERTY, TYPE_PROPERTY
})
public class NotificationDTO {

    public static final String CONTENT_PROPERTY = "content";
    private String content;

    public static final String VIEWED_PROPERTY = "isViewed";
    private boolean isViewed;

    public static final String CREATED_PROPERTY = "createdAt";
    private Date createdAt;

    public static final String TYPE_PROPERTY = "type";
    private NotificationType type;

    @JsonProperty(CONTENT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getContent() {
        return content;
    }

    @JsonProperty(CONTENT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setContent(String content) {
        this.content = content;
    }

    @JsonProperty(VIEWED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public boolean isViewed() {
        return isViewed;
    }

    @JsonProperty(VIEWED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setViewed(boolean viewed) {
        isViewed = viewed;
    }

    @JsonProperty(CREATED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Date getCreatedAt() {
        return createdAt;
    }

    @JsonProperty(CREATED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    @JsonProperty(TYPE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public NotificationType getType() {
        return type;
    }

    @JsonProperty(TYPE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setType(NotificationType type) {
        this.type = type;
    }
}
