.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;
.super Ljava/lang/Object;
.source "StaLinkLayerIfaceStats.java"


# instance fields
.field public V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

.field public peers:Ljava/util/ArrayList;

.field public timeSliceDutyCycleInPercent:B

.field public wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

.field public wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

.field public wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

.field public wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    const/4 v0, 0x0

    .line 15
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    .line 19
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 23
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 27
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 31
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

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

    .line 45
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;

    if-eq v2, v3, :cond_11

    return v1

    .line 48
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;

    .line 49
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 52
    :cond_1e
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    if-eq v2, v3, :cond_25

    return v1

    .line 55
    :cond_25
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    return v1

    .line 58
    :cond_30
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3b

    return v1

    .line 61
    :cond_3b
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    return v1

    .line 64
    :cond_46
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_51

    return v1

    .line 67
    :cond_51
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5c

    return v1

    :cond_5c
    return v0
.end method

.method public final hashCode()I
    .registers 9

    .line 75
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    .line 76
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    .line 77
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 78
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 79
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 80
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 81
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    .line 82
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 75
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 135
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x88

    add-long/2addr v0, p3

    .line 136
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v0

    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    .line 137
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    const-wide/16 v1, 0x8c

    add-long/2addr v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 138
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    const-wide/16 v1, 0x9c

    add-long/2addr v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 139
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    const-wide/16 v1, 0xac

    add-long/2addr v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 140
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    const-wide/16 v1, 0xbc

    add-long/2addr v1, p3

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0xd0

    add-long v7, p3, v0

    const-wide/16 v0, 0xd8

    add-long/2addr p3, v0

    .line 142
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    mul-int/lit8 p4, p3, 0x18

    int-to-long v3, p4

    .line 144
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 143
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 147
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_4c
    if-ge p2, p3, :cond_61

    .line 149
    new-instance p4, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;

    invoke-direct {p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;-><init>()V

    mul-int/lit8 v0, p2, 0x18

    int-to-long v0, v0

    .line 150
    invoke-virtual {p4, v2, p1, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 151
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_4c

    :cond_61
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_0 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 91
    const-string v1, ", .timeSliceDutyCycleInPercent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 93
    const-string v1, ", .wmeBeContentionTimeStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 95
    const-string v1, ", .wmeBkContentionTimeStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 97
    const-string v1, ", .wmeViContentionTimeStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 99
    const-string v1, ", .wmeVoContentionTimeStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 101
    const-string v1, ", .peers = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 103
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
