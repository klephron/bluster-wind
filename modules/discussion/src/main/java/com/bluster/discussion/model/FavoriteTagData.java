package com.bluster.discussion.model;

import com.bluster.user.model.UserData;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "user_fav_tag")
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class FavoriteTagData {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "fav_tag_id")
    private Long id;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private UserData user;

    @ManyToOne
    @JoinColumn(name = "tag_id", nullable = false)
    private TagData tag;
}
