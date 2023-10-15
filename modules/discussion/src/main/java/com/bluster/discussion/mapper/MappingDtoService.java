package com.bluster.discussion.mapper;

import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.model.DiscussionEntity;
import com.bluster.discussion.model.DiscussionData;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class MappingDtoService extends ModelMapper {

  public DiscussionDTO mapToDiscussionDTO(DiscussionEntity discussionEntity) {return map(discussionEntity, DiscussionDTO.class);}
  public DiscussionData mapFromDiscussionDTO(DiscussionDTO discussionDTO) {
    return map(discussionDTO, DiscussionData.class);
  }
}
