package com.bluster.security.config;

import lombok.RequiredArgsConstructor;
import org.keycloak.admin.client.Keycloak;
import org.keycloak.admin.client.KeycloakBuilder;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class KeycloakClient {

    private static Keycloak keycloak;

    @Value("${BL_APP_OAUTH_KEYCLOAK_URI:http://localhost:8080}")
    private String keycloakUrl;

    @Value("${BL_APP_OAUTH_KEYCLOAK_ADMIN_PASSWORD:keycloak}")
    private String keycloakPassword;

    public Keycloak getInstance() {
        if (keycloak == null) {

            return keycloak = KeycloakBuilder.builder()
                .serverUrl(keycloakUrl)
                .realm("master")
                .clientId("admin-cli")
                .username("keycloak")
                .password(keycloakPassword)
                .build();
        }
        return keycloak;
    }
}
