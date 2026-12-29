package com.tft.tftinfo.riot.client;

import com.tft.tftinfo.riot.model.dto.LeagueListDto;
import com.tft.tftinfo.riot.model.enums.TftPlatform;
import com.tft.tftinfo.riot.model.enums.TftQueue;
import com.tft.tftinfo.riot.model.enums.TftTier;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

import java.util.List;

@Component
public class RiotApiClient {
    private final RestClient restClient;

    @Autowired
    public RiotApiClient(RestClient restClient) {
        this.restClient = restClient;
    }

    public LeagueListDto getLeague(TftPlatform platform, TftTier tier, TftQueue queue) {
        return restClient.get()
                .uri("https://{host}/tft/league/v1/{tier}?queue={queue}",
                        platform.host(), tier.path(), queue)
                .retrieve()
                .body(LeagueListDto.class);
    }
}
