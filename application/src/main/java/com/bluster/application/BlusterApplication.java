package com.bluster.application;

import com.bluster.discussion.config.OpenApiConfig;
import com.bluster.discussion.config.WebMvcConfig;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Import;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.context.annotation.Import;

@SpringBootApplication
@ComponentScan(basePackages = "com.bluster.discussion")
@EntityScan(basePackages = {"com.bluster.discussion.model"})
@EnableJpaRepositories(basePackages = {"com.bluster.discussion.repository"})
@Import({OpenApiConfig.class, WebMvcConfig.class})
public class BlusterApplication {

    public static void main(String[] args) {
        SpringApplication.run(BlusterApplication.class, args);
    }

}
