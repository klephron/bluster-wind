package com.bluster.user.model;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

@Getter
@RequiredArgsConstructor
public enum Sex {
  MALE("male"), FEMALE("female");

  private final String stringValue;

  public static Sex fromString(String text) {
    for (Sex sex : Sex.values()) {
      if (sex.stringValue.equalsIgnoreCase(text)) {
        return sex;
      }
    }
    throw new IllegalArgumentException("No constant with text " + text + " found in SexEnum");
  }

}
