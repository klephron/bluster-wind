package com.bluster.discussion.mapper;

import com.bluster.discussion.model.PollOptionEntity;
import com.bluster.discussion.model.dto.PollOptionDTO;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class PollOptionMapper extends ModelMapper {

    public PollOptionEntity mapFromPollOptionDTO(PollOptionDTO pollOptionDTO) {
        return map(pollOptionDTO, PollOptionEntity.class);
    }
}
