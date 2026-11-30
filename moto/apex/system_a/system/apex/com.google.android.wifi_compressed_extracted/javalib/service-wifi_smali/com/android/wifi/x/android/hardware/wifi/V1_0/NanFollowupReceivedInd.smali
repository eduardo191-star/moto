.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;
.super Ljava/lang/Object;
.source "NanFollowupReceivedInd.java"


# instance fields
.field public addr:[B

.field public discoverySessionId:B

.field public extendedServiceSpecificInfo:Ljava/util/ArrayList;

.field public peerId:I

.field public receivedInFaw:Z

.field public serviceSpecificInfo:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    .line 15
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    const/4 v1, 0x6

    .line 19
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    .line 24
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->receivedInFaw:Z

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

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

    .line 48
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;

    if-eq v2, v3, :cond_11

    return v1

    .line 51
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;

    .line 52
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    if-eq v2, v3, :cond_1a

    return v1

    .line 55
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    if-eq v2, v3, :cond_21

    return v1

    .line 58
    :cond_21
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 61
    :cond_2c
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->receivedInFaw:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->receivedInFaw:Z

    if-eq v2, v3, :cond_33

    return v1

    .line 64
    :cond_33
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3e

    return v1

    .line 67
    :cond_3e
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_49

    return v1

    :cond_49
    return v0
.end method

.method public final hashCode()I
    .registers 8

    .line 75
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    .line 76
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    .line 77
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    .line 78
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->receivedInFaw:Z

    .line 79
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 80
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    .line 81
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 75
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 132
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v0

    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 133
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 136
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    const/4 v3, 0x6

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    const-wide/16 v0, 0xe

    add-long/2addr v0, p3

    .line 139
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->receivedInFaw:Z

    const-wide/16 v0, 0x10

    add-long v7, p3, v0

    const-wide/16 v0, 0x18

    add-long/2addr v0, p3

    .line 141
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    int-to-long v3, v0

    .line 143
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 142
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    move-object v1, v2

    .line 146
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v9, 0x0

    move v2, v9

    :goto_3f
    if-ge v2, v0, :cond_52

    int-to-long v3, v2

    .line 149
    invoke-virtual {p1, v3, v4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v3

    .line 150
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    :cond_52
    const-wide/16 v2, 0x20

    add-long v6, p3, v2

    const-wide/16 v2, 0x28

    add-long/2addr p3, v2

    .line 154
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    int-to-long v2, p1

    .line 156
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v4

    const/4 v8, 0x1

    .line 155
    invoke-virtual/range {v1 .. v8}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p2

    .line 159
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    :goto_6c
    if-ge v9, p1, :cond_7f

    int-to-long p3, v9

    .line 162
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p3

    .line 163
    iget-object p4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {p3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_6c

    :cond_7f
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x30

    .line 105
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 106
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.discoverySessionId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->discoverySessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 90
    const-string v1, ", .peerId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 92
    const-string v1, ", .addr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->addr:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    const-string v1, ", .receivedInFaw = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->receivedInFaw:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 96
    const-string v1, ", .serviceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 98
    const-string v1, ", .extendedServiceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 100
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
