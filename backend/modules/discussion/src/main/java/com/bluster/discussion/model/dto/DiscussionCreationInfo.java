package com.bluster.discussion.model.dto;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollPageData;
import lombok.AllArgsConstructor;
import lombok.Getter;

import java.util.ArrayList;
import java.util.List;

@AllArgsConstructor
@Getter
public class DiscussionCreationInfo {
    private final DiscussionData discussionData;
    private final PollData pollData;
    private final List<PollPageData> pollPageData;

    public static PollInfoBuilder builder() {
        return new PollInfoBuilder();
    }

    public static class PollInfoBuilder {
        private DiscussionData discussionData;
        private PollData pollData;
        private final List<PollPageData> pollPageData = new ArrayList<>();

        public PollInfoBuilder discussion(DiscussionData discussionData) {
            this.discussionData = discussionData;
            return this;
        }

        public PollInfoBuilder page(PollPageData pollPageData) {
            this.pollPageData.add(pollPageData);
            return this;
        }

        public PollInfoBuilder pages(List<PollPageData> pollPageData) {
            this.pollPageData.addAll(pollPageData);
            return this;
        }

        public PollInfoBuilder poll(PollData pollData) {
            this.pollData = pollData;
            return this;
        }

        public DiscussionCreationInfo build() {
            return new DiscussionCreationInfo(discussionData, pollData, pollPageData);
        }
    }
}
