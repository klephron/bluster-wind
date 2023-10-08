package com.bluster.discussion.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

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
    private Set<PollOption> pollOptions;

    @OneToOne(mappedBy = "poll", fetch = FetchType.EAGER)
    private DiscussionData discussion;

}
