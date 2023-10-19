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

import static com.bluster.user.request.LoginRequest.*;


@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonPropertyOrder({
  USERNAME_PROPERTY, PASSWORD_PROPERTY
})
@JsonTypeName("LoginRequest")
public class LoginRequest {

  public static final String USERNAME_PROPERTY = "username";
  private String username;

  public static final String PASSWORD_PROPERTY = "password";
  private String password;

  @JsonProperty(USERNAME_PROPERTY)
  @JsonInclude(value = JsonInclude.Include.ALWAYS)
  @Schema(example = "nickname")
  public String getUsername() {
    return this.username;
  }

  @JsonProperty(PASSWORD_PROPERTY)
  @JsonInclude(value = JsonInclude.Include.ALWAYS)
  @Schema(example = "password")
  public String getPassword() {
    return this.password;
  }
}
