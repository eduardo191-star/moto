.class public abstract Lcom/android/server/ranging/oob/packets/Configuration$WifiNanRttConfigurationV3Builder;
.super Lcom/android/server/ranging/oob/packets/Configuration$Builder;
.source "Configuration.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 148
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$Builder;-><init>()V

    .line 149
    sget-object v0, Lcom/android/server/ranging/oob/packets/Technology;->WifiNanRtt:Lcom/android/server/ranging/oob/packets/Technology$WifiNanRtt;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/Configuration$Builder;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    return-void
.end method
