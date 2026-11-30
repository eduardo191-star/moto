.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

.field public channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

.field public hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 629
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 633
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    .line 637
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    .line 641
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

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

    .line 651
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 654
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;

    .line 655
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 658
    :cond_1e
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    return v1

    .line 661
    :cond_29
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_34

    return v1

    :cond_34
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 669
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    .line 670
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    .line 671
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    .line 672
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 669
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 677
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_1 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 680
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 681
    const-string v1, ", .hwModeParams = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 682
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 683
    const-string v1, ", .channelParams = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 684
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 685
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 686
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 747
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->V1_1:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 748
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    const-wide/16 v1, 0x30

    add-long/2addr v1, p2

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 749
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    const-wide/16 v0, 0x38

    add-long/2addr p2, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 723
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 724
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$IfaceParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 725
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
