.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;
.super Ljava/lang/Object;
.source "StaLinkLayerRadioStats.java"


# instance fields
.field public V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

.field public channelStats:Ljava/util/ArrayList;

.field public onTimeInMsForBgScan:I

.field public onTimeInMsForHs20Scan:I

.field public onTimeInMsForNanScan:I

.field public onTimeInMsForPnoScan:I

.field public onTimeInMsForRoamScan:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    .line 24
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    .line 29
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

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

    .line 43
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;

    if-eq v2, v3, :cond_11

    return v1

    .line 46
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;

    .line 47
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 50
    :cond_1e
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    if-eq v2, v3, :cond_25

    return v1

    .line 53
    :cond_25
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    if-eq v2, v3, :cond_2c

    return v1

    .line 56
    :cond_2c
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    if-eq v2, v3, :cond_33

    return v1

    .line 59
    :cond_33
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    if-eq v2, v3, :cond_3a

    return v1

    .line 62
    :cond_3a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    if-eq v2, v3, :cond_41

    return v1

    .line 65
    :cond_41
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4c

    return v1

    :cond_4c
    return v0
.end method

.method public final hashCode()I
    .registers 9

    .line 73
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    .line 74
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    .line 75
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    .line 76
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    .line 77
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    .line 78
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    .line 79
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    .line 80
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 73
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 133
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x20

    add-long/2addr v0, p3

    .line 134
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    const-wide/16 v0, 0x24

    add-long/2addr v0, p3

    .line 135
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    const-wide/16 v0, 0x28

    add-long/2addr v0, p3

    .line 136
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    const-wide/16 v0, 0x2c

    add-long/2addr v0, p3

    .line 137
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    const-wide/16 v0, 0x30

    add-long/2addr v0, p3

    .line 138
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    const-wide/16 v0, 0x38

    add-long v7, p3, v0

    const-wide/16 v0, 0x40

    add-long/2addr p3, v0

    .line 140
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    mul-int/lit8 p4, p3, 0x18

    int-to-long v3, p4

    .line 142
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 141
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 145
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_50
    if-ge p2, p3, :cond_65

    .line 147
    new-instance p4, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;

    invoke-direct {p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;-><init>()V

    mul-int/lit8 v0, p2, 0x18

    int-to-long v0, v0

    .line 148
    invoke-virtual {p4, v2, p1, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 149
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_50

    :cond_65
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_0 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 89
    const-string v1, ", .onTimeInMsForNanScan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 91
    const-string v1, ", .onTimeInMsForBgScan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 93
    const-string v1, ", .onTimeInMsForRoamScan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 95
    const-string v1, ", .onTimeInMsForPnoScan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    const-string v1, ", .onTimeInMsForHs20Scan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 99
    const-string v1, ", .channelStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 101
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
