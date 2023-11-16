package com.bluster.discussion.controller.mapper;

import com.bluster.discussion.controller.model.CommentDTO;
import com.bluster.discussion.model.CommentData;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class CommentMapper extends ModelMapper {

    public CommentDTO mapFromCommentData(CommentData commentData) {
        return map(commentData, CommentDTO.class);
    }
}
