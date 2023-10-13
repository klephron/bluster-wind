package com.bluster.discussion.model;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "discussion")
@NoArgsConstructor
@Getter
@Setter
public class DiscussionData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "discussion_id")
    private Long id;

    @Column(name = "title")
    private String title;

    @Column(name = "text")
    private String text;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "id")
    private PollData poll;

    @OneToMany(mappedBy = "discussion", fetch = FetchType.LAZY)
    private Set<TagData> tags = new HashSet<>();
}
