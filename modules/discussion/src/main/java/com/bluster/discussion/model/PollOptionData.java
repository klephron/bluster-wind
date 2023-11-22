package com.bluster.discussion.model;

import com.bluster.user.model.UserData;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "poll_option")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollOptionData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_option_id")
    private Long id;

    @Column(name = "title", nullable = false)
    private String title;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "poll_id", nullable = false)
    private PollData poll;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "poll_page_id")
    private PollPageData pollPageData;

    @ManyToOne
    @JoinTable(
        name = "poll_vote",
        joinColumns = {@JoinColumn(name = "poll_option_id")},
        inverseJoinColumns = {@JoinColumn(name = "user_id")}
    )
    private UserData user;
}
