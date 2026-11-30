.class public final Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;
.super Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;
.source "WifiPdAuthenticatedConfiguration.java"


# instance fields
.field protected deviceIk:[B

.field protected password:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 120
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;
    .registers 3

    .line 134
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration-IA;)V

    return-object v0
.end method

.method protected bridge synthetic self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;
    .registers 1

    .line 120
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public bridge synthetic setChannel(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 120
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;->setChannel(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 120
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;->setChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setDeviceIk([B)Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;
    .registers 4

    .line 138
    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_c

    .line 144
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->deviceIk:[B

    .line 145
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 141
    :cond_c
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'deviceIk\' with length 16"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic setFeature(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 120
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;->setFeature(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setPassword([B)Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;
    .registers 4

    .line 149
    array-length v0, p1

    const/16 v1, 0xff

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_10

    .line 155
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->password:[B

    .line 156
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 152
    :cond_10
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for its _size_ or _count_ field with width 8"

    const-string v0, "Value "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic setPeerAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 120
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;->setPeerAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 120
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;->setPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setRangingInterval(S)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 120
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;->setRangingInterval(S)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method
