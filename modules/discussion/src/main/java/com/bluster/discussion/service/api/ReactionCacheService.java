package com.bluster.discussion.service.api;

import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.model.enums.ReactionEnum;

public interface ReactionCacheService {

    void createCounters(ReactableEnum entity, Long entityId);

    void incrementCounter(ReactableEnum entity, Long entityId, ReactionEnum reaction);

    void decrementCounter(ReactableEnum entity, Long entityId, ReactionEnum reaction);

    void deleteCounters(ReactableEnum entity, Long entityId);

    Long getCounter(ReactableEnum entity, Long entityId, ReactionEnum reaction);
}
