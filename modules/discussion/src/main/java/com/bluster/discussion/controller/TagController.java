package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.TagApi;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.service.api.TagService;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import com.bluster.security.UserDetailsImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class TagController implements TagApi {

    private final TagService tagService;

    @Override
    public List<TagDTO> getAllTags() {
        return tagService.getAllTags();
    }

    @GetMapping("/{title}")
    public TagDTO findByTitle(@PathVariable String title) {
        return tagService.findByTitle(title);
    }

    @PostMapping("/create")
    public void createTag(@RequestBody TagDTO tagDTO) {
        tagService.createTag(tagDTO);
    }

}
