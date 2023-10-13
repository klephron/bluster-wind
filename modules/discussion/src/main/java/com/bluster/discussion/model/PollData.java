package com.bluster.discussion.model;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "poll")
@NoArgsConstructor
@Getter
@Setter
public class PollData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_id")
    private Long id;

    @Column(name = "title")
    private String title;

    @OneToMany(mappedBy = "poll", fetch = FetchType.LAZY)
    private Set<PollOption> pollOptions = new HashSet<>();

    @OneToOne(mappedBy = "poll", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    private DiscussionData discussion;

}
