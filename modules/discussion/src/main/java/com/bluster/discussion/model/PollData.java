package com.bluster.discussion.model;

import com.bluster.discussion.model.enums.PollDesignEnum;
import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;
import java.util.Set;

@Entity
@Table(name = "poll")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_id")
    private Long id;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "discussion_id")
    private DiscussionData discussion;

    @Column(name = "title")
    private String title;

    @OneToMany(mappedBy = "poll", fetch = FetchType.LAZY)
    private Set<PollOptionData> pollOption;

    @OneToMany(mappedBy = "pollData", fetch = FetchType.LAZY)
    private Set<PollPageData> pollPageData;

    @Column(name = "expiration_date")
    private OffsetDateTime expirationDate;

    @JoinColumn(name = "poll_expiration_id", referencedColumnName = "poll_expiration_id")
    @ManyToOne(fetch = FetchType.LAZY)
    private PollExpirationData pollExpiration;

    @Enumerated(EnumType.STRING)
    @Column(name = "design")
    private PollDesignEnum design;
}
