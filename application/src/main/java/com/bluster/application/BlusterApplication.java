package com.bluster.application;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan(basePackages = "com.bluster.discussion")
@EntityScan(basePackages = {"com.bluster.discussion.model"})
@EnableJpaRepositories(basePackages = {"com.bluster.discussion.repository"})
public class BlusterApplication {

    public static void main(String[] args) {
        SpringApplication.run(BlusterApplication.class, args);
    }

}
