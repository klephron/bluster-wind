package com.bluster.discussion.service;

import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.ReactionCacheService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import java.util.Objects;

@Service
@RequiredArgsConstructor
public class ReactionCacheServiceImpl implements ReactionCacheService {

    private final StringRedisTemplate redisTemplate;

    private final String UPVOTES = "upvotes";

    private final String DOWNVOTES = "downvotes";

    private final String DISCUSSION_PREFIX = "disc_";

    private final String COMMENT_PREFIX = "comm_";

    @Override
    public void createCounters(ReactableEnum entity, Long entityId) {
        String entityIdStr = formEntityId(entity, entityId);

        redisTemplate.opsForHash().put(entityIdStr, UPVOTES, "0");
        redisTemplate.opsForHash().put(entityIdStr, DOWNVOTES, "0");
    }

    @Override
    public void incrementCounter(ReactableEnum entity, Long entityId, ReactionEnum reaction) {
        String entityIdStr = formEntityId(entity, entityId);

        switch (reaction) {
            case UPVOTE -> redisTemplate.opsForHash().increment(entityIdStr, UPVOTES, 1);
            case DOWNVOTE -> redisTemplate.opsForHash().increment(entityIdStr, DOWNVOTES, 1);
        }
    }

    @Override
    public void decrementCounter(ReactableEnum entity, Long entityId, ReactionEnum reaction) {
        String entityIdStr = formEntityId(entity, entityId);

        switch (reaction) {
            case UPVOTE -> redisTemplate.opsForHash().increment(entityIdStr, UPVOTES, -1);
            case DOWNVOTE -> redisTemplate.opsForHash().increment(entityIdStr, DOWNVOTES, -1);
        }

    }

    @Override
    public void deleteCounters(ReactableEnum entity, Long entityId) {
        String entityIdStr = formEntityId(entity, entityId);

        redisTemplate.opsForHash().delete(entityIdStr);
    }

    @Override
    public Long getCounter(ReactableEnum entity, Long entityId, ReactionEnum reaction) {
        String entityIdStr = formEntityId(entity, entityId);

        switch (reaction) {
            case UPVOTE -> {
                return Long.parseLong(
                    (String) Objects.requireNonNull(redisTemplate.opsForHash().get(entityIdStr, UPVOTES))
                );
            }
            case DOWNVOTE -> {
                return Long.parseLong(
                    (String) Objects.requireNonNull(redisTemplate.opsForHash().get(entityIdStr, DOWNVOTES))
                );
            }
        }
        return null;
    }

    private String formEntityId(ReactableEnum entity, Long entityId) {
        switch (entity) {
            case DISCUSSION -> {
                return DISCUSSION_PREFIX + entityId;
            }
            case COMMENT -> {
                return COMMENT_PREFIX + entityId;
            }
            default -> throw new IllegalArgumentException();
        }
    }
}
