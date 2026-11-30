.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

.field public channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 340
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    .line 344
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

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

    .line 354
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 357
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;

    .line 358
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 361
    :cond_1e
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    return v1

    :cond_29
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 369
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    .line 370
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    .line 371
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 369
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_0 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 379
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 380
    const-string v1, ", .channelParams = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 382
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 6

    .line 443
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 444
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->channelParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    const-wide/16 v0, 0x20

    add-long/2addr p2, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 419
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x30

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 420
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$IfaceParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 421
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
