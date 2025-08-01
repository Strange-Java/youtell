package com.youtellv1;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan("com")
@MapperScan("com.youtellv1.mapper")
public class YoutellV1Application {

    public static void main(String[] args) {
        SpringApplication.run(YoutellV1Application.class, args);
    }

}
