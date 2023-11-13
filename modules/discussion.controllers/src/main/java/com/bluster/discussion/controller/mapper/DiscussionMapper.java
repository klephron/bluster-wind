package com.bluster.discussion.controller.mapper;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.controller.model.DiscussionDTO;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class DiscussionMapper extends ModelMapper {

    public DiscussionDTO mapFromDiscussionData(DiscussionData discussionData) {
        return map(discussionData, DiscussionDTO.class);
    }
}
