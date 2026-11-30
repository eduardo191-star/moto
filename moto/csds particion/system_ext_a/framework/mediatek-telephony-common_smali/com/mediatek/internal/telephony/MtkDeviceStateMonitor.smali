.class public Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;
.super Lcom/android/internal/telephony/DeviceStateMonitor;
.source "MtkDeviceStateMonitor.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkDeviceStateMonitor"

.field private static final blacklist PROPERTY_FD_ON_CHARGE:Ljava/lang/String; = "persist.vendor.fd.on.charge"

.field private static final blacklist PROPERTY_FD_SCREEN_OFF_ONLY:Ljava/lang/String; = "persist.vendor.fd.screen.off.only"


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/DeviceStateMonitor;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 57
    const-string v0, "Initialize MtkDeviceStateMonitor"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->logd(Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->isLowDataExpected()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mIsLowDataExpected:Z

    .line 59
    return-void
.end method

.method private static blacklist isFdEnabledOnlyWhenScreenOff()Z
    .registers 3

    .line 76
    const-string v0, "persist.vendor.fd.screen.off.only"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    move v1, v2

    :cond_b
    return v1
.end method

.method private static blacklist isFdEnabledWhenCharging()Z
    .registers 2

    .line 72
    const-string v0, "persist.vendor.fd.on.charge"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[phoneId"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDeviceStateMonitor"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    return-void
.end method


# virtual methods
.method protected blacklist isLowDataExpected()Z
    .registers 3

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isLowDataExpected mIsScreenOn = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mIsScreenOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mIsCharging = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mIsCharging:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mIsTetheringOn = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mIsTetheringOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->logd(Ljava/lang/String;)V

    .line 66
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->isFdEnabledOnlyWhenScreenOff()Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mIsScreenOn:Z

    if-nez v0, :cond_4a

    :cond_3a
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mIsCharging:Z

    if-eqz v0, :cond_44

    .line 67
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->isFdEnabledWhenCharging()Z

    move-result v0

    if-eqz v0, :cond_4a

    :cond_44
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;->mIsTetheringOn:Z

    if-nez v0, :cond_4a

    const/4 v0, 0x1

    goto :goto_4b

    :cond_4a
    const/4 v0, 0x0

    .line 66
    :goto_4b
    return v0
.end method
