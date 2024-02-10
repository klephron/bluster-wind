package com.bluster.discussion.controller.mapper;

import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.controller.model.DiscussionFeedDTO;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.user.controller.service.UserAuthService;
import org.modelmapper.ModelMapper;
import org.modelmapper.PropertyMap;
import org.springframework.stereotype.Component;

@Component
public class DiscussionMapper extends ModelMapper {

    private final UserAuthService userAuthService;

    public DiscussionMapper(UserAuthService userAuthService) {
        this.userAuthService = userAuthService;

        this.addMappings(new PropertyMap<DiscussionData, DiscussionFeedDTO>() {
            @Override
            protected void configure() {
                skip(destination.getPollInside());
                skip(destination.getCountOfComments());
                map().setCreatedBy(source.getUser().getUsername());
                map().setUserId(source.getUser().getId());
            }
        });

        this.addMappings(new PropertyMap<DiscussionData, DiscussionDTO>() {
            @Override
            protected void configure() {
                skip(destination.getPollInside());
                skip(destination.getCountOfComments());
                map().setCreatedBy(source.getUser().getUsername());
                map().setUserId(source.getUser().getId());
            }
        });
    }

    public DiscussionDTO mapFromDiscussionData(DiscussionData discussionData) {
        DiscussionDTO discussionDTO = map(discussionData, DiscussionDTO.class);
        if(discussionDTO.getUserId().equals(userAuthService.getUserId())) {
            discussionDTO.setCreatedBy("me");
        }
        return discussionDTO;
    }

    public DiscussionFeedDTO mapToDiscussionFeedDTO(DiscussionData discussionData) {
        DiscussionFeedDTO discussionFeedDTO = map(discussionData, DiscussionFeedDTO.class);
        if(discussionFeedDTO.getUserId().equals(userAuthService.getUserId())) {
            discussionFeedDTO.setCreatedBy("me");
        }
        return discussionFeedDTO;
    }
}
