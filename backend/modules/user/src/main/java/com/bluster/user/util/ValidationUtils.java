package com.bluster.user.util;

import lombok.experimental.UtilityClass;

@UtilityClass
public class ValidationUtils {

    private static final String usernamePattern = "^[a-zA-Z0-9]{6,}$";
    public static boolean validateUsername(String username) {
        return username.matches(usernamePattern);
    }

    private static final String firstnamePattern = "^[a-zA-zа-яА-Я]*$";
    public static boolean validateFirstname(String firstname) {
        return firstname.matches(firstnamePattern);
    }

    private static final String lastnamePattern = "^[a-zA-zа-яА-Я]*$";
    public static boolean validateLastname(String lastname) {
        return lastname.matches(lastnamePattern);
    }

    private static final String passwordPattern = "^[a-zA-Z0-9]{6,}$";
    public static boolean validatePassword(String password) {
        return password.matches(passwordPattern);
    }

    private static final String phonePattern = "^\\+7\\d{10}$";
    public static boolean validatePhone(String phone) {
        return phone.matches(phonePattern);
    }
}
