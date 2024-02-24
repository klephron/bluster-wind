package com.bluster.poll.model;

import com.bluster.user.model.UserData;
import jakarta.persistence.*;
import lombok.*;

import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.util.Set;

@Entity
@Table(name = "poll")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PollData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "poll_id")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserData user;

    @Column(name = "title")
    private String title;

    @OneToMany(mappedBy = "poll", fetch = FetchType.LAZY)
    private Set<PollOptionData> pollOption;

    @OneToMany(mappedBy = "pollData", fetch = FetchType.LAZY)
    private Set<PollPageData> pollPageData;

    @Column(name = "expiration_date")
    private OffsetDateTime expirationDate;

    @JoinColumn(name = "poll_expiration_id", referencedColumnName = "poll_expiration_id")
    @ManyToOne(fetch = FetchType.LAZY)
    private PollExpirationData pollExpiration;

    public void setExpirationDate(OffsetDateTime expirationDate) {
        this.expirationDate = expirationDate.withOffsetSameInstant(ZoneOffset.UTC);
    }
}
