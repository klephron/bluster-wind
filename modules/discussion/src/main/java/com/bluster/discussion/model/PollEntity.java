package com.bluster.discussion.model;

import jakarta.persistence.*;
import lombok.*;

import java.util.Set;

@Entity
@Table(name = "poll")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_id")
    private Long id;

    @Column(name = "title")
    private String title;

    @OneToMany(mappedBy = "poll", fetch = FetchType.LAZY)
    private Set<PollOptionEntity> pollOptionEntities;
}
