package com.bluster.tag.repository;

import com.bluster.tag.model.TagData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface TagRepository extends JpaRepository<TagData, Long> {

    boolean existsByTitle(String title);

    Optional<TagData> findByTitle(String title);
}
