package com.bluster.application;

import com.bluster.discussion.config.OpenApiConfig;
import com.bluster.discussion.config.WebMvcConfig;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Import;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.data.mongodb.repository.config.EnableMongoRepositories;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@ComponentScan(basePackages = {"com.bluster"})
@EntityScan(basePackages = {"com.bluster"})
@EnableJpaRepositories(basePackages = {"com.bluster"})
@EnableMongoRepositories("com.bluster")
@Import({OpenApiConfig.class, WebMvcConfig.class})
@EnableScheduling
public class BlusterApplication {

    public static void main(String[] args) {
        SpringApplication.run(BlusterApplication.class, args);
    }

}
