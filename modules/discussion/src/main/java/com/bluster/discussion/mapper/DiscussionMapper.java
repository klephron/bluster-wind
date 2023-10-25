package com.bluster.discussion.mapper;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.DiscussionDTO;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class DiscussionMapper extends ModelMapper {

    public DiscussionDTO mapFromDiscussionData(DiscussionData discussionData) {
        return map(discussionData, DiscussionDTO.class);
    }
}
