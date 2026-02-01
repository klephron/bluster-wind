package com.bluster.discussion.controller.mapper;

import com.bluster.discussion.controller.model.ReactionsDTO;
import com.bluster.discussion.model.dto.api.ReactionCounters;
import com.bluster.discussion.model.enums.ReactionEnum;
import org.springframework.stereotype.Component;

@Component
public class ReactionsMapper {

    public ReactionsDTO mapToDTO(ReactionCounters counters) {
        return ReactionsDTO.builder()
            .upvotes(counters.get(ReactionEnum.UPVOTE))
            .downvotes(counters.get(ReactionEnum.DOWNVOTE))
            .build();
    }
}
