package com.bluster.controller.mapper;

import com.bluster.controller.model.NotificationDTO;
import com.bluster.notification.model.NotificationData;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class NotificationMapper extends ModelMapper {

    public NotificationDTO mapFromNotificationData(NotificationData notificationData) {
        return map(notificationData, NotificationDTO.class);
    }
}
