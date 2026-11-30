.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;
.super Ljava/lang/Object;
.source "WifiDebugPacketFateFrameInfo.java"


# instance fields
.field public driverTimestampUsec:J

.field public firmwareTimestampUsec:J

.field public frameContent:Ljava/util/ArrayList;

.field public frameLen:J

.field public frameType:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    const-wide/16 v0, 0x0

    .line 17
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameLen:J

    .line 26
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    .line 37
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->firmwareTimestampUsec:J

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 8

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

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 61
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    .line 62
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 65
    :cond_1a
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameLen:J

    iget-wide v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameLen:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    return v1

    .line 68
    :cond_23
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    iget-wide v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2c

    return v1

    .line 71
    :cond_2c
    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->firmwareTimestampUsec:J

    iget-wide v4, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->firmwareTimestampUsec:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_35

    return v1

    .line 74
    :cond_35
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_40

    return v1

    :cond_40
    return v0
.end method

.method public final hashCode()I
    .registers 6

    .line 82
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    .line 83
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameLen:J

    .line 84
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    .line 85
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-wide v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->firmwareTimestampUsec:J

    .line 86
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    .line 87
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 82
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 136
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 137
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameLen:J

    const-wide/16 v0, 0x10

    add-long/2addr v0, p3

    .line 138
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    const-wide/16 v0, 0x18

    add-long/2addr v0, p3

    .line 139
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt64(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->firmwareTimestampUsec:J

    const-wide/16 v0, 0x20

    add-long v7, p3, v0

    const-wide/16 v0, 0x28

    add-long/2addr p3, v0

    .line 141
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    int-to-long v3, p3

    .line 143
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 142
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 146
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_3d
    if-ge p2, p3, :cond_50

    int-to-long v0, p2

    .line 149
    invoke-virtual {p1, v0, v1}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p4

    .line 150
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    invoke-static {p4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p4

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_3d

    :cond_50
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.frameType = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    const-string v1, ", .frameLen = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameLen:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 98
    const-string v1, ", .driverTimestampUsec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 100
    const-string v1, ", .firmwareTimestampUsec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->firmwareTimestampUsec:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 102
    const-string v1, ", .frameContent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 104
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
