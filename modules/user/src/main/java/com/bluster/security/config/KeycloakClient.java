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

    public Keycloak getInstance() {
        if (keycloak == null) {

            return keycloak = KeycloakBuilder.builder()
                .serverUrl("http://localhost:8080")
                .realm("master")
                .clientId("admin-cli")
                .username("keycloak")
                .password("keycloak")
                .build();
        }
        return keycloak;
    }
}
