package com.bluster.poll.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.*;
import jakarta.persistence.*;
import org.hibernate.annotations.CreationTimestamp;

import java.time.OffsetDateTime;
import java.time.ZoneOffset;

@Entity
@Table(name = "summary")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class SummaryData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "summary_id")
    private Long id;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "poll_id")
    private PollData pollData;

    @Column(name = "text")
    private String text;

    @Column(name = "created_date")
    @CreationTimestamp
    private OffsetDateTime createdDate;

    public void setCreatedDate(OffsetDateTime createdDate) {
        this.createdDate = createdDate.withOffsetSameInstant(ZoneOffset.UTC);
    }
}
