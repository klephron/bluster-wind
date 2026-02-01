package com.bluster.user.model;

import java.io.Serializable;
import java.sql.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.Table;
import lombok.*;

@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "`followering`")
public class FolloweringData {

  @EmbeddedId
  private FolloweringPK id;

  // ТОТ КТО ПОДПИСАЛСЯ
  @ManyToOne
  @MapsId("followerId")
  @JoinColumn(name = "follower_id")
  private UserData follower;

  // НА КОГО ПОДПИСАЛСЯ
  @ManyToOne
  @MapsId("followingId")
  @JoinColumn(name = "following_id")
  private UserData following;

  @Column(name = "start")
  private Date start;

  @Embeddable
  @AllArgsConstructor
  @NoArgsConstructor
  @EqualsAndHashCode
  public static class FolloweringPK implements Serializable {
    @Column(name = "follower_id")
    private Long followerId;

    @Column(name = "following_id")
    private Long followingId;
  }
}
