package com.bluster.user.model;

import com.bluster.user.SexEnum;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.Hibernate;

import java.sql.Date;
import java.util.Objects;
import java.util.Set;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
@Table(name = "`user`")
public class UserEntity {

  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;

  @OneToMany(mappedBy = "follower")
  Set<FolloweringEntity> followings;

  @OneToMany(mappedBy = "following")
  Set<FolloweringEntity> following_by;

  @Column(name = "username", nullable = false)
  private String username;

  @Column(name = "password", nullable = false)
  private String password;

  @Column(name = "email")
  private String email;

  @Column(name = "phone")
  private String phone;

  @Column(name = "birth_date", nullable = false)
  private Date birthDate;

  @Column(name = "sex", nullable = false)
  @Enumerated(EnumType.STRING)
  private SexEnum sex;

  @Column(name = "location")
  private String location;

  @ManyToOne
  @JoinColumn(name = "account_type_id")
  private AccountTypeEntity accountTypeId;

  @Override
  public boolean equals(Object o) {
    if (this == o) return true;
    if (o == null || Hibernate.getClass(this) != Hibernate.getClass(o)) return false;
    UserEntity that = (UserEntity) o;
    return id != null && Objects.equals(id, that.id);
  }

  @Override
  public int hashCode() {
    return getClass().hashCode();
  }
}
