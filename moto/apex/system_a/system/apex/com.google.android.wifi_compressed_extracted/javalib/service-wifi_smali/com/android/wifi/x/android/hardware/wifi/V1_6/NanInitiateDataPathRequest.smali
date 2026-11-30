.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;
.super Ljava/lang/Object;
.source "NanInitiateDataPathRequest.java"


# instance fields
.field public appInfo:Ljava/util/ArrayList;

.field public channel:I

.field public channelRequestType:I

.field public ifaceName:Ljava/lang/String;

.field public peerDiscMacAddr:[B

.field public peerId:I

.field public securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

.field public serviceNameOutOfBand:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerId:I

    const/4 v1, 0x6

    .line 14
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    .line 18
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channelRequestType:I

    .line 23
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channel:I

    .line 28
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    .line 32
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 58
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;

    if-eq v2, v3, :cond_11

    return v1

    .line 61
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;

    .line 62
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerId:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 65
    :cond_1a
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    return v1

    .line 68
    :cond_25
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channelRequestType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channelRequestType:I

    if-eq v2, v3, :cond_2c

    return v1

    .line 71
    :cond_2c
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channel:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channel:I

    if-eq v2, v3, :cond_33

    return v1

    .line 74
    :cond_33
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3e

    return v1

    .line 77
    :cond_3e
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49

    return v1

    .line 80
    :cond_49
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_54

    return v1

    .line 83
    :cond_54
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5f

    return v1

    :cond_5f
    return v0
.end method

.method public final hashCode()I
    .registers 10

    .line 91
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerId:I

    .line 92
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    .line 93
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channelRequestType:I

    .line 94
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channel:I

    .line 95
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    .line 96
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    .line 97
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    .line 98
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    .line 99
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 91
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.peerId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 108
    const-string v1, ", .peerDiscMacAddr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    const-string v1, ", .channelRequestType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channelRequestType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathChannelCfg;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const-string v1, ", .channel = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 114
    const-string v1, ", .ifaceName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    const-string v1, ", .securityConfig = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 118
    const-string v1, ", .appInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 120
    const-string v1, ", .serviceNameOutOfBand = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 122
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 13

    .line 223
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerId:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 226
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->peerDiscMacAddr:[B

    if-eqz v2, :cond_9a

    .line 228
    array-length v3, v2

    const/4 v4, 0x6

    if-ne v3, v4, :cond_9a

    .line 232
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    const-wide/16 v0, 0xc

    add-long/2addr v0, p2

    .line 235
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channelRequestType:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x10

    add-long/2addr v0, p2

    .line 236
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->channel:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x18

    add-long/2addr v0, p2

    .line 237
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->ifaceName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putString(JLjava/lang/String;)V

    .line 238
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    const-wide/16 v1, 0x28

    add-long/2addr v1, p2

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 240
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x70

    add-long/2addr v1, p2

    const-wide/16 v3, 0x78

    add-long/2addr v3, p2

    .line 241
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x7c

    add-long/2addr v3, p2

    const/4 v5, 0x0

    .line 242
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 243
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    move v4, v5

    :goto_4f
    if-ge v4, v0, :cond_64

    int-to-long v6, v4

    .line 245
    iget-object v8, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->appInfo:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Byte;

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_4f

    .line 247
    :cond_64
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 250
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x80

    add-long/2addr v1, p2

    const-wide/16 v3, 0x88

    add-long/2addr v3, p2

    .line 251
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x8c

    add-long/2addr p2, v3

    .line 252
    invoke-virtual {p1, p2, p3, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 253
    new-instance p2, Landroid/os/HwBlob;

    invoke-direct {p2, v0}, Landroid/os/HwBlob;-><init>(I)V

    :goto_81
    if-ge v5, v0, :cond_96

    int-to-long v3, v5

    .line 255
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->serviceNameOutOfBand:Ljava/util/ArrayList;

    invoke-virtual {p3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Byte;

    invoke-virtual {p3}, Ljava/lang/Byte;->byteValue()B

    move-result p3

    invoke-virtual {p2, v3, v4, p3}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_81

    .line 257
    :cond_96
    invoke-virtual {p1, v1, v2, p2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    return-void

    .line 229
    :cond_9a
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 199
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x90

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 200
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanInitiateDataPathRequest;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 201
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
