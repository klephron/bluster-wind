package com.bluster.discussion.controller.mapper;

import com.bluster.discussion.controller.model.CommentDTO;
import com.bluster.discussion.model.CommentData;
import com.bluster.user.controller.service.UserAuthService;
import org.modelmapper.ModelMapper;
import org.modelmapper.PropertyMap;
import org.springframework.stereotype.Component;

@Component
public class CommentMapper extends ModelMapper {

    private final UserAuthService userAuthService;

    public CommentMapper(UserAuthService userAuthService) {
        this.userAuthService = userAuthService;

        this.addMappings(new PropertyMap<CommentData, CommentDTO>() {
            @Override
            protected void configure() {
                map().setCreatedBy(source.getUser().getUsername());
                map().setUserId(source.getUser().getId());
            }
        });
    }

    public CommentDTO mapFromCommentData(CommentData commentData) {
        CommentDTO commentDTO = map(commentData, CommentDTO.class);
        if(commentDTO.getUserId().equals(userAuthService.getUserId())) {
            commentDTO.setCreatedBy("me");
        }
        return commentDTO;
    }
}
