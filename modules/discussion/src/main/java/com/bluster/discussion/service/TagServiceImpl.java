package com.bluster.discussion.service;

import com.bluster.discussion.exception.TagAlreadyExistsException;
import com.bluster.discussion.exception.TagNotFoundException;
import com.bluster.discussion.mapper.TagMapper;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.repository.TagRepository;
import com.bluster.discussion.service.api.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class TagServiceImpl implements TagService {

    private static final String REDIS_TAG_KEY = "tag";
    private final RedisTemplate<String, String> redisTemplate;
    private final TagRepository tagRepository;
    private final TagMapper tagMapper;

    @Override
    @Transactional
    public List<TagDTO> getAllTags() {
        Map<Object, Object> entries = redisTemplate.opsForHash().entries(REDIS_TAG_KEY);
        if (!entries.isEmpty()) {
            return entries.values().stream()
                .map(String.class::cast)
                .map(title -> TagDTO.builder()
                    .title(title)
                    .build())
                .toList();
        } else {
            return tagRepository.findAll().stream().map(tagMapper::mapFromTagData).toList();
        }
    }

    @Override
    @Transactional
    @Cacheable(value = REDIS_TAG_KEY, key = "#title", sync = true)
    public TagDTO findByTitle(String title) {
        return tagMapper.mapFromTagData(tagRepository.findByTitle(title).orElseThrow(() -> new TagNotFoundException(title)));
    }

    @Override
    @Transactional
    @CacheEvict(value = REDIS_TAG_KEY, allEntries = true)
    public void createTag(TagDTO tag) {
        if (tagRepository.findByTitle(tag.getTitle()).isPresent()) {
            throw new TagAlreadyExistsException();
        }
        TagData savedTag = tagRepository.save(tagMapper.mapFromTagDTO(tag));
        redisTemplate.opsForHash().put(REDIS_TAG_KEY, savedTag.getId().toString(), savedTag.getTitle());
    }

    @Override
    @Transactional
    @CacheEvict(value = REDIS_TAG_KEY, allEntries = true)
    public void deleteTag(String title) {
        TagData data = tagRepository.findByTitle(title).orElseThrow(() -> new TagNotFoundException(title));
        tagRepository.deleteById(data.getId());
        redisTemplate.opsForHash().delete(REDIS_TAG_KEY, data.getId().toString());
    }
}
