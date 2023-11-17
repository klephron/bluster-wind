package com.bluster.discussion.repository;

import com.bluster.discussion.model.FavoriteTagData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FavoriteTagRepository extends JpaRepository<FavoriteTagData, Long> {

    Optional<FavoriteTagData> findByUserIdAndTagId(Long userId, Long tagId);

    List<FavoriteTagData> findAllByUserId(Long userId);
}
