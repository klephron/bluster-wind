package com.bluster.discussion.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.annotation.Nullable;
import jakarta.persistence.*;
import lombok.*;

import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "discussion")
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class DiscussionEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "discussion_id")
    private Long id;

    @Column(name = "title")
    @Nullable
    private String title;

    @Column(name = "text")
    @Nullable
    private String text;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "poll_id")
    @JsonIgnore
    @NonNull
    private PollEntity poll;

    @OneToMany(fetch = FetchType.LAZY)
    @JoinColumn(name = "discussion_id")
    @JsonManagedReference
    @Nullable
    private Set<TagEntity> tags = new HashSet<>();
}
