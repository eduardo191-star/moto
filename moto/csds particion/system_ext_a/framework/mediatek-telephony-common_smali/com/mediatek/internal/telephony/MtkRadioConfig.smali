.class public Lcom/mediatek/internal/telephony/MtkRadioConfig;
.super Lcom/android/internal/telephony/RadioConfig;
.source "MtkRadioConfig.java"


# static fields
.field static final blacklist EVENT_RETRY_GET_SERVICE:I = 0x3e9

.field static final blacklist GET_SERVICE_DELAY_MILLIS:I = 0x3e8

.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioConfig"


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/HalVersion;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "radioHalVersion"    # Lcom/android/internal/telephony/HalVersion;

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/RadioConfig;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/HalVersion;)V

    .line 60
    return-void
.end method

.method private blacklist isRildReady()Z
    .registers 7

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/hardware/radio/config/IRadioConfig;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 87
    .local v0, "aidlServiceName":Ljava/lang/String;
    invoke-static {v0}, Landroid/os/ServiceManager;->isDeclared(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "MtkRadioConfig"

    const/4 v3, 0x0

    if-eqz v1, :cond_3b

    .line 88
    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_48

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AIDL Service not ready: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return v3

    .line 94
    :cond_3b
    :try_start_3b
    invoke-static {v3}, Landroid/hardware/radio/config/V1_1/IRadioConfig;->getService(Z)Landroid/hardware/radio/config/V1_1/IRadioConfig;

    move-result-object v1

    if-nez v1, :cond_47

    .line 95
    const-string v1, "HIDL Service V1_1 not ready."

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_46} :catch_4a
    .catch Ljava/util/NoSuchElementException; {:try_start_3b .. :try_end_46} :catch_4a

    .line 96
    return v3

    .line 101
    :cond_47
    nop

    .line 103
    :cond_48
    const/4 v1, 0x1

    return v1

    .line 98
    :catch_4a
    move-exception v1

    .line 99
    .local v1, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HIDL Service not ready, exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    return v3
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "message"    # Landroid/os/Message;

    .line 64
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e9

    if-ne v0, v1, :cond_12

    .line 65
    const-string v0, "MtkRadioConfig"

    const-string v1, "handleMessage: EVENT_RETRY_GET_SERVICE"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkRadioConfig;->getRadioConfigProxy(Landroid/os/Message;)Lcom/android/internal/telephony/RadioConfigProxy;

    goto :goto_15

    .line 68
    :cond_12
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RadioConfig;->handleMessage(Landroid/os/Message;)V

    .line 70
    :goto_15
    return-void
.end method

.method protected blacklist isGetHidlServiceSync()Z
    .registers 2

    .line 108
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist updateRadioConfigProxy()V
    .registers 4

    .line 74
    const/16 v0, 0x3e9

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkRadioConfig;->removeMessages(I)V

    .line 75
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioConfig;->isRildReady()Z

    move-result v1

    if-nez v1, :cond_16

    .line 76
    nop

    .line 77
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkRadioConfig;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 76
    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioConfig;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 79
    return-void

    .line 81
    :cond_16
    invoke-super {p0}, Lcom/android/internal/telephony/RadioConfig;->updateRadioConfigProxy()V

    .line 82
    return-void
.end method
