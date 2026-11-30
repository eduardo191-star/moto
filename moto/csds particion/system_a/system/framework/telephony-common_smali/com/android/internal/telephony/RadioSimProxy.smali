.class public Lcom/android/internal/telephony/RadioSimProxy;
.super Lcom/android/internal/telephony/RadioServiceProxy;
.source "RadioSimProxy.java"


# instance fields
.field private volatile blacklist mSimProxy:Landroid/hardware/radio/sim/IRadioSim;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Lcom/android/internal/telephony/RadioServiceProxy;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    return-void
.end method


# virtual methods
.method public blacklist areUiccApplicationsEnabled(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 90
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 91
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->areUiccApplicationsEnabled(I)V

    goto :goto_24

    .line 93
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_5/IRadio;->areUiccApplicationsEnabled(I)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist changeIccPin2ForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 108
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 109
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/sim/IRadioSim;->changeIccPin2ForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 111
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_4/IRadio;->changeIccPin2ForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist changeIccPinForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 126
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 127
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/sim/IRadioSim;->changeIccPinForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 129
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_4/IRadio;->changeIccPinForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist clear()V
    .registers 2

    .line 70
    invoke-super {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->clear()V

    const/4 v0, 0x0

    .line 71
    iput-object v0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    return-void
.end method

.method public blacklist enableUiccApplications(IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 141
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 142
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->enableUiccApplications(IZ)V

    goto :goto_24

    .line 144
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_5/IRadio;->enableUiccApplications(IZ)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist getAidl()Landroid/hardware/radio/sim/IRadioSim;
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    return-object p0
.end method

.method public blacklist getAllowedCarriers(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 156
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 157
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->getAllowedCarriers(I)V

    goto :goto_18

    .line 159
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getAllowedCarriers_1_4(I)V

    :goto_18
    return-void
.end method

.method public blacklist getCdmaSubscription(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 170
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 171
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->getCdmaSubscription(I)V

    goto :goto_18

    .line 173
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getCDMASubscription(I)V

    :goto_18
    return-void
.end method

.method public blacklist getCdmaSubscriptionSource(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 183
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 184
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 185
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->getCdmaSubscriptionSource(I)V

    goto :goto_18

    .line 187
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getCdmaSubscriptionSource(I)V

    :goto_18
    return-void
.end method

.method public blacklist getFacilityLockForApp(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 203
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 204
    iget-object v1, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-interface/range {v1 .. v6}, Landroid/hardware/radio/sim/IRadioSim;->getFacilityLockForApp(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_22

    .line 206
    :cond_18
    iget-object v2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    move-object v7, p5

    invoke-interface/range {v2 .. v7}, Landroid/hardware/radio/V1_4/IRadio;->getFacilityLockForApp(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    :goto_22
    return-void
.end method

.method public blacklist getIccCardStatus(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 216
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 217
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 218
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->getIccCardStatus(I)V

    goto :goto_18

    .line 220
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getIccCardStatus(I)V

    :goto_18
    return-void
.end method

.method public blacklist getImsiForApp(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 232
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 233
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->getImsiForApp(ILjava/lang/String;)V

    goto :goto_18

    .line 235
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->getImsiForApp(ILjava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist getSimPhonebookCapacity(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 245
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 246
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 247
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->getSimPhonebookCapacity(I)V

    goto :goto_24

    .line 249
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getSimPhonebookCapacity(I)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist getSimPhonebookRecords(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 259
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 260
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 261
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->getSimPhonebookRecords(I)V

    goto :goto_24

    .line 263
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_6/IRadio;->getSimPhonebookRecords(I)V

    :cond_24
    :goto_24
    return-void
.end method

.method public blacklist iccCloseLogicalChannel(IIZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 276
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 277
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 278
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_2_1:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 279
    new-instance v0, Landroid/hardware/radio/sim/SessionInfo;

    invoke-direct {v0}, Landroid/hardware/radio/sim/SessionInfo;-><init>()V

    .line 281
    iput p2, v0, Landroid/hardware/radio/sim/SessionInfo;->sessionId:I

    .line 282
    iput-boolean p3, v0, Landroid/hardware/radio/sim/SessionInfo;->isEs10:Z

    .line 283
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/sim/IRadioSim;->iccCloseLogicalChannelWithSessionInfo(ILandroid/hardware/radio/sim/SessionInfo;)V

    return-void

    .line 286
    :cond_26
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->iccCloseLogicalChannel(II)V

    goto :goto_31

    .line 288
    :cond_2c
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->iccCloseLogicalChannel(II)V

    :goto_31
    return-void
.end method

.method public blacklist iccIoForApp(IIILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 308
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 309
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 310
    new-instance v0, Landroid/hardware/radio/sim/IccIo;

    invoke-direct {v0}, Landroid/hardware/radio/sim/IccIo;-><init>()V

    .line 311
    iput p2, v0, Landroid/hardware/radio/sim/IccIo;->command:I

    .line 312
    iput p3, v0, Landroid/hardware/radio/sim/IccIo;->fileId:I

    .line 313
    iput-object p4, v0, Landroid/hardware/radio/sim/IccIo;->path:Ljava/lang/String;

    .line 314
    iput p5, v0, Landroid/hardware/radio/sim/IccIo;->p1:I

    .line 315
    iput p6, v0, Landroid/hardware/radio/sim/IccIo;->p2:I

    .line 316
    iput p7, v0, Landroid/hardware/radio/sim/IccIo;->p3:I

    .line 317
    iput-object p8, v0, Landroid/hardware/radio/sim/IccIo;->data:Ljava/lang/String;

    .line 318
    iput-object p9, v0, Landroid/hardware/radio/sim/IccIo;->pin2:Ljava/lang/String;

    .line 319
    iput-object p10, v0, Landroid/hardware/radio/sim/IccIo;->aid:Ljava/lang/String;

    .line 320
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/sim/IRadioSim;->iccIoForApp(ILandroid/hardware/radio/sim/IccIo;)V

    goto :goto_46

    .line 322
    :cond_2a
    new-instance v0, Landroid/hardware/radio/V1_0/IccIo;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/IccIo;-><init>()V

    .line 323
    iput p2, v0, Landroid/hardware/radio/V1_0/IccIo;->command:I

    .line 324
    iput p3, v0, Landroid/hardware/radio/V1_0/IccIo;->fileId:I

    .line 325
    iput-object p4, v0, Landroid/hardware/radio/V1_0/IccIo;->path:Ljava/lang/String;

    .line 326
    iput p5, v0, Landroid/hardware/radio/V1_0/IccIo;->p1:I

    .line 327
    iput p6, v0, Landroid/hardware/radio/V1_0/IccIo;->p2:I

    .line 328
    iput p7, v0, Landroid/hardware/radio/V1_0/IccIo;->p3:I

    .line 329
    iput-object p8, v0, Landroid/hardware/radio/V1_0/IccIo;->data:Ljava/lang/String;

    .line 330
    iput-object p9, v0, Landroid/hardware/radio/V1_0/IccIo;->pin2:Ljava/lang/String;

    .line 331
    iput-object p10, v0, Landroid/hardware/radio/V1_0/IccIo;->aid:Ljava/lang/String;

    .line 332
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->iccIOForApp(ILandroid/hardware/radio/V1_0/IccIo;)V

    :goto_46
    return-void
.end method

.method public blacklist iccOpenLogicalChannel(ILjava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 344
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 345
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 346
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/sim/IRadioSim;->iccOpenLogicalChannel(ILjava/lang/String;I)V

    goto :goto_18

    .line 348
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_4/IRadio;->iccOpenLogicalChannel(ILjava/lang/String;I)V

    :goto_18
    return-void
.end method

.method public blacklist iccTransmitApduBasicChannel(IIIIIILjava/lang/String;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    move-object v0, p0

    move v1, p1

    .line 365
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    return-void

    .line 366
    :cond_9
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v2

    if-eqz v2, :cond_27

    .line 367
    iget-object v2, v0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    const/4 v10, 0x0

    iget-object v11, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    const/4 v3, 0x0

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    .line 368
    invoke-static/range {v3 .. v11}, Lcom/android/internal/telephony/RILUtils;->convertToHalSimApduAidl(IIIIIILjava/lang/String;ZLcom/android/internal/telephony/HalVersion;)Landroid/hardware/radio/sim/SimApdu;

    move-result-object v0

    .line 367
    invoke-interface {v2, p1, v0}, Landroid/hardware/radio/sim/IRadioSim;->iccTransmitApduBasicChannel(ILandroid/hardware/radio/sim/SimApdu;)V

    goto :goto_3b

    .line 371
    :cond_27
    iget-object v0, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    const/4 v2, 0x0

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    .line 372
    invoke-static/range {v2 .. v8}, Lcom/android/internal/telephony/RILUtils;->convertToHalSimApdu(IIIIIILjava/lang/String;)Landroid/hardware/radio/V1_0/SimApdu;

    move-result-object v2

    .line 371
    invoke-interface {v0, p1, v2}, Landroid/hardware/radio/V1_4/IRadio;->iccTransmitApduBasicChannel(ILandroid/hardware/radio/V1_0/SimApdu;)V

    :goto_3b
    return-void
.end method

.method public blacklist iccTransmitApduLogicalChannel(IIIIIIILjava/lang/String;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    .line 390
    invoke-virtual/range {v0 .. v9}, Lcom/android/internal/telephony/RadioSimProxy;->iccTransmitApduLogicalChannel(IIIIIIILjava/lang/String;Z)V

    return-void
.end method

.method public blacklist iccTransmitApduLogicalChannel(IIIIIIILjava/lang/String;Z)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    move-object v0, p0

    move v1, p1

    .line 408
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    return-void

    .line 409
    :cond_9
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 410
    iget-object v2, v0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    iget-object v11, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    .line 411
    invoke-static/range {v3 .. v11}, Lcom/android/internal/telephony/RILUtils;->convertToHalSimApduAidl(IIIIIILjava/lang/String;ZLcom/android/internal/telephony/HalVersion;)Landroid/hardware/radio/sim/SimApdu;

    move-result-object v0

    .line 410
    invoke-interface {v2, p1, v0}, Landroid/hardware/radio/sim/IRadioSim;->iccTransmitApduLogicalChannel(ILandroid/hardware/radio/sim/SimApdu;)V

    goto :goto_32

    .line 414
    :cond_29
    iget-object v0, v0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    .line 415
    invoke-static/range {p2 .. p8}, Lcom/android/internal/telephony/RILUtils;->convertToHalSimApdu(IIIIIILjava/lang/String;)Landroid/hardware/radio/V1_0/SimApdu;

    move-result-object v2

    .line 414
    invoke-interface {v0, p1, v2}, Landroid/hardware/radio/V1_4/IRadio;->iccTransmitApduLogicalChannel(ILandroid/hardware/radio/V1_0/SimApdu;)V

    :goto_32
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 80
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    if-nez v0, :cond_a

    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public blacklist reportStkServiceIsRunning(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 425
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 426
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 427
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1}, Landroid/hardware/radio/sim/IRadioSim;->reportStkServiceIsRunning(I)V

    goto :goto_18

    .line 429
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->reportStkServiceIsRunning(I)V

    :goto_18
    return-void
.end method

.method public blacklist requestIccSimAuthentication(IILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 443
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 444
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 445
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/sim/IRadioSim;->requestIccSimAuthentication(IILjava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 447
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_4/IRadio;->requestIccSimAuthentication(IILjava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist responseAcknowledgement()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 457
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 458
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 459
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0}, Landroid/hardware/radio/sim/IRadioSim;->responseAcknowledgement()V

    goto :goto_18

    .line 461
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0}, Landroid/hardware/radio/V1_4/IRadio;->responseAcknowledgement()V

    :goto_18
    return-void
.end method

.method public blacklist sendEnvelope(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 473
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 474
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 475
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->sendEnvelope(ILjava/lang/String;)V

    goto :goto_18

    .line 477
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->sendEnvelope(ILjava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist sendEnvelopeWithStatus(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 489
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 490
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 491
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->sendEnvelopeWithStatus(ILjava/lang/String;)V

    goto :goto_18

    .line 493
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->sendEnvelopeWithStatus(ILjava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist sendTerminalResponseToSim(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 505
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 506
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 507
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->sendTerminalResponseToSim(ILjava/lang/String;)V

    goto :goto_18

    .line 509
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->sendTerminalResponseToSim(ILjava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Landroid/hardware/radio/sim/IRadioSim;)Lcom/android/internal/telephony/HalVersion;
    .registers 7

    .line 43
    const-string v0, "RadioSimProxy"

    .line 45
    :try_start_2
    invoke-interface {p2}, Landroid/hardware/radio/sim/IRadioSim;->getInterfaceVersion()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/RIL;->getServiceHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object p1
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_a} :catch_b

    goto :goto_20

    :catch_b
    move-exception v1

    .line 47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    :goto_20
    iput-object p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 50
    iput-object p2, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    const/4 p1, 0x1

    .line 51
    iput-boolean p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mIsAidl:Z

    .line 53
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AIDL initialized mHalVersion="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object p0
.end method

.method public blacklist setAllowedCarriers(ILandroid/telephony/CarrierRestrictionRules;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 521
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 522
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3f

    .line 524
    new-instance v0, Landroid/hardware/radio/sim/CarrierRestrictions;

    invoke-direct {v0}, Landroid/hardware/radio/sim/CarrierRestrictions;-><init>()V

    .line 527
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getAllowedCarriers()Ljava/util/List;

    move-result-object v3

    .line 526
    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertToHalCarrierRestrictionListAidl(Ljava/util/List;)[Landroid/hardware/radio/sim/Carrier;

    move-result-object v3

    iput-object v3, v0, Landroid/hardware/radio/sim/CarrierRestrictions;->allowedCarriers:[Landroid/hardware/radio/sim/Carrier;

    .line 529
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getExcludedCarriers()Ljava/util/List;

    move-result-object v3

    .line 528
    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertToHalCarrierRestrictionListAidl(Ljava/util/List;)[Landroid/hardware/radio/sim/Carrier;

    move-result-object v3

    iput-object v3, v0, Landroid/hardware/radio/sim/CarrierRestrictions;->excludedCarriers:[Landroid/hardware/radio/sim/Carrier;

    .line 531
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getDefaultCarrierRestriction()I

    move-result v3

    if-nez v3, :cond_2f

    move v1, v2

    :cond_2f
    iput-boolean v1, v0, Landroid/hardware/radio/sim/CarrierRestrictions;->allowedCarriersPrioritized:Z

    .line 533
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    .line 535
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getMultiSimPolicy()I

    move-result p2

    .line 534
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalSimLockMultiSimPolicyAidl(I)I

    move-result p2

    .line 533
    invoke-interface {p0, p1, v0, p2}, Landroid/hardware/radio/sim/IRadioSim;->setAllowedCarriers(ILandroid/hardware/radio/sim/CarrierRestrictions;I)V

    goto :goto_6e

    .line 538
    :cond_3f
    new-instance v0, Landroid/hardware/radio/V1_4/CarrierRestrictionsWithPriority;

    invoke-direct {v0}, Landroid/hardware/radio/V1_4/CarrierRestrictionsWithPriority;-><init>()V

    .line 541
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getAllowedCarriers()Ljava/util/List;

    move-result-object v3

    .line 540
    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertToHalCarrierRestrictionList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v0, Landroid/hardware/radio/V1_4/CarrierRestrictionsWithPriority;->allowedCarriers:Ljava/util/ArrayList;

    .line 543
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getExcludedCarriers()Ljava/util/List;

    move-result-object v3

    .line 542
    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->convertToHalCarrierRestrictionList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v0, Landroid/hardware/radio/V1_4/CarrierRestrictionsWithPriority;->excludedCarriers:Ljava/util/ArrayList;

    .line 545
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getDefaultCarrierRestriction()I

    move-result v3

    if-nez v3, :cond_5f

    move v1, v2

    :cond_5f
    iput-boolean v1, v0, Landroid/hardware/radio/V1_4/CarrierRestrictionsWithPriority;->allowedCarriersPrioritized:Z

    .line 547
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    .line 549
    invoke-virtual {p2}, Landroid/telephony/CarrierRestrictionRules;->getMultiSimPolicy()I

    move-result p2

    .line 548
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalSimLockMultiSimPolicy(I)I

    move-result p2

    .line 547
    invoke-interface {p0, p1, v0, p2}, Landroid/hardware/radio/V1_4/IRadio;->setAllowedCarriers_1_4(ILandroid/hardware/radio/V1_4/CarrierRestrictionsWithPriority;I)V

    :goto_6e
    return-void
.end method

.method public blacklist setCarrierInfoForImsiEncryption(ILandroid/telephony/ImsiEncryptionInfo;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 561
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 562
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 563
    new-instance v0, Landroid/hardware/radio/sim/ImsiEncryptionInfo;

    invoke-direct {v0}, Landroid/hardware/radio/sim/ImsiEncryptionInfo;-><init>()V

    .line 565
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getMnc()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/sim/ImsiEncryptionInfo;->mnc:Ljava/lang/String;

    .line 566
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getMcc()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/sim/ImsiEncryptionInfo;->mcc:Ljava/lang/String;

    .line 567
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getKeyIdentifier()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/sim/ImsiEncryptionInfo;->keyIdentifier:Ljava/lang/String;

    .line 568
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v1

    if-eqz v1, :cond_34

    .line 569
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    iput-wide v1, v0, Landroid/hardware/radio/sim/ImsiEncryptionInfo;->expirationTime:J

    .line 571
    :cond_34
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    invoke-interface {v1}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v1

    iput-object v1, v0, Landroid/hardware/radio/sim/ImsiEncryptionInfo;->carrierKey:[B

    .line 572
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getKeyType()I

    move-result p2

    int-to-byte p2, p2

    iput-byte p2, v0, Landroid/hardware/radio/sim/ImsiEncryptionInfo;->keyType:B

    .line 574
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/sim/IRadioSim;->setCarrierInfoForImsiEncryption(ILandroid/hardware/radio/sim/ImsiEncryptionInfo;)V

    goto/16 :goto_f5

    .line 575
    :cond_4c
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b0

    .line 576
    new-instance v0, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;

    invoke-direct {v0}, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;-><init>()V

    .line 578
    iget-object v2, v0, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;->base:Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;

    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getMnc()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->mnc:Ljava/lang/String;

    .line 579
    iget-object v2, v0, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;->base:Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;

    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getMcc()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->mcc:Ljava/lang/String;

    .line 580
    iget-object v2, v0, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;->base:Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;

    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getKeyIdentifier()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->keyIdentifier:Ljava/lang/String;

    .line 581
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v2

    if-eqz v2, :cond_86

    .line 582
    iget-object v2, v0, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;->base:Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;

    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    iput-wide v3, v2, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->expirationTime:J

    .line 584
    :cond_86
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v2

    invoke-interface {v2}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v2

    array-length v3, v2

    :goto_8f
    if-ge v1, v3, :cond_a1

    aget-byte v4, v2, v1

    .line 585
    iget-object v5, v0, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;->base:Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;

    iget-object v5, v5, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->carrierKey:Ljava/util/ArrayList;

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8f

    .line 587
    :cond_a1
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getKeyType()I

    move-result p2

    int-to-byte p2, p2

    iput-byte p2, v0, Landroid/hardware/radio/V1_6/ImsiEncryptionInfo;->keyType:B

    .line 589
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_6/IRadio;->setCarrierInfoForImsiEncryption_1_6(ILandroid/hardware/radio/V1_6/ImsiEncryptionInfo;)V

    goto :goto_f5

    .line 592
    :cond_b0
    new-instance v0, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;

    invoke-direct {v0}, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;-><init>()V

    .line 594
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getMnc()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->mnc:Ljava/lang/String;

    .line 595
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getMcc()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->mcc:Ljava/lang/String;

    .line 596
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getKeyIdentifier()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->keyIdentifier:Ljava/lang/String;

    .line 597
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v2

    if-eqz v2, :cond_d7

    .line 598
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    iput-wide v2, v0, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->expirationTime:J

    .line 600
    :cond_d7
    invoke-virtual {p2}, Landroid/telephony/ImsiEncryptionInfo;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p2

    invoke-interface {p2}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p2

    array-length v2, p2

    :goto_e0
    if-ge v1, v2, :cond_f0

    aget-byte v3, p2, v1

    .line 601
    iget-object v4, v0, Landroid/hardware/radio/V1_1/ImsiEncryptionInfo;->carrierKey:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_e0

    .line 604
    :cond_f0
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->setCarrierInfoForImsiEncryption(ILandroid/hardware/radio/V1_1/ImsiEncryptionInfo;)V

    :goto_f5
    return-void
.end method

.method public blacklist setCdmaSubscriptionSource(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 615
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 616
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 617
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->setCdmaSubscriptionSource(II)V

    goto :goto_18

    .line 619
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setCdmaSubscriptionSource(II)V

    :goto_18
    return-void
.end method

.method public blacklist setFacilityLockForApp(ILjava/lang/String;ZLjava/lang/String;ILjava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 635
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 636
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 637
    iget-object v1, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    invoke-interface/range {v1 .. v7}, Landroid/hardware/radio/sim/IRadioSim;->setFacilityLockForApp(ILjava/lang/String;ZLjava/lang/String;ILjava/lang/String;)V

    goto :goto_24

    .line 640
    :cond_19
    iget-object v2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move v7, p5

    move-object v8, p6

    invoke-interface/range {v2 .. v8}, Landroid/hardware/radio/V1_4/IRadio;->setFacilityLockForApp(ILjava/lang/String;ZLjava/lang/String;ILjava/lang/String;)V

    :goto_24
    return-void
.end method

.method public blacklist setSimCardPower(II)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 652
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 653
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 654
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->setSimCardPower(II)V

    goto :goto_2a

    .line 655
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 656
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->setSimCardPower_1_6(II)V

    goto :goto_2a

    .line 658
    :cond_25
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setSimCardPower_1_1(II)V

    :goto_2a
    return-void
.end method

.method public blacklist setUiccSubscription(IIIII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 673
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 674
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 675
    new-instance v0, Landroid/hardware/radio/sim/SelectUiccSub;

    invoke-direct {v0}, Landroid/hardware/radio/sim/SelectUiccSub;-><init>()V

    .line 677
    iput p2, v0, Landroid/hardware/radio/sim/SelectUiccSub;->slot:I

    .line 678
    iput p3, v0, Landroid/hardware/radio/sim/SelectUiccSub;->appIndex:I

    .line 679
    iput p4, v0, Landroid/hardware/radio/sim/SelectUiccSub;->subType:I

    .line 680
    iput p5, v0, Landroid/hardware/radio/sim/SelectUiccSub;->actStatus:I

    .line 681
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/sim/IRadioSim;->setUiccSubscription(ILandroid/hardware/radio/sim/SelectUiccSub;)V

    goto :goto_32

    .line 683
    :cond_20
    new-instance v0, Landroid/hardware/radio/V1_0/SelectUiccSub;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/SelectUiccSub;-><init>()V

    .line 685
    iput p2, v0, Landroid/hardware/radio/V1_0/SelectUiccSub;->slot:I

    .line 686
    iput p3, v0, Landroid/hardware/radio/V1_0/SelectUiccSub;->appIndex:I

    .line 687
    iput p4, v0, Landroid/hardware/radio/V1_0/SelectUiccSub;->subType:I

    .line 688
    iput p5, v0, Landroid/hardware/radio/V1_0/SelectUiccSub;->actStatus:I

    .line 689
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->setUiccSubscription(ILandroid/hardware/radio/V1_0/SelectUiccSub;)V

    :goto_32
    return-void
.end method

.method public blacklist supplyIccPin2ForApp(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 701
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 702
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 703
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/sim/IRadioSim;->supplyIccPin2ForApp(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 705
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_4/IRadio;->supplyIccPin2ForApp(ILjava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist supplyIccPinForApp(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 717
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 718
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 719
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/sim/IRadioSim;->supplyIccPinForApp(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 721
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_4/IRadio;->supplyIccPinForApp(ILjava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist supplyIccPuk2ForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 735
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 736
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 737
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/sim/IRadioSim;->supplyIccPuk2ForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 739
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_4/IRadio;->supplyIccPuk2ForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist supplyIccPukForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 753
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 754
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 755
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/sim/IRadioSim;->supplyIccPukForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 757
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3, p4}, Landroid/hardware/radio/V1_4/IRadio;->supplyIccPukForApp(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist supplySimDepersonalization(ILcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 770
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2c

    .line 771
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 772
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    .line 773
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalPersoTypeAidl(Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;)I

    move-result p2

    .line 772
    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/sim/IRadioSim;->supplySimDepersonalization(IILjava/lang/String;)V

    goto :goto_2c

    .line 775
    :cond_21
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    .line 776
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalPersoType(Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;)I

    move-result p2

    .line 775
    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_5/IRadio;->supplySimDepersonalization(IILjava/lang/String;)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public blacklist updateSimPhonebookRecords(ILcom/android/internal/telephony/uicc/SimPhonebookRecord;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 788
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioSimProxy;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2c

    .line 789
    :cond_11
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 790
    iget-object p0, p0, Lcom/android/internal/telephony/RadioSimProxy;->mSimProxy:Landroid/hardware/radio/sim/IRadioSim;

    .line 791
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalPhonebookRecordInfoAidl(Lcom/android/internal/telephony/uicc/SimPhonebookRecord;)Landroid/hardware/radio/sim/PhonebookRecordInfo;

    move-result-object p2

    .line 790
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/sim/IRadioSim;->updateSimPhonebookRecords(ILandroid/hardware/radio/sim/PhonebookRecordInfo;)V

    goto :goto_2c

    .line 793
    :cond_21
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    .line 794
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalPhonebookRecordInfo(Lcom/android/internal/telephony/uicc/SimPhonebookRecord;)Landroid/hardware/radio/V1_6/PhonebookRecordInfo;

    move-result-object p2

    .line 793
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->updateSimPhonebookRecords(ILandroid/hardware/radio/V1_6/PhonebookRecordInfo;)V

    :cond_2c
    :goto_2c
    return-void
.end method
