.class public final Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$WifiNanRttCapabilitiesV3Builder;
.source "WifiNanRttCapabilitiesV3.java"


# instance fields
.field protected bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

.field protected features:B

.field protected periodic:Z

.field protected securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 153
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$WifiNanRttCapabilitiesV3Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 145
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;
    .registers 3

    .line 161
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;-><init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setBandInfo([Lcom/android/server/ranging/oob/packets/WifiBandInfo;)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;
    .registers 4

    .line 189
    array-length v0, p1

    const/16 v1, 0xff

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_10

    .line 195
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    .line 196
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    move-result-object p0

    return-object p0

    .line 192
    :cond_10
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for its _size_ or _count_ field with width 8"

    const-string v0, "Value "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setFeatures(B)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;
    .registers 4

    .line 166
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 165
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 174
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->features:B

    .line 175
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    move-result-object p0

    return-object p0

    .line 171
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'features\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;
    .registers 2

    .line 179
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->periodic:Z

    .line 180
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setSecurityMethod(Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;
    .registers 2

    .line 184
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    .line 185
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    move-result-object p0

    return-object p0
.end method
