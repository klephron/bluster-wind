package com.bluster.discussion.model;

import com.bluster.poll.model.PollData;
import com.bluster.poll.model.enums.DiscussionDesignEnum;
import com.bluster.tag.model.TagData;
import com.bluster.user.model.UserData;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.OffsetDateTime;
import java.util.Set;

@Entity
@Table(name = "discussion")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class DiscussionData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "discussion_id")
    private Long id;

    @Column(name = "title")
    private String title;

    @Column(name = "text")
    private String text;

    @Column(name = "created_date")
    @CreationTimestamp
    private OffsetDateTime createdDate;

    @Enumerated(EnumType.STRING)
    @Column(name = "design")
    private DiscussionDesignEnum design;

    @Column(name = "updated_date")
    @UpdateTimestamp
    private OffsetDateTime updatedDate;

    @Column(name = "watch_count")
    private Integer watchCount;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserData user;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "poll_id")
    private PollData poll;

    @ManyToMany
    @JoinTable(
        name = "discussion_tag",
        joinColumns = {@JoinColumn(name = "discussion_id")},
        inverseJoinColumns = {@JoinColumn(name = "tag_id")}
    )
    private Set<TagData> tags;
}
