package com.bluster.discussion.model;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "poll_option")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollOptionEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_option_id")
    private Long id;

    @Column(name = "title", nullable = false)
    private String title;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "poll_id", nullable = false)
    private PollEntity poll;
}
