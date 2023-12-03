package com.bluster.discussion.controller.mapper;

import com.bluster.discussion.controller.model.DiscussionFeedDTO;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.controller.model.DiscussionDTO;
import org.modelmapper.ModelMapper;
import org.modelmapper.PropertyMap;
import org.springframework.stereotype.Component;

@Component
public class DiscussionMapper extends ModelMapper {

    public DiscussionMapper() {
        this.addMappings(new PropertyMap<DiscussionData, DiscussionFeedDTO>() {
            @Override
            protected void configure() {
                skip(destination.getPollInside());
//                map().setPollInside(source.getPoll() != null);
            }
        });
    }

    public DiscussionDTO mapFromDiscussionData(DiscussionData discussionData) {
        return map(discussionData, DiscussionDTO.class);
    }

    public DiscussionFeedDTO mapToDiscussionFeedDTO(DiscussionData discussionData) {
        return map(discussionData, DiscussionFeedDTO.class);
    }
}
