package com.bluster.discussion.repository;

import com.bluster.discussion.model.TagEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface TagRepository extends JpaRepository<TagEntity, Long> {

  TagEntity findByTitle(String title);
}
