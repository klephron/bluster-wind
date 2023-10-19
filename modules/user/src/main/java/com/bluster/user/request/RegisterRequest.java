package com.bluster.user.request;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import static com.bluster.user.request.RegisterRequest.*;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonPropertyOrder({
  USERNAME_PROPERTY, BIRTH_DATE_PROPERTY, LOCATION_PROPERTY, SEX_PROPERTY, PASSWORD_PROPERTY
})
@JsonTypeName("RegisterRequest")
public class RegisterRequest {

  public static final String USERNAME_PROPERTY = "username";
  private String username;

  public static final String BIRTH_DATE_PROPERTY = "birthDate";
  private String birthDate;

  public static final String LOCATION_PROPERTY = "location";
  private String location;

  public static final String SEX_PROPERTY = "sex";
  private String sex;

  public static final String PASSWORD_PROPERTY = "password";
  private String password;

  @JsonProperty(USERNAME_PROPERTY)
  @JsonInclude(value = JsonInclude.Include.ALWAYS)
  @Schema(example = "nickname")
  public String getUsername() {
    return this.username;
  }

  @JsonProperty(BIRTH_DATE_PROPERTY)
  @JsonInclude(value = JsonInclude.Include.ALWAYS)
  @Schema(example = "22.02.2002")
  public String getBirthDate() {
    return this.birthDate;
  }

  @JsonProperty(SEX_PROPERTY)
  @JsonInclude(value = JsonInclude.Include.ALWAYS)
  @Schema(example = "male")
  public String getSex() {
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
}
