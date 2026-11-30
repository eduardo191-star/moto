.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;
.super Ljava/lang/Object;
.source "NanTransmitFollowupRequest.java"


# instance fields
.field public addr:[B

.field public disableFollowupResultIndication:Z

.field public discoverySessionId:B

.field public extendedServiceSpecificInfo:Ljava/util/ArrayList;

.field public isHighPriority:Z

.field public peerId:I

.field public serviceSpecificInfo:Ljava/util/ArrayList;

.field public shouldUseDiscoveryWindow:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->discoverySessionId:B

    .line 15
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->peerId:I

    const/4 v1, 0x6

    .line 20
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->addr:[B

    .line 24
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->isHighPriority:Z

    .line 29
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    .line 36
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    .line 48
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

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

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;

    if-eq v2, v3, :cond_11

    return v1

    .line 61
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;

    .line 62
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->discoverySessionId:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->discoverySessionId:B

    if-eq v2, v3, :cond_1a

    return v1

    .line 65
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->peerId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->peerId:I

    if-eq v2, v3, :cond_21

    return v1

    .line 68
    :cond_21
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->addr:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->addr:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 71
    :cond_2c
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->isHighPriority:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->isHighPriority:Z

    if-eq v2, v3, :cond_33

    return v1

    .line 74
    :cond_33
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    if-eq v2, v3, :cond_3a

    return v1

    .line 77
    :cond_3a
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_45

    return v1

    .line 80
    :cond_45
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_50

    return v1

    .line 83
    :cond_50
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

    if-eq p0, p1, :cond_57

    return v1

    :cond_57
    return v0
.end method

.method public final hashCode()I
    .registers 10

    .line 91
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->discoverySessionId:B

    .line 92
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->peerId:I

    .line 93
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->addr:[B

    .line 94
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->isHighPriority:Z

    .line 95
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    .line 96
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 97
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    .line 98
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

    .line 99
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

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

    const-string v1, "{.discoverySessionId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->discoverySessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 108
    const-string v1, ", .peerId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 110
    const-string v1, ", .addr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->addr:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const-string v1, ", .isHighPriority = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->isHighPriority:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 114
    const-string v1, ", .shouldUseDiscoveryWindow = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 116
    const-string v1, ", .serviceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 118
    const-string v1, ", .extendedServiceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 120
    const-string v1, ", .disableFollowupResultIndication = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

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

    .line 217
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->discoverySessionId:B

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 218
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->peerId:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    .line 221
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->addr:[B

    if-eqz v2, :cond_9a

    .line 223
    array-length v3, v2

    const/4 v4, 0x6

    if-ne v3, v4, :cond_9a

    .line 227
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    const-wide/16 v0, 0xe

    add-long/2addr v0, p2

    .line 230
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->isHighPriority:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0xf

    add-long/2addr v0, p2

    .line 231
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->shouldUseDiscoveryWindow:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 233
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x10

    add-long/2addr v1, p2

    const-wide/16 v3, 0x18

    add-long/2addr v3, p2

    .line 234
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x1c

    add-long/2addr v3, p2

    const/4 v5, 0x0

    .line 235
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 236
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    move v4, v5

    :goto_47
    if-ge v4, v0, :cond_5c

    int-to-long v6, v4

    .line 238
    iget-object v8, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Byte;

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_47

    .line 240
    :cond_5c
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 243
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x20

    add-long/2addr v1, p2

    const-wide/16 v3, 0x28

    add-long/2addr v3, p2

    .line 244
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x2c

    add-long/2addr v3, p2

    .line 245
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 246
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    :goto_79
    if-ge v5, v0, :cond_8e

    int-to-long v6, v5

    .line 248
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Byte;

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    invoke-virtual {v3, v6, v7, v4}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_79

    .line 250
    :cond_8e
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    const-wide/16 v0, 0x30

    add-long/2addr p2, v0

    .line 252
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->disableFollowupResultIndication:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBool(JZ)V

    return-void

    .line 224
    :cond_9a
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 193
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x38

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 194
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 195
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
