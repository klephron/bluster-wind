package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.FavoriteTagApi;
import com.bluster.discussion.controller.mapper.TagMapper;
import com.bluster.discussion.controller.model.TagDTO;
import com.bluster.discussion.service.api.FavoriteTagService;
import com.bluster.user.controller.service.UserAuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

import java.util.Set;
import java.util.stream.Collectors;

@RequiredArgsConstructor
@RestController
@CrossOrigin
public class FavoriteTagController implements FavoriteTagApi {

    private final FavoriteTagService favoriteTagService;
    private final UserAuthService userAuthService;
    private final TagMapper tagMapper;

    @Override
    public ResponseEntity<Void> removeFavoriteTag(String title) {
        Long userId = userAuthService.getUserId();
        favoriteTagService.removeFavoriteTag(userId, title);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> addFavoriteTags(Set<TagDTO> tagDTOS) {
        Long userId = userAuthService.getUserId();
        favoriteTagService.addFavoriteTags(userId, tagDTOS.stream()
            .map(TagDTO::getTitle)
            .collect(Collectors.toSet()));
        return new ResponseEntity<>(HttpStatus.CREATED);
    }

    @Override
    public Set<TagDTO> getFavoriteTags(Long userId) {
        return favoriteTagService.getFavoriteTags(userId).stream()
            .map(tagMapper::mapFromTagData)
            .collect(Collectors.toSet());
    }
}
