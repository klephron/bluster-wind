package com.bluster.discussion.repository.keys;

import com.bluster.discussion.model.CommentData;
import com.bluster.user.model.UserData;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.io.Serializable;

//@Embeddable
@AllArgsConstructor
@NoArgsConstructor
@EqualsAndHashCode
public class CommentReactionCompositeKey implements Serializable {

    private CommentData comment;

    private UserData user;
}
