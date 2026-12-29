package com.tft.tftinfo.riot.model.enums;

import java.util.Locale;

public enum TftPlatform {
    KR,
    JP1,
    NA1,
    EUW1;

    public String host() {
        return name().toLowerCase(Locale.ROOT) + ".api.riotgames.com";
    }
}
