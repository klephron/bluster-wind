package com.bluster.user.controller.model;

import com.bluster.user.model.Sex;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import static com.bluster.user.controller.model.AnotherUserDTO.*;

@Builder
@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("AnotherUserDTO")
@JsonPropertyOrder({
    USER_ID_PROPERTY, USERNAME_PROPERTY, FIRSTNAME_PROPERTY, LASTNAME_PROPERTY,
    ABOUT_ME_PROPERTY, EMAIL_PROPERTY, PHONE_PROPERTY, BIRTHDATE_PROPERTY,
    SEX_PROPERTY, LOCATION_PROPERTY, FOLLOWERS_PROPERTY, FOLLOWINGS_PROPERTY,
    FOLLOWS_YOU_PROPERTY, IS_FOLLOWED_PROPERTY, ACCOUNT_TYPE_PROPERTY
})
public class AnotherUserDTO {

    public static final String USER_ID_PROPERTY = "id";
    private Long id;

    public static final String USERNAME_PROPERTY = "username";
    private String username;

    public static final String FIRSTNAME_PROPERTY = "firstname";
    private String firstname;

    public static final String LASTNAME_PROPERTY = "lastname";
    private String lastname;

    public static final String ABOUT_ME_PROPERTY = "aboutMe";
    private String aboutMe;

    public static final String EMAIL_PROPERTY = "email";
    private String email;

    public static final String PHONE_PROPERTY = "phone";
    private String phone;

    public static final String BIRTHDATE_PROPERTY = "birthDate";
    private String birthDate;

    public static final String SEX_PROPERTY = "sex";
    private Sex sex;

    public static final String LOCATION_PROPERTY = "location";
    private String location;

    public static final String FOLLOWERS_PROPERTY = "followers";
    private Long followers;

    public static final String FOLLOWINGS_PROPERTY = "followings";
    private Long followings;

    public static final String FOLLOWS_YOU_PROPERTY = "followsYou";
    private Boolean followsYou;

    public static final String IS_FOLLOWED_PROPERTY = "isFollowed";
    private Boolean isFollowed;

    public static final String ACCOUNT_TYPE_PROPERTY = "accountType";
    private String accountType;

    @JsonProperty(USERNAME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "nickname")
    public String getUsername() {
        return this.username;
    }

    @JsonProperty(USERNAME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setUsername(String username) {
        this.username = username;
    }

    @JsonProperty(EMAIL_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "test@test.com")
    public String getEmail() {
        return this.email;
    }

    @JsonProperty(EMAIL_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setEmail(String email) {
        this.email = email;
    }

    @JsonProperty(PHONE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "+79195123396")
    public String getPhone() {
        return this.phone;
    }

    @JsonProperty(PHONE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setPhone(String phone) {
        this.phone = phone;
    }

    @JsonProperty(BIRTHDATE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "20-10-2023")
    public String getBirthDate() {
        return this.birthDate;
    }

    @JsonProperty(BIRTHDATE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setBirthDate(String birthDate) {
        this.birthDate = birthDate;
    }

    @JsonProperty(SEX_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "female")
    public Sex getSex() {
        return this.sex;
    }

    @JsonProperty(SEX_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setSex(Sex sex) {
        this.sex = sex;
    }

    @JsonProperty(LOCATION_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "Moscow")
    public String getLocation() {
        return location;
    }

    @JsonProperty(LOCATION_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setLocation(String location) {
        this.location = location;
    }

    @JsonProperty(FOLLOWERS_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "10000")
    public Long getFollowers() {
        return this.followers;
    }

    @JsonProperty(FOLLOWERS_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setFollowers(Long followers) {
        this.followers = followers;
    }

    @JsonProperty(FOLLOWINGS_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "100")
    public Long getFollowings() {
        return this.followings;
    }

    @JsonProperty(FOLLOWINGS_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setFollowings(Long followings) {
        this.followings = followings;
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

    @JsonProperty(ACCOUNT_TYPE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "PUBLIC")
    public String getAccountType() {
        return accountType;
    }

    @JsonProperty(ACCOUNT_TYPE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setAccountType(String accountType) {
        this.accountType = accountType;
    }

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "35")
    public Long getId() {
        return id;
    }

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setId(Long id) {
        this.id = id;
    }

    @JsonProperty(FIRSTNAME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "Thomas")
    public String getFirstname() {
        return firstname;
    }

    @JsonProperty(FIRSTNAME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setFirstname(String firstname) {
        this.firstname = firstname;
    }

    @JsonProperty(LASTNAME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "Johnson")
    public String getLastname() {
        return lastname;
    }

    @JsonProperty(LASTNAME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setLastname(String lastname) {
        this.lastname = lastname;
    }

    @JsonProperty(ABOUT_ME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "У меня завтра свидание, так что этот опрос может решить моё будущее, помогите.")
    public String getAboutMe() {
        return aboutMe;
    }

    @JsonProperty(ABOUT_ME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setAboutMe(String aboutMe) {
        this.aboutMe = aboutMe;
    }
}
