package com.bluster.discussion.mapper;

import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.dto.TagDTO;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;
@Component
public class TagMapper extends ModelMapper {

    public TagData mapFromTagDTO(TagDTO tagDTO) {
        return map(tagDTO, TagData.class);
    }

    public TagDTO mapFromTagData(TagData tagData) {
        return map(tagData, TagDTO.class);
    }
}
