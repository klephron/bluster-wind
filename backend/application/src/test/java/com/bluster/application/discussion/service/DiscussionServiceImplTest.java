package com.bluster.application.discussion.service;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.DiscussionCreationInfo;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.DiscussionServiceImpl;
import com.bluster.discussion.service.ReactionCacheServiceImpl;
import com.bluster.poll.exception.PollOptionsEmptyException;
import com.bluster.poll.exception.PollPageEmptyException;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollOptionData;
import com.bluster.poll.model.PollPageData;
import com.bluster.poll.repository.PollOptionRepository;
import com.bluster.poll.repository.PollPageRepository;
import com.bluster.poll.service.PollServiceImpl;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;

import java.util.*;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class DiscussionServiceImplTest {

    @InjectMocks
    private DiscussionServiceImpl discussionService;

    @Mock
    private DiscussionRepository discussionRepository;

    @Mock
    private PollOptionRepository pollOptionRepository;

    @Mock
    private PollPageRepository pollPageRepository;

    @Mock
    private PollServiceImpl pollService;

    @Mock
    private ReactionCacheServiceImpl reactionCacheService;

    @Mock
    private UserRepository userRepository;

    private UserData userData;
    private PollData pollData;
    private DiscussionData discussionData;
    private PollOptionData pollOptionData;

    @BeforeEach
    public void setUp() {
        pollData = new PollData();
        pollData.setPollOption(new HashSet<>());

        discussionData = new DiscussionData();
        discussionData.setId(1L);
        pollOptionData = new PollOptionData();
        userData = new UserData();

        PollPageData pollPageData = new PollPageData();
        pollPageData.setPollOptions(Collections.singleton(pollOptionData));

        pollOptionData = new PollOptionData();
    }

    @Test
    public void createTestWithPagePoll() {
        when(userRepository.findById(1L)).thenReturn(java.util.Optional.of(userData));
        when(pollService.savePoll(any(PollData.class))).thenReturn(pollData);
        when(discussionRepository.save(any(DiscussionData.class))).thenReturn(discussionData);

        Set<PollOptionData> pollOptionData1 = new HashSet<>();
        pollOptionData1.add(pollOptionData);

        DiscussionCreationInfo discussionCreationInfo = DiscussionCreationInfo.builder()
            .poll(PollData.builder().build())
            .discussion(DiscussionData.builder().build())
            .pages(List.of(PollPageData.builder().pollOptions(pollOptionData1).build()))
            .build();

        discussionService.create(1L, discussionCreationInfo);

        verify(discussionRepository, times(1)).save(any(DiscussionData.class));
        verify(pollOptionRepository, times(1)).saveAll(anySet());
        verify(pollPageRepository, times(1)).save(any(PollPageData.class));
        verify(reactionCacheService, times(1)).createCounters(ReactableEnum.DISCUSSION, 1L);
    }

    @Test
    public void create_withPagesPoll() {
        when(userRepository.findById(1L)).thenReturn(java.util.Optional.of(userData));
        when(pollService.savePoll(any(PollData.class))).thenReturn(pollData);
        when(discussionRepository.save(any(DiscussionData.class))).thenReturn(discussionData);

        Set<PollOptionData> pollOptionData1 = new HashSet<>();
        pollOptionData1.add(pollOptionData);

        List<PollPageData> pollPageDataList = new ArrayList<>();
        pollPageDataList.add(PollPageData.builder().pollOptions(pollOptionData1).build());
        pollPageDataList.add(PollPageData.builder().pollOptions(pollOptionData1).build());

        DiscussionCreationInfo discussionCreationInfo = DiscussionCreationInfo.builder()
            .poll(PollData.builder().build())
            .discussion(DiscussionData.builder().build())
            .pages(pollPageDataList)
            .build();

        discussionService.create(1L, discussionCreationInfo);

        verify(discussionRepository, times(1)).save(any(DiscussionData.class));
        verify(pollOptionRepository, times(1)).saveAll(anySet());
        verify(pollPageRepository, times(2)).save(any(PollPageData.class));
        verify(reactionCacheService, times(1)).createCounters(ReactableEnum.DISCUSSION, 1L);
    }

    @Test
    public void createDiscussion_PollPageEmptyException() {
        when(userRepository.findById(1L)).thenReturn(java.util.Optional.of(userData));
        when(pollService.savePoll(any(PollData.class))).thenReturn(pollData);
        when(discussionRepository.save(any(DiscussionData.class))).thenReturn(discussionData);

        DiscussionCreationInfo discussionCreationInfo = DiscussionCreationInfo.builder()
            .poll(PollData.builder().build())
            .discussion(DiscussionData.builder().build())
            .pages(new ArrayList<>())
            .build();
        assertThrows(PollPageEmptyException.class, () -> discussionService.create(1L, discussionCreationInfo));
    }

    @Test
    public void createDiscussion_PollOptionsEmptyException() {
        when(userRepository.findById(1L)).thenReturn(java.util.Optional.of(userData));
        when(pollService.savePoll(any(PollData.class))).thenReturn(pollData);
        when(discussionRepository.save(any(DiscussionData.class))).thenReturn(discussionData);

        DiscussionCreationInfo discussionCreationInfo = DiscussionCreationInfo.builder()
            .poll(PollData.builder().build())
            .discussion(DiscussionData.builder().build())
            .pages(List.of(PollPageData.builder().pollOptions(new HashSet<>()).build()))
            .build();
        assertThrows(PollOptionsEmptyException.class, () -> discussionService.create(1L, discussionCreationInfo));
    }
}
