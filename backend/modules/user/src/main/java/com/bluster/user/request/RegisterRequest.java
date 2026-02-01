package com.bluster.user.request;

import com.bluster.user.model.Sex;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import java.time.OffsetDateTime;

import static com.bluster.user.request.RegisterRequest.*;

@ToString
@EqualsAndHashCode
@AllArgsConstructor()
@NoArgsConstructor
@JsonPropertyOrder({
    USERNAME_PROPERTY, FIRSTNAME_PROPERTY, LASTNAME_PROPERTY, BIRTH_DATE_PROPERTY,
    PHONE_PROPERTY, LOCATION_PROPERTY, SEX_PROPERTY, PASSWORD_PROPERTY,

})
@JsonTypeName("RegisterRequest")
public class RegisterRequest {

    public static final String USERNAME_PROPERTY = "username";
    public static final String BIRTH_DATE_PROPERTY = "birthDate";
    public static final String PHONE_PROPERTY = "phone";
    public static final String LOCATION_PROPERTY = "location";
    public static final String SEX_PROPERTY = "sex";
    public static final String PASSWORD_PROPERTY = "password";
    public static final String FIRSTNAME_PROPERTY = "firstname";
    public static final String LASTNAME_PROPERTY = "lastname";

    private String username;

    private String firstname;

    private String lastname;

    private OffsetDateTime birthDate;

    private String phone;

    private String location;

    private Sex sex;

    private String password;

    @JsonProperty(USERNAME_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "nickname")
    public String getUsername() {
        return this.username;
    }

    @JsonProperty(BIRTH_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)

    @Schema(example = "2012-04-21T18:25:43-05:00")
    public OffsetDateTime getBirthDate() {
        return this.birthDate;
    }

    @JsonProperty(PHONE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "+79195693482")
    public String getPhone() {
        return this.phone;
    }

    @JsonProperty(SEX_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "male")
    public Sex getSex() {
        return this.sex;
    }

    @JsonProperty(PASSWORD_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "password")
    public String getPassword() {
        return this.password;
    }

    @JsonProperty(LOCATION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "Saint-Petersburg")
    public String getLocation() {
        return this.location;
    }

    @JsonProperty(FIRSTNAME_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "Thomas")
    public String getFirstname() {
        return firstname;
    }

    @JsonProperty(LASTNAME_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "Johnson")
    public String getLastname() {
        return lastname;
    }
}
