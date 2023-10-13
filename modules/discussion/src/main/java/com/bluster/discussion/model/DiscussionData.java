package com.bluster.discussion.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.HashSet;
import java.util.List;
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
    @JoinColumn(name = "poll_id")
    @JsonIgnore
    private PollData poll;

    @OneToMany(fetch = FetchType.LAZY)
    @JoinColumn(name = "discussion_id")
    @JsonManagedReference
    private Set<TagData> tags = new HashSet<>();
}
