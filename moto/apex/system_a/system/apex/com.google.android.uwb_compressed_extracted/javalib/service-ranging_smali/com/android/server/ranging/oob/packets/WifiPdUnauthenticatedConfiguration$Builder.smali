.class public final Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;
.super Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;
.source "WifiPdUnauthenticatedConfiguration.java"


# instance fields
.field protected empty:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 91
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 86
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;
    .registers 3

    .line 99
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration-IA;)V

    return-object v0
.end method

.method protected bridge synthetic self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;
    .registers 1

    .line 86
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public bridge synthetic setChannel(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 86
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;->setChannel(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 86
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;->setChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setEmpty([B)Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->empty:[B

    .line 104
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setFeature(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 86
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;->setFeature(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setPeerAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 86
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;->setPeerAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 86
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;->setPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setRangingInterval(S)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 86
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdUnauthenticatedConfigurationBuilder;->setRangingInterval(S)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method
