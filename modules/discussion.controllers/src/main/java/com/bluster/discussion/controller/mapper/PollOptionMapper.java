package com.bluster.discussion.controller.mapper;

import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.controller.model.PollOptionDTO;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class PollOptionMapper extends ModelMapper {

    public PollOptionData mapFromPollOptionDTO(PollOptionDTO pollOptionDTO) {
        return map(pollOptionDTO, PollOptionData.class);
    }
}
