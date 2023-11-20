package com.bluster.user.repository;

import com.bluster.user.model.FolloweringData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface FolloweringRepository extends JpaRepository<FolloweringData, FolloweringData.FolloweringPK> {
    boolean existsByFollowerIdAndFollowingId(Long followerId, Long followedId);
}
