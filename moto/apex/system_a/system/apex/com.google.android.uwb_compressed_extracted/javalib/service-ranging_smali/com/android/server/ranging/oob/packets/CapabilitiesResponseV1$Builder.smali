.class public final Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesResponseV1Builder;
.source "CapabilitiesResponseV1.java"


# instance fields
.field protected capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

.field protected supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 117
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesResponseV1Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;
    .registers 3

    .line 125
    new-instance v0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;-><init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 1

    .line 112
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->build()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setCapabilities([Lcom/android/server/ranging/oob/packets/Capabilities;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;
    .registers 2

    .line 134
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 135
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setSupportedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;
    .registers 2

    .line 129
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 130
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    move-result-object p0

    return-object p0
.end method
