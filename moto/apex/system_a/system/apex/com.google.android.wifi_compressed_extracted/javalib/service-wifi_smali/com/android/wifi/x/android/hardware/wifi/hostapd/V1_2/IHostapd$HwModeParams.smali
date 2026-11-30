.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public enable6GhzBand:Z

.field public enable80211AX:Z

.field public enableHeMultiUserBeamformer:Z

.field public enableHeSingleUserBeamformee:Z

.field public enableHeSingleUserBeamformer:Z

.field public enableHeTargetWakeTime:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 209
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    .line 215
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable6GhzBand:Z

    .line 220
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformer:Z

    .line 225
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformee:Z

    .line 230
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeMultiUserBeamformer:Z

    .line 235
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeTargetWakeTime:Z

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

    .line 245
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 248
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    .line 249
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    if-eq v2, v3, :cond_1a

    return v1

    .line 252
    :cond_1a
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable6GhzBand:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable6GhzBand:Z

    if-eq v2, v3, :cond_21

    return v1

    .line 255
    :cond_21
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformer:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformer:Z

    if-eq v2, v3, :cond_28

    return v1

    .line 258
    :cond_28
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformee:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformee:Z

    if-eq v2, v3, :cond_2f

    return v1

    .line 261
    :cond_2f
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeMultiUserBeamformer:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeMultiUserBeamformer:Z

    if-eq v2, v3, :cond_36

    return v1

    .line 264
    :cond_36
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeTargetWakeTime:Z

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeTargetWakeTime:Z

    if-eq p0, p1, :cond_3d

    return v1

    :cond_3d
    return v0
.end method

.method public final hashCode()I
    .registers 8

    .line 272
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    .line 273
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable6GhzBand:Z

    .line 274
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformer:Z

    .line 275
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformee:Z

    .line 276
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeMultiUserBeamformer:Z

    .line 277
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeTargetWakeTime:Z

    .line 278
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 272
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.enable80211AX = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 286
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 287
    const-string v1, ", .enable6GhzBand = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable6GhzBand:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 289
    const-string v1, ", .enableHeSingleUserBeamformer = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformer:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 291
    const-string v1, ", .enableHeSingleUserBeamformee = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformee:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 293
    const-string v1, ", .enableHeMultiUserBeamformer = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeMultiUserBeamformer:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 295
    const-string v1, ", .enableHeTargetWakeTime = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeTargetWakeTime:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 297
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 362
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable80211AX:Z

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x1

    add-long/2addr v0, p2

    .line 363
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enable6GhzBand:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    .line 364
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformer:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x3

    add-long/2addr v0, p2

    .line 365
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeSingleUserBeamformee:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 366
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeMultiUserBeamformer:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x5

    add-long/2addr p2, v0

    .line 367
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->enableHeTargetWakeTime:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBool(JZ)V

    return-void
.end method
