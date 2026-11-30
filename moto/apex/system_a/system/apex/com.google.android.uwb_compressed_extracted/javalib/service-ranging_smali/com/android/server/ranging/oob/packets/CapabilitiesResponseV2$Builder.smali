.class public final Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesResponseV2Builder;
.source "CapabilitiesResponseV2.java"


# instance fields
.field protected capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

.field protected deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

.field protected supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

.field protected supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 147
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesResponseV2Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;
    .registers 3

    .line 155
    new-instance v0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;-><init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 1

    .line 140
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->build()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method protected bridge synthetic self()Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 1

    .line 140
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setCapabilities([Lcom/android/server/ranging/oob/packets/Capabilities;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;
    .registers 2

    .line 164
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 165
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setDeviceType(Lcom/android/server/ranging/oob/packets/DeviceType;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;
    .registers 2

    .line 174
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    .line 175
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setSupportedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;
    .registers 2

    .line 159
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 160
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setSupportedTransitioning(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;
    .registers 2

    .line 169
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    .line 170
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 2

    .line 140
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesResponseV2Builder;->setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    return-object p0
.end method
