package com.bluster.discussion.repository;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.user.model.UserData;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface DiscussionRepository extends JpaRepository<DiscussionData, Long> {

    @Query("SELECT d FROM DiscussionData d JOIN d.tags t WHERE t.title = :tagName ORDER BY d.createdDate DESC")
    Page<DiscussionData> findByTagsTitleOrderByCreatedDateDesc(@Param("tagName") String tagName, Pageable pageable);

    Page<DiscussionData> findAllByOrderByCreatedDateDesc(Pageable pageable);

    @Query("SELECT d.user FROM DiscussionData d WHERE d = :discussionData")
    UserData findUserByDiscussion(@Param("discussionData") DiscussionData discussionData);

    boolean existsByIdAndUserId(Long discussionId, Long userId);

    Page<DiscussionData> findAllByUserIdOrderByCreatedDateDesc(Long userId, Pageable pageable);
}
