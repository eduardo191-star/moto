.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public acsShouldExcludeDfs:Z

.field public band:I

.field public channel:I

.field public enableAcs:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 347
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 353
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    .line 358
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->acsShouldExcludeDfs:Z

    .line 363
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->channel:I

    .line 367
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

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

    .line 377
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 380
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;

    .line 381
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    if-eq v2, v3, :cond_1a

    return v1

    .line 384
    :cond_1a
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->acsShouldExcludeDfs:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->acsShouldExcludeDfs:Z

    if-eq v2, v3, :cond_21

    return v1

    .line 387
    :cond_21
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->channel:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->channel:I

    if-eq v2, v3, :cond_28

    return v1

    .line 390
    :cond_28
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

    if-eq p0, p1, :cond_2f

    return v1

    :cond_2f
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 398
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    .line 399
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->acsShouldExcludeDfs:Z

    .line 400
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->channel:I

    .line 401
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

    .line 402
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 398
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.enableAcs = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 410
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 411
    const-string v1, ", .acsShouldExcludeDfs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->acsShouldExcludeDfs:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 413
    const-string v1, ", .channel = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->channel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 415
    const-string v1, ", .band = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$Band;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 480
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->enableAcs:Z

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x1

    add-long/2addr v0, p2

    .line 481
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->acsShouldExcludeDfs:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 482
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->channel:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr p2, v0

    .line 483
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$ChannelParams;->band:I

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt32(JI)V

    return-void
.end method
