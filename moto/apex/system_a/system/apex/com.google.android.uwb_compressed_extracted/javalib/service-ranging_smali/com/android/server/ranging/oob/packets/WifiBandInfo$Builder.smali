.class public final Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;
.super Ljava/lang/Object;
.source "WifiBandInfo.java"


# instance fields
.field protected band:Lcom/android/server/ranging/oob/packets/WifiBand;

.field protected bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected numRxChains:B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/ranging/oob/packets/WifiBandInfo;
    .registers 3

    .line 110
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandInfo;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;Lcom/android/server/ranging/oob/packets/WifiBandInfo-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setBand(Lcom/android/server/ranging/oob/packets/WifiBand;)Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    .line 115
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setBandwidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;
    .registers 2

    .line 119
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 120
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setNumRxChains(B)Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;
    .registers 4

    .line 125
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 124
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 133
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->numRxChains:B

    .line 134
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;

    move-result-object p0

    return-object p0

    .line 130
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
