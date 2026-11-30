.class public final Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;
.super Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesRequestBuilder;
.source "CapabilitiesRequest.java"


# instance fields
.field protected requestedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesRequestBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;
    .registers 3

    .line 94
    new-instance v0, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;-><init>(Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;Lcom/android/server/ranging/oob/packets/CapabilitiesRequest-IA;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 1

    .line 82
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;->build()Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method protected bridge synthetic self()Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 1

    .line 82
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setRequestedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;
    .registers 2

    .line 98
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;->requestedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 99
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;->self()Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 2

    .line 82
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage$CapabilitiesRequestBuilder;->setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    return-object p0
.end method
