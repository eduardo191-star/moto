.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;
.super Ljava/lang/Object;
.source "NanDataPathScheduleUpdateInd.java"


# instance fields
.field public channelInfo:Ljava/util/ArrayList;

.field public ndpInstanceIds:Ljava/util/ArrayList;

.field public peerDiscoveryAddress:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 8
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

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

    .line 26
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;

    if-eq v2, v3, :cond_11

    return v1

    .line 29
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;

    .line 30
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 33
    :cond_1e
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    return v1

    .line 36
    :cond_29
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    return v1

    :cond_34
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 44
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    .line 45
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    .line 46
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    .line 47
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 44
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 94
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    const/4 v1, 0x6

    invoke-virtual {p2, p3, p4, v0, v1}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    const-wide/16 v0, 0x8

    add-long v7, p3, v0

    const-wide/16 v0, 0x10

    add-long/2addr v0, p3

    .line 98
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0xc

    int-to-long v3, v1

    .line 100
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 99
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    move-object v1, v2

    .line 103
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v9, 0x0

    move v2, v9

    :goto_26
    if-ge v2, v0, :cond_3b

    .line 105
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathChannelInfo;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathChannelInfo;-><init>()V

    mul-int/lit8 v4, v2, 0xc

    int-to-long v4, v4

    .line 106
    invoke-virtual {v3, v1, p1, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathChannelInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 107
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_3b
    const-wide/16 v2, 0x18

    add-long v6, p3, v2

    const-wide/16 v2, 0x20

    add-long/2addr p3, v2

    .line 111
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    mul-int/lit8 p3, p1, 0x4

    int-to-long v2, p3

    .line 113
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v4

    const/4 v8, 0x1

    .line 112
    invoke-virtual/range {v1 .. v8}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p2

    .line 116
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    :goto_57
    if-ge v9, p1, :cond_6c

    mul-int/lit8 p3, v9, 0x4

    int-to-long p3, p3

    .line 119
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    .line 120
    iget-object p4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_57

    :cond_6c
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x28

    .line 65
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 66
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.peerDiscoveryAddress = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->peerDiscoveryAddress:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    const-string v1, ", .channelInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 58
    const-string v1, ", .ndpInstanceIds = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;->ndpInstanceIds:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 60
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
