package com.bluster.user.service.api;

import com.bluster.user.model.UserData;
import org.springframework.lang.NonNull;

public interface AuthService {

  UserData register(@NonNull UserData user);

  String login(@NonNull UserData request);
}
