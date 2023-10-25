package com.bluster.discussion.model;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;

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
