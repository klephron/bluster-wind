package com.bluster.poll.controller.mapper;

import com.bluster.poll.controller.model.PollOptionDTO;
import com.bluster.poll.model.PollOptionData;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class PollOptionMapper extends ModelMapper {

    public PollOptionData mapFromPollOptionDTO(PollOptionDTO pollOptionDTO) {
        return map(pollOptionDTO, PollOptionData.class);
    }

    public PollOptionDTO mapFromPollOptionData(PollOptionData pollOptionData) {
        return pollOptionData == null ? null : map(pollOptionData, PollOptionDTO.class);
    }
}
