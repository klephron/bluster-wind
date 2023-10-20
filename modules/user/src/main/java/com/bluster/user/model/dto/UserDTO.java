package com.bluster.user.model.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import static com.bluster.user.model.dto.UserDTO.*;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("UserDTO")
@JsonPropertyOrder({
  USERNAME_PROPERTY, EMAIL_PROPERTY, PHONE_PROPERTY,
  BIRTHDATE_PROPERTY, SEX_PROPERTY, LOCATION_PROPERTY,
  ACCOUNT_TYPE_PROPERTY
})
public class UserDTO {

  public static final String USERNAME_PROPERTY = "username";
  private String username;

  public static final String EMAIL_PROPERTY = "username";
  private String email;

  public static final String PHONE_PROPERTY = "username";
  private String phone;

  public static final String BIRTHDATE_PROPERTY = "username";
  private String birthDate;

  public static final String SEX_PROPERTY = "username";
  private String sex;

  public static final String LOCATION_PROPERTY = "username";
  private String location;

  public static final String ACCOUNT_TYPE_PROPERTY = "username";
  private String accountType;

//  @JsonProperty(USERNAME_PROPERTY)
  @JsonInclude(JsonInclude.Include.ALWAYS)
  @Schema(example = "nickname")
  public String getUsername() {
    return this.username;
  }

//  @JsonProperty(EMAIL_PROPERTY)
  @JsonInclude(JsonInclude.Include.ALWAYS)
  @Schema(example = "test@test.com")
  public String getEmail() {
    return this.email;
  }

//  @JsonProperty(PHONE_PROPERTY)
  @JsonInclude(JsonInclude.Include.ALWAYS)
  @Schema(example = "+79195123396")
  public String getPhone() {
    return this.phone;
  }

//  @JsonProperty(BIRTHDATE_PROPERTY)
  @JsonInclude(JsonInclude.Include.ALWAYS)
  @Schema(example = "20-10-2023")
  public String getBirthDate() {
    return this.birthDate;
  }

//  @JsonProperty(SEX_PROPERTY)
  @JsonInclude(JsonInclude.Include.ALWAYS)
  @Schema(example = "female")
  public String getSex() {
    return this.sex;
  }

//  @JsonProperty(LOCATION_PROPERTY)
  @JsonInclude(JsonInclude.Include.ALWAYS)
  @Schema(example = "Moscow")
  public String getLocation() {
    return location;
  }

//  @JsonProperty(ACCOUNT_TYPE_PROPERTY)
  @JsonInclude(JsonInclude.Include.ALWAYS)
  @Schema(example = "PUBLIC")
  public String getAccountType() {
    return accountType;
  }
}
