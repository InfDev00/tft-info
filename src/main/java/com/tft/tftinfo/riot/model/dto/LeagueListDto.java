package com.tft.tftinfo.riot.model.dto;

import com.tft.tftinfo.riot.model.enums.TftTier;

import java.util.List;

public record LeagueListDto(TftTier tier,
                            List<LeagueItemDto> entries) {
}
