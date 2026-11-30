.class public final Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
.super Lcom/android/server/ranging/oob/packets/Configuration$WifiNanRttConfigurationV3Builder;
.source "WifiNanRttConfigurationV3.java"


# instance fields
.field protected cfreq0:B

.field protected cfreq1:B

.field protected deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

.field protected formatAndBandwidth:B

.field protected periodic:Z

.field protected serviceName:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 186
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$WifiNanRttConfigurationV3Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 176
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;
    .registers 3

    .line 194
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;-><init>(Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setCfreq0(B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
    .registers 4

    .line 233
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 241
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->cfreq0:B

    .line 242
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p0

    return-object p0

    .line 238
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'cfreq0\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setCfreq1(B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
    .registers 4

    .line 246
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 254
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->cfreq1:B

    .line 255
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p0

    return-object p0

    .line 251
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'cfreq1\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setDeviceRole(Lcom/android/server/ranging/oob/packets/WifiDeviceRole;)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
    .registers 2

    .line 209
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    .line 210
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setFormatAndBandwidth(B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
    .registers 4

    .line 220
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 219
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 228
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->formatAndBandwidth:B

    .line 229
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p0

    return-object p0

    .line 225
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'formatAndBandwidth\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
    .registers 2

    .line 214
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->periodic:Z

    .line 215
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setServiceName([B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;
    .registers 4

    .line 198
    array-length v0, p1

    const/16 v1, 0xff

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_10

    .line 204
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->serviceName:[B

    .line 205
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p0

    return-object p0

    .line 201
    :cond_10
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for its _size_ or _count_ field with width 8"

    const-string v0, "Value "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
