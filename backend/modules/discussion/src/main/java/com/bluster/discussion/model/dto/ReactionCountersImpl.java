package com.bluster.discussion.model.dto;

import com.bluster.discussion.model.dto.api.ReactionCounters;
import com.bluster.discussion.model.enums.ReactionEnum;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;

import java.util.EnumMap;

@AllArgsConstructor
@NoArgsConstructor
public class ReactionCountersImpl implements ReactionCounters {

    EnumMap<ReactionEnum, Long> reactionsCounters = new EnumMap<>(ReactionEnum.class);


    public Long get(ReactionEnum reaction) {
        return reactionsCounters.getOrDefault(reaction, 0L);
    }

    public void put(ReactionEnum reaction, Long value) {
        reactionsCounters.put(reaction, value);
    }
}
