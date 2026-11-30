.class public final Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
.super Ljava/lang/Object;
.source "DiscoveryChannels.java"


# instance fields
.field protected channel1:Z

.field protected channel11:Z

.field protected channel153:Z

.field protected channel157:Z

.field protected channel161:Z

.field protected channel165:Z

.field protected channel36:Z

.field protected channel40:Z

.field protected channel44:Z

.field protected channel48:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/DiscoveryChannels;
    .registers 3

    .line 210
    new-instance v0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;-><init>(Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;Lcom/android/server/ranging/oob/packets/DiscoveryChannels-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setChannel1(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 214
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel1:Z

    .line 215
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel11(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 219
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel11:Z

    .line 220
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel153(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 244
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel153:Z

    .line 245
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel157(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 249
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel157:Z

    .line 250
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel161(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 254
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel161:Z

    .line 255
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel165(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 259
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel165:Z

    .line 260
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel36(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 224
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel36:Z

    .line 225
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel40(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 229
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel40:Z

    .line 230
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel44(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 234
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel44:Z

    .line 235
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannel48(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;
    .registers 2

    .line 239
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel48:Z

    .line 240
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->self()Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p0

    return-object p0
.end method
