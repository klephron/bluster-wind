package com.bluster.discussion.mapper;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.dto.PollDTO;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class PollMapper extends ModelMapper {
    public PollDTO mapFromPollData(PollData pollData) {
        return map(pollData, PollDTO.class);
    }
}
