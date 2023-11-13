package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.TagApi;
import com.bluster.discussion.controller.mapper.TagMapper;
import com.bluster.discussion.controller.model.TagDTO;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.service.api.TagService;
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
        return tagService.findAllTags().stream().map(tagMapper::mapFromTagData).toList();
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
