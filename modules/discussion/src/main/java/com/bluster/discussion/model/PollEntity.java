package com.bluster.discussion.model;

import jakarta.annotation.Nullable;
import jakarta.persistence.*;
import lombok.*;

import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "poll")
@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_id")
    private Long id;

    @Column(name = "title")
    @Nullable
    private String title;

    @OneToMany(mappedBy = "poll", fetch = FetchType.LAZY)
    @NonNull
    private Set<PollOptionEntity> pollOptionEntities = new HashSet<>();

    @OneToOne(mappedBy = "poll", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    @NonNull
    private DiscussionEntity discussion;

}
