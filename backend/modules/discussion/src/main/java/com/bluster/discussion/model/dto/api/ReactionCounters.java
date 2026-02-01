package com.bluster.discussion.model.dto.api;

import com.bluster.discussion.model.enums.ReactionEnum;

public interface ReactionCounters {

    Long get(ReactionEnum reaction);

    void put(ReactionEnum reaction, Long value);
}
