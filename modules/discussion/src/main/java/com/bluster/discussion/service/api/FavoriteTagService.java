package com.bluster.discussion.service.api;

import com.bluster.discussion.model.TagData;

import java.util.Set;

public interface FavoriteTagService {
    void removeFavoriteTag(Long userId, String title);

    void addFavoriteTags(Long userId, Set<String> titles);

    Set<TagData> getFavoriteTags(Long userId);
}
