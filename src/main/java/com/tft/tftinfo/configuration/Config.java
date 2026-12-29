package com.tft.tftinfo.configuration;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.client.RestClient;

@Configuration
public class Config {

    @Bean
    RestClient riotRestClient(@Value("${riot.api-key}") String apikey) {
        return RestClient.builder()
                .defaultHeader("X-Riot-Token", apikey)
                .build();
    }
}
