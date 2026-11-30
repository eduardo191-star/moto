.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

.field public channelParamsList:Ljava/util/ArrayList;

.field public hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 427
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    .line 431
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    .line 435
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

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

    .line 445
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 448
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;

    .line 449
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 452
    :cond_1e
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    return v1

    .line 455
    :cond_29
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    return v1

    :cond_34
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 463
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    .line 464
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    .line 465
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

    .line 466
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 463
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_2 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 474
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 475
    const-string v1, ", .hwModeParams = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 477
    const-string v1, ", .channelParamsList = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 479
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 10

    .line 553
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 554
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    const-wide/16 v1, 0x50

    add-long/2addr v1, p2

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 556
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x58

    add-long/2addr v1, p2

    const-wide/16 v3, 0x60

    add-long/2addr v3, p2

    .line 557
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x64

    add-long/2addr p2, v3

    const/4 v3, 0x0

    .line 558
    invoke-virtual {p1, p2, p3, v3}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 559
    new-instance p2, Landroid/os/HwBlob;

    mul-int/lit8 p3, v0, 0x28

    invoke-direct {p2, p3}, Landroid/os/HwBlob;-><init>(I)V

    :goto_2a
    if-ge v3, v0, :cond_3d

    .line 561
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->channelParamsList:Ljava/util/ArrayList;

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;

    mul-int/lit8 v4, v3, 0x28

    int-to-long v4, v4

    invoke-virtual {p3, p2, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 563
    :cond_3d
    invoke-virtual {p1, v1, v2, p2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 529
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x68

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 530
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$IfaceParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 531
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
