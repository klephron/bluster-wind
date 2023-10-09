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
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * FolloweringEntity
 */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "`followering`")
public class FolloweringEntity {

  @EmbeddedId
  private FolloweringPK id;

  @ManyToOne
  @MapsId("followerId")
  @JoinColumn(name = "follower_id")
  private UserEntity follower;

  @ManyToOne
  @MapsId("followingId")
  @JoinColumn(name = "following_id")
  private UserEntity following;

  @Column(name = "start")
  private Date start;

  @Embeddable
  @EqualsAndHashCode
  public static class FolloweringPK implements Serializable {
    @Column(name = "follower_id")
    private Long followerId;

    @Column(name = "following_id")
    private Long followingId;
  }
}
