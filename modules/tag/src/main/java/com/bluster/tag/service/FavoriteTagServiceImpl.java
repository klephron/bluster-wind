package com.bluster.tag.service;

import com.bluster.tag.exception.FavoriteTagAlreadyExistsException;
import com.bluster.tag.exception.FavoriteTagNotFoundException;
import com.bluster.tag.exception.TagNotFoundException;
import com.bluster.tag.model.FavoriteTagData;
import com.bluster.tag.model.TagData;
import com.bluster.tag.repository.FavoriteTagRepository;
import com.bluster.tag.repository.TagRepository;
import com.bluster.tag.service.api.FavoriteTagService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FavoriteTagServiceImpl implements FavoriteTagService {

    private final TagRepository tagRepository;
    private final UserRepository userRepository;
    private final FavoriteTagRepository favoriteTagRepository;

    @Transactional
    @Override
    public void removeFavoriteTag(Long userId, String title) {
        TagData tag = tagRepository.findByTitle(title).orElseThrow(() -> new TagNotFoundException(title));

        FavoriteTagData userTag = favoriteTagRepository.findByUserIdAndTagId(userId, tag.getId()).orElseThrow(() -> new FavoriteTagNotFoundException(tag.getTitle()));
        favoriteTagRepository.delete(userTag);
    }

    @Transactional
    @Override
    public void addFavoriteTags(Long userId, Set<String> titles) {
        UserData user = userRepository.findById(userId).orElseThrow(() -> new UserNotFoundException(userId));
        List<TagData> tags = titles.stream()
            .map(title -> tagRepository.findByTitle(title).orElseThrow(() -> new TagNotFoundException(title)))
            .toList();

        for (TagData tagData : tags) {
            if (favoriteTagRepository.findByUserIdAndTagId(userId, tagData.getId()).isPresent()) {
                throw new FavoriteTagAlreadyExistsException();
            }

            favoriteTagRepository.save(FavoriteTagData.builder()
                .user(user)
                .tag(tagData)
                .build());
        }
    }

    @Transactional(readOnly = true)
    @Override
    public Set<TagData> getFavoriteTags(Long userId) {
        return favoriteTagRepository.findAllByUserId(userId).stream()
            .map(FavoriteTagData::getTag)
            .collect(Collectors.toSet());
    }
}
