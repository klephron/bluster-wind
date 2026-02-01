package com.bluster.user.controller.model;

import com.bluster.user.model.Sex;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import java.time.OffsetDateTime;

import static com.bluster.user.controller.model.UpdateProfileDTO.*;

@Builder
@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("UpdateProfileDTO")
@JsonPropertyOrder({
    FIRSTNAME_PROPERTY, LASTNAME_PROPERTY, ABOUT_ME_PROPERTY, EMAIL_PROPERTY,
    BIRTHDATE_PROPERTY, SEX_PROPERTY, LOCATION_PROPERTY, ACCOUNT_TYPE_PROPERTY
})
public class UpdateProfileDTO {

    public static final String EMAIL_PROPERTY = "email";
    private String email;

    public static final String FIRSTNAME_PROPERTY = "firstname";
    private String firstname;

    public static final String LASTNAME_PROPERTY = "lastname";
    private String lastname;

    public static final String ABOUT_ME_PROPERTY = "aboutMe";
    private String aboutMe;

    public static final String BIRTHDATE_PROPERTY = "birthDate";
    private OffsetDateTime birthDate;

    public static final String SEX_PROPERTY = "sex";
    private Sex sex;

    public static final String LOCATION_PROPERTY = "location";
    private String location;

    public static final String ACCOUNT_TYPE_PROPERTY = "accountType";
    private String accountType;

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

    @JsonProperty(FIRSTNAME_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "Douglas")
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
    @Schema(example = "Jefferson")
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

    @JsonProperty(BIRTHDATE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "2012-04-21T18:25:43-05:00")
    public OffsetDateTime getBirthDate() {
        return this.birthDate;
    }

    @JsonProperty(BIRTHDATE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setBirthDate(OffsetDateTime birthDate) {
        this.birthDate = birthDate;
    }

    @JsonProperty(SEX_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "MALE")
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
}
