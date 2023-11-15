package com.bluster.user.service.api;

import com.bluster.user.model.UserData;

public interface UserService {

    UserData getProfile(Long userId);

}
