.class public abstract Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;
.super Lcom/android/server/ranging/oob/packets/Configuration$Builder;
.source "Configuration.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 162
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$Builder;-><init>()V

    .line 163
    sget-object v0, Lcom/android/server/ranging/oob/packets/Technology;->WifiPd:Lcom/android/server/ranging/oob/packets/Technology$WifiPd;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/Configuration$Builder;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    return-void
.end method
