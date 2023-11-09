package com.bluster.discussion.repository;

import com.bluster.discussion.model.TagData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface TagRepository extends JpaRepository<TagData, Long> {

  TagData findByTitle(String title);

  boolean existsByTitle(String title);

}
