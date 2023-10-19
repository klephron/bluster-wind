package com.bluster.user;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

@Getter
@RequiredArgsConstructor
public enum SexEnum {
  MALE("male"), FEMALE("female");

  private final String sex;
}
