package com.bluster.user;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

@Getter
@RequiredArgsConstructor
public enum SexEnum {
  MALE("male"), FEMALE("female");

  private final String stringValue;

  public static SexEnum fromString(String text) {
    for (SexEnum sex : SexEnum.values()) {
      if (sex.stringValue.equalsIgnoreCase(text)) {
        return sex;
      }
    }
    throw new IllegalArgumentException("No constant with text " + text + " found in SexEnum");
  }

}
