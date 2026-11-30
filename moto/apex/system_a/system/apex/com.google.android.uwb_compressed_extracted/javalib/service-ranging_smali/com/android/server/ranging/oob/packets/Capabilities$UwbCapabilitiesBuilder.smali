.class public abstract Lcom/android/server/ranging/oob/packets/Capabilities$UwbCapabilitiesBuilder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$Builder;
.source "Capabilities.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 127
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$Builder;-><init>()V

    .line 128
    sget-object v0, Lcom/android/server/ranging/oob/packets/Technology;->Uwb:Lcom/android/server/ranging/oob/packets/Technology$Uwb;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/Capabilities$Builder;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    return-void
.end method
