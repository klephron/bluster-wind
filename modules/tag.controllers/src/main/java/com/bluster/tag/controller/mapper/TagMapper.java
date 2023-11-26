package com.bluster.tag.controller.mapper;

import com.bluster.tag.controller.model.TagDTO;
import com.bluster.tag.model.TagData;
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
