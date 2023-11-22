package com.bluster.discussion.model;

import jakarta.persistence.*;
import lombok.*;

import java.util.Set;

@Entity
@Table(name = "poll_page")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollPageData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_page_id")
    private Long id;

    @Column(name = "poll_options")
    @OneToMany(mappedBy = "pollPageData", fetch = FetchType.LAZY)
    private Set<PollOptionData> pollOptions;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "poll_id")
    private PollData pollData;
}
