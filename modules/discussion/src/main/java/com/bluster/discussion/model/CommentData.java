package com.bluster.discussion.model;

import com.bluster.discussion.model.enums.StatusEnum;
import com.bluster.user.model.UserData;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;

import java.time.OffsetDateTime;

@Entity
@Table(name = "discussion_comment")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CommentData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "disc_comm_id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "discussion_id")
    private DiscussionData discussion;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserData user;

    @Column(name = "text")
    private String text;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_comm_id", referencedColumnName = "disc_comm_id")
    private CommentData parentComment;

    @Column(name = "date_created")
    @CreationTimestamp
    private OffsetDateTime createdDate;

    @Column(name = "status")
    @Enumerated(EnumType.STRING)
    private StatusEnum status;

}
