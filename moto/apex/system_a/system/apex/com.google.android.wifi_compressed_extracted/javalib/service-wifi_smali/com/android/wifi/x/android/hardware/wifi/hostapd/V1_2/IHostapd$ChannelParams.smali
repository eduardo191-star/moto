.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public acsChannelFreqRangesMhz:Ljava/util/ArrayList;

.field public bandMask:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 501
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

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

    .line 511
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 514
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    .line 515
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    return v1

    .line 518
    :cond_26
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_31

    return v1

    :cond_31
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 526
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    .line 527
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    .line 528
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 526
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 533
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.bandMask = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 536
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$BandMask;->dumpBitfield(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    const-string v1, ", .acsChannelFreqRangesMhz = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 539
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 540
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 10

    .line 612
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->bandMask:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 614
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x8

    add-long/2addr v1, p2

    const-wide/16 v3, 0x10

    add-long/2addr v3, p2

    .line 615
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x14

    add-long/2addr p2, v3

    const/4 v3, 0x0

    .line 616
    invoke-virtual {p1, p2, p3, v3}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 617
    new-instance p2, Landroid/os/HwBlob;

    mul-int/lit8 p3, v0, 0x8

    invoke-direct {p2, p3}, Landroid/os/HwBlob;-><init>(I)V

    :goto_22
    if-ge v3, v0, :cond_35

    .line 619
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->acsChannelFreqRangesMhz:Ljava/util/ArrayList;

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;

    mul-int/lit8 v4, v3, 0x8

    int-to-long v4, v4

    invoke-virtual {p3, p2, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    .line 621
    :cond_35
    invoke-virtual {p1, v1, v2, p2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    return-void
.end method
