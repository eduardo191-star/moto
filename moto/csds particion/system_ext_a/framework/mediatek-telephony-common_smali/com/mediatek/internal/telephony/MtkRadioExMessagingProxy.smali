.class public Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;
.super Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.source "MtkRadioExMessagingProxy.java"


# static fields
.field private static final blacklist CLIENT_RILJ:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioExMessagingProxy"


# instance fields
.field private volatile blacklist mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    return-void
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 81
    sget-object v0, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 82
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 83
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    .line 84
    return-void
.end method

.method public blacklist getAidl()Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    return-object v0
.end method

.method public blacklist getGsmBroadcastActivation(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 245
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 246
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 247
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->getGsmBroadcastActivation(II)V

    goto :goto_19

    .line 249
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getGsmBroadcastActivation(I)V

    .line 251
    :goto_19
    return-void
.end method

.method public blacklist getGsmBroadcastLangs(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 232
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 233
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->getGsmBroadcastLangs(II)V

    goto :goto_19

    .line 235
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getGsmBroadcastLangs(I)V

    .line 237
    :goto_19
    return-void
.end method

.method public blacklist getSmsMemStatus(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 188
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 189
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 190
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->getSmsMemStatus(II)V

    goto :goto_19

    .line 192
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getSmsMemStatus(I)V

    .line 194
    :goto_19
    return-void
.end method

.method public blacklist getSmsParameters(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 115
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 116
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 117
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->getSmsParameters(II)V

    goto :goto_19

    .line 119
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getSmsParameters(I)V

    .line 121
    :goto_19
    return-void
.end method

.method public blacklist getSmsRuimMemoryStatus(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 203
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 204
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->getSmsRuimMemoryStatus(II)V

    goto :goto_19

    .line 206
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getSmsRuimMemoryStatus(I)V

    .line 208
    :goto_19
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist removeCbMsg(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "channelId"    # I
    .param p3, "serialId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 174
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 175
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 176
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->removeCbMsg(IIII)V

    goto :goto_19

    .line 178
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->removeCbMsg(III)V

    .line 180
    :goto_19
    return-void
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 101
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 102
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 103
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->responseAcknowledgementMtk()V

    goto :goto_18

    .line 105
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->responseAcknowledgementMtk()V

    .line 107
    :goto_18
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;)Lcom/android/internal/telephony/HalVersion;
    .registers 8
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "messaging"    # Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    .line 45
    const-string v0, "MtkRadioExMessagingProxy"

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 46
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    .line 47
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mIsAidl:Z

    .line 50
    :try_start_9
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->getInterfaceVersion()I

    move-result v1

    .line 51
    .local v1, "version":I
    nop

    .line 53
    sget-object v2, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 56
    .local v2, "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AIDL version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", halVersion="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 58
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3a} :catch_3b

    .line 62
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_3a
    goto :goto_52

    .line 60
    :catch_3b
    move-exception v1

    .line 61
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AIDL initialized mHalVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0
.end method

.method public blacklist setEtws(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 157
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 158
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 159
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->setEtws(III)V

    goto :goto_19

    .line 161
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setEtws(II)V

    .line 163
    :goto_19
    return-void
.end method

.method public blacklist setGsmBroadcastLangs(ILjava/lang/String;)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "lang"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 217
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 218
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 219
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->setGsmBroadcastLangs(ILjava/lang/String;I)V

    goto :goto_19

    .line 221
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setGsmBroadcastLangs(ILjava/lang/String;)V

    .line 223
    :goto_19
    return-void
.end method

.method public blacklist setSmsParameters(ILmediatek/telephony/MtkSmsParameters;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "params"    # Lmediatek/telephony/MtkSmsParameters;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 131
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 132
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;-><init>()V

    .line 134
    .local v0, "smsp":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->dcs:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->dcs:I

    .line 135
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->format:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->format:I

    .line 136
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->pid:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->pid:I

    .line 137
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->vp:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->vp:I

    .line 138
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mMessagingProxyMtk:Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v0, v2}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessaging;->setSmsParameters(ILvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;I)V

    .line 139
    .end local v0    # "smsp":Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;
    goto :goto_43

    .line 140
    :cond_29
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;-><init>()V

    .line 142
    .local v0, "smsp":Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->dcs:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->dcs:I

    .line 143
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->format:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->format:I

    .line 144
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->pid:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->pid:I

    .line 145
    iget v1, p2, Lmediatek/telephony/MtkSmsParameters;->vp:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;->vp:I

    .line 146
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setSmsParameters(ILvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;)V

    .line 148
    .end local v0    # "smsp":Lvendor/mediatek/hardware/mtkradioex/V3_0/SmsParams;
    :goto_43
    return-void
.end method
