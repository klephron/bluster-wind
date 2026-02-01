package com.bluster.poll.controller.mapper;

import com.bluster.poll.controller.model.PollOptionDTO;
import com.bluster.poll.controller.model.PollPageDTO;
import com.bluster.poll.model.PollPageData;
import lombok.RequiredArgsConstructor;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class PollPageMapper extends ModelMapper {

    private final PollOptionMapper pollOptionMapper;

    public PollPageDTO mapFromPollPageData(PollPageData pollPageData) {
        PollPageDTO pollPageDto = new PollPageDTO();
        pollPageDto.setPollOptions(pollPageData.getPollOptions().stream()
            .map(pollOptionMapper::mapFromPollOptionData)
            .sorted(Comparator.comparingLong(PollOptionDTO::getId))
            .collect(Collectors.toCollection(LinkedHashSet::new)));
        return pollPageDto;
    }

    public PollPageData mapFromPollPageDTO(PollPageDTO pollPageDTO) {
        PollPageData pollPage = new PollPageData();
        pollPage.setPollOptions(pollPageDTO.getPollOptions().stream()
            .map(pollOptionMapper::mapFromPollOptionDTO)
            .collect(Collectors.toSet()));
        return pollPage;
    }
}
