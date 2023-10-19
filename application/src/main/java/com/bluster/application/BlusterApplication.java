package com.bluster.application;

import com.bluster.discussion.config.OpenApiConfig;
import com.bluster.discussion.config.WebMvcConfig;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Import;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan(basePackages = {"com.bluster.discussion", "com.bluster.security", "com.bluster.user", "com.bluster.controllers", "com.bluster.services"})
@EntityScan(basePackages = {"com.bluster.discussion.model", "com.bluster.security", "com.bluster.user", "com.bluster.controllers"})
@EnableJpaRepositories(basePackages = {"com.bluster.discussion.repository", "com.bluster.security", "com.bluster.user", "com.bluster.controllers"})
@Import({OpenApiConfig.class, WebMvcConfig.class})
public class BlusterApplication {

    public static void main(String[] args) {
        SpringApplication.run(BlusterApplication.class, args);
    }

}
