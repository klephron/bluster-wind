package com.bluster.poll.model;

import com.bluster.poll.model.enums.CauseType;
import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;
import java.time.ZoneOffset;

@Entity
@Table(name = "poll_expiration")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollExpirationData {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_expiration_id")
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(name = "cause")
    private CauseType cause;

    @Column(name = "expired_date")
    private OffsetDateTime expiredDate;

    public void setExpiredDate(OffsetDateTime expiredDate) {
        this.expiredDate = expiredDate.withOffsetSameInstant(ZoneOffset.UTC);
    }
}
