.class public final Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;
.super Lcom/android/server/ranging/oob/packets/Configuration$WifiNanRttConfigurationV1Builder;
.source "WifiNanRttConfigurationV1.java"


# instance fields
.field protected deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

.field protected periodic:Z

.field protected serviceName:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 138
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$WifiNanRttConfigurationV1Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 131
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;
    .registers 3

    .line 146
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;-><init>(Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setDeviceRole(Lcom/android/server/ranging/oob/packets/WifiDeviceRole;)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;
    .registers 2

    .line 161
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    .line 162
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;
    .registers 2

    .line 166
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->periodic:Z

    .line 167
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setServiceName([B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;
    .registers 4

    .line 150
    array-length v0, p1

    const/16 v1, 0xff

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_10

    .line 156
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->serviceName:[B

    .line 157
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    move-result-object p0

    return-object p0

    .line 153
    :cond_10
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for its _size_ or _count_ field with width 8"

    const-string v0, "Value "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
