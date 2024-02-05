package com.bluster.user.service;

import com.bluster.security.config.KeycloakClient;
import com.bluster.user.exception.*;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.AccountTypeRepository;
import com.bluster.user.repository.UserRepository;
import com.bluster.user.service.api.AuthService;
import com.bluster.user.util.ValidationUtils;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.keycloak.admin.client.resource.RoleResource;
import org.keycloak.admin.client.resource.UsersResource;
import org.keycloak.representations.idm.CredentialRepresentation;
import org.keycloak.representations.idm.RoleRepresentation;
import org.keycloak.representations.idm.UserRepresentation;
import org.springframework.lang.NonNull;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;

@Service
@RequiredArgsConstructor
@Slf4j
public class AuthServiceImpl implements AuthService {

    private final UserRepository userRepository;
    private final AccountTypeRepository accountTypeRepository;
    private final PasswordEncoder passwordEncoder;
    private final KeycloakClient keycloakClient;

    @Override
    @Transactional
    public UserData register(@NonNull UserData user) {

        String password = user.getPassword();

        if (userRepository.existsByUsernameOrPhone(user.getUsername(), user.getPhone())) {
            throw new UserAlreadyExistsException();
        }

        if(!ValidationUtils.validateUsername(user.getUsername())) throw new UsernameNotValidException();
        if(!ValidationUtils.validatePassword(user.getPassword())) throw new PasswordNotValidException();
        if(!ValidationUtils.validatePhone(user.getPhone())) throw new PhoneNotValidException();
        if(user.getFirstname() != null && !ValidationUtils.validateFirstname(user.getFirstname())) {
            throw new FirstnameNotValidException();
        }
        if(user.getLastname() != null && !ValidationUtils.validateLastname(user.getLastname())) {
            throw new LastnameNotValidException();
        }

        user.setAccountTypeId(accountTypeRepository.findById(2L).orElseThrow(AccountTypeNotFoundException::new));
        user.setPassword(passwordEncoder.encode(password));

        createKeycloakUser(userRepository.save(user), password);

        return user;
    }

    private void createKeycloakUser(UserData user, String password) {
        UsersResource usersResource = keycloakClient.getInstance().realm("bluster_realm").users();

        CredentialRepresentation credentialRepresentation = createPasswordCredentials(password);
        UserRepresentation kcUser = new UserRepresentation();

        kcUser.setUsername(user.getUsername());
        kcUser.singleAttribute("id", user.getId().toString());
        kcUser.setCredentials(Collections.singletonList(credentialRepresentation));
        kcUser.setEnabled(true);

        if (user.getEmail() != null) {
            kcUser.setEmail(user.getEmail());
        }

        usersResource.create(kcUser);

        usersResource = keycloakClient.getInstance().realm("bluster_realm").users();
        kcUser = usersResource.search(user.getUsername()).get(0);
        assignRoleToUser(kcUser, "PRIVATE");
    }

    private void assignRoleToUser(UserRepresentation user, String roleName) {
        RoleResource roleResource = keycloakClient.getInstance().realm("bluster_realm").roles().get(roleName);
        RoleRepresentation role = roleResource.toRepresentation();

        keycloakClient.getInstance().realm("bluster_realm").users().get(user.getId()).roles().realmLevel().add(Collections.singletonList(role));
    }

    private static CredentialRepresentation createPasswordCredentials(String password) {
        CredentialRepresentation passwordCredentials = new CredentialRepresentation();
        passwordCredentials.setTemporary(false);
        passwordCredentials.setType(CredentialRepresentation.PASSWORD);
        passwordCredentials.setValue(password);
        return passwordCredentials;
    }
}
