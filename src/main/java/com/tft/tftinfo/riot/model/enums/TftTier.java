package com.tft.tftinfo.riot.model.enums;

import java.util.Locale;

public enum TftTier {
    CHALLENGER,
    GRANDMASTER,
    MASTER;

    public String path() {
        return name().toLowerCase(Locale.ROOT);
    }
}
