package com.bluster.discussion.model;

import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.user.model.UserData;
import jakarta.persistence.*;
import lombok.*;

@Table(name = "discussion_comment_reaction")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CommentReactionData {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "disc_comm_id")
    private CommentData commentData;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserData user;

    @Column(name = "reaction")
    @Enumerated(EnumType.STRING)
    private ReactionEnum reaction;

}
