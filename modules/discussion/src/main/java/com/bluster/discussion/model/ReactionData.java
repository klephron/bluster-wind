package com.bluster.discussion.model;

import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.repository.keys.DiscussionReactionCompositeKey;
import com.bluster.user.model.UserData;
import jakarta.persistence.*;
import lombok.*;

@Table(name = "discussion_reaction")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
@IdClass(DiscussionReactionCompositeKey.class)
@Entity
public class ReactionData {

    @Id
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "discussion_id")
    private DiscussionData discussion;

    @Id
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserData user;

    @Column(name = "reaction")
    @Enumerated(EnumType.STRING)
    private ReactionEnum reaction;
}
