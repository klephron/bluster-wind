package com.bluster.discussion.repository.keys;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.user.model.UserData;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.io.Serializable;

//@Embeddable
@AllArgsConstructor
@NoArgsConstructor
@EqualsAndHashCode
public class DiscussionReactionCompositeKey implements Serializable {

    private DiscussionData discussion;

    private UserData user;
}
