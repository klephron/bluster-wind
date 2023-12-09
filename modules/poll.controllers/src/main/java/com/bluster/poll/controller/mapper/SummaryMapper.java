package com.bluster.poll.controller.mapper;

import com.bluster.poll.controller.model.SummaryDTO;
import com.bluster.poll.model.SummaryData;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class SummaryMapper extends ModelMapper {

    public SummaryDTO mapFromSummaryData(SummaryData summaryData) {
        return map(summaryData, SummaryDTO.class);
    }
}
