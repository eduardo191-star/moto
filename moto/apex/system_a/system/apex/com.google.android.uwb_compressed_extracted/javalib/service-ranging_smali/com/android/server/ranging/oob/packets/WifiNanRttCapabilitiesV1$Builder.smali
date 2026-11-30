.class public final Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$WifiNanRttCapabilitiesV1Builder;
.source "WifiNanRttCapabilitiesV1.java"


# instance fields
.field protected bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected features:B

.field protected numRxChains:B

.field protected periodic:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 141
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$WifiNanRttCapabilitiesV1Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 133
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;
    .registers 3

    .line 149
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;-><init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setBandwidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;
    .registers 2

    .line 172
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 173
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setFeatures(B)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;
    .registers 4

    .line 154
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 153
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 162
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->features:B

    .line 163
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    move-result-object p0

    return-object p0

    .line 159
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

.method public setNumRxChains(B)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;
    .registers 4

    .line 178
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 177
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 186
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->numRxChains:B

    .line 187
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    move-result-object p0

    return-object p0

    .line 183
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'numRxChains\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;
    .registers 2

    .line 167
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->periodic:Z

    .line 168
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    move-result-object p0

    return-object p0
.end method
