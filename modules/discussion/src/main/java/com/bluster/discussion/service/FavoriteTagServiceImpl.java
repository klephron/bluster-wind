package com.bluster.discussion.service;

import com.bluster.discussion.exception.TagNotFoundException;
import com.bluster.discussion.model.FavoriteTagData;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.repository.FavoriteTagRepository;
import com.bluster.discussion.repository.TagRepository;
import com.bluster.discussion.service.api.FavoriteTagService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FavoriteTagServiceImpl implements FavoriteTagService {

    private final TagRepository tagRepository;
    private final UserRepository userRepository;
    private final FavoriteTagRepository favoriteTagRepository;

    @Transactional
    public void removeFavoriteTag(Long userId, String title) {
        TagData tag = tagRepository.findByTitle(title).orElseThrow(() -> new TagNotFoundException(title));

        Optional<FavoriteTagData> userTag = favoriteTagRepository.findByUserIdAndTagId(userId, tag.getId());
        userTag.ifPresent(favoriteTagRepository::delete);
    }

    @Transactional
    public void addFavoriteTags(Long userId, Set<String> titles) {
        UserData user = userRepository.findById(userId).orElseThrow(() -> new UserNotFoundException(userId));
        List<TagData> tagIds = titles.stream()
            .map(title -> tagRepository.findByTitle(title).orElseThrow(() -> new TagNotFoundException(title)))
            .toList();
        tagIds.forEach(tag -> favoriteTagRepository.save(FavoriteTagData.builder()
            .user(user)
            .tag(tagRepository.findByTitle(tag.getTitle()).orElseThrow(() -> new TagNotFoundException(tag.getTitle())))
            .build()));
    }

    @Transactional(readOnly = true)
    public Set<TagData> getFavoriteTags(Long userId) {
        return favoriteTagRepository.findAllByUserId(userId).stream()
            .map(FavoriteTagData::getTag)
            .collect(Collectors.toSet());
    }
}
