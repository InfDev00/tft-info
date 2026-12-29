package com.tft.tftinfo.riot.model.dto;

public record LeagueItemDto(
        String puuid,
        int leaguePoints,
        int wins,
        int losses
) {
}
