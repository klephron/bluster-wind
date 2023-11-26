package com.bluster.tag.controller;

import com.bluster.tag.controller.api.TagApi;
import com.bluster.tag.controller.mapper.TagMapper;
import com.bluster.tag.controller.model.TagDTO;
import com.bluster.tag.model.TagData;
import com.bluster.tag.service.api.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class TagController implements TagApi {

    private final TagService tagService;
    private final TagMapper tagMapper;

    @Override
    public List<TagDTO> getAllTags() {
        return tagService.getAllTags().stream().map(tagMapper::mapFromTagData).toList();
    }

    @GetMapping("/{title}")
    public TagDTO findByTitle(@PathVariable String title) {
        return tagMapper.mapFromTagData(tagService.findByTitle(title));
    }

    @PostMapping("/create")
    public void createTag(@RequestBody TagDTO tagDTO) {
        TagData tagData = tagMapper.mapFromTagDTO(tagDTO);
        tagService.createTag(tagData);
    }
}
