package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.TagApi;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.service.api.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RequiredArgsConstructor
@RestController
@CrossOrigin
public class TagController implements TagApi {

    private final TagService tagService;

    @Override
    public List<TagDTO> getAllTags() {
        return tagService.findAllTags();
    }
}
