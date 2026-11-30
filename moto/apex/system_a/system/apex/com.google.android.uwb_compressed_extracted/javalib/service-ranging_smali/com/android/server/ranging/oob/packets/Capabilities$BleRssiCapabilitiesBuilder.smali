.class public abstract Lcom/android/server/ranging/oob/packets/Capabilities$BleRssiCapabilitiesBuilder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$Builder;
.source "Capabilities.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 155
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$Builder;-><init>()V

    .line 156
    sget-object v0, Lcom/android/server/ranging/oob/packets/Technology;->BleRssi:Lcom/android/server/ranging/oob/packets/Technology$BleRssi;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/Capabilities$Builder;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    return-void
.end method
