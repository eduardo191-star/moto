.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

.field public bandMask:I

.field public channel:I

.field public enableAcs:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 274
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    const/4 v0, 0x0

    .line 283
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    .line 294
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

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

    .line 310
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 313
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;

    .line 314
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 317
    :cond_1e
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    if-eq v2, v3, :cond_25

    return v1

    .line 320
    :cond_25
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

    if-eq v2, v3, :cond_2c

    return v1

    .line 323
    :cond_2c
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->bandMask:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->bandMask:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3f

    return v1

    :cond_3f
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 331
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    .line 332
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    .line 333
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

    .line 334
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->bandMask:I

    .line 335
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 331
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_2 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 343
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 344
    const-string v1, ", .enableAcs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 346
    const-string v1, ", .channel = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 348
    const-string v1, ", .bandMask = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->bandMask:I

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$BandMask;->dumpBitfield(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 413
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$ChannelParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x18

    add-long/2addr v0, p2

    .line 414
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->enableAcs:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x1c

    add-long/2addr v0, p2

    .line 415
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->channel:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x20

    add-long/2addr p2, v0

    .line 416
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$ChannelParams;->bandMask:I

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt32(JI)V

    return-void
.end method
