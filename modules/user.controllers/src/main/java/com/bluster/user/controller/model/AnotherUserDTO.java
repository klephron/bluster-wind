package com.bluster.user.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.ToString;

import static com.bluster.user.controller.model.AnotherUserDTO.*;

@ToString
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("AnotherUserDTO")
@JsonPropertyOrder({
    USER_ID_PROPERTY, USERNAME_PROPERTY, FIRSTNAME_PROPERTY, LASTNAME_PROPERTY,
    ABOUT_ME_PROPERTY, EMAIL_PROPERTY, PHONE_PROPERTY, BIRTHDATE_PROPERTY,
    SEX_PROPERTY, LOCATION_PROPERTY, FOLLOWERS_PROPERTY, FOLLOWINGS_PROPERTY,
    FOLLOWS_YOU_PROPERTY, IS_FOLLOWED_PROPERTY, ACCOUNT_TYPE_PROPERTY, IS_MINE_PROPERTY
})
public class AnotherUserDTO extends UserDTO {

    public static final String FOLLOWS_YOU_PROPERTY = "followsYou";
    private Boolean followsYou;

    public static final String IS_FOLLOWED_PROPERTY = "isFollowed";
    private Boolean isFollowed;

    public static final String IS_MINE_PROPERTY = "isMine";
    private boolean isMine;

    @JsonProperty(IS_MINE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public boolean isMine() {
        return isMine;
    }

    @JsonProperty(IS_MINE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setMine(boolean mine) {
        isMine = mine;
    }

    @JsonProperty(FOLLOWS_YOU_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "true")
    public Boolean getFollowsYou() {
        return followsYou;
    }

    @JsonProperty(FOLLOWS_YOU_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setFollowsYou(Boolean followsYou) {
        this.followsYou = followsYou;
    }

    @JsonProperty(IS_FOLLOWED_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "false")
    public Boolean getFollowed() {
        return isFollowed;
    }

    @JsonProperty(IS_FOLLOWED_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setFollowed(Boolean followed) {
        isFollowed = followed;
    }
}
