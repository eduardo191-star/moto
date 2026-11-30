.class public Lcom/android/internal/telephony/RadioMessagingProxy;
.super Lcom/android/internal/telephony/RadioServiceProxy;
.source "RadioMessagingProxy.java"


# instance fields
.field private volatile blacklist mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;


# direct methods
.method public static synthetic blacklist $r8$lambda$JpZJh_DZ4IKM1NQBAe9gLpo2qjc(I)[Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->lambda$setCdmaBroadcastConfig$0(I)[Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Lcom/android/internal/telephony/RadioServiceProxy;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    return-void
.end method

.method private static synthetic blacklist lambda$setCdmaBroadcastConfig$0(I)[Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;
    .registers 1

    .line 413
    new-array p0, p0, [Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;

    return-object p0
.end method


# virtual methods
.method public blacklist acknowledgeIncomingGsmSmsWithPdu(IZLjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 94
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 95
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/messaging/IRadioMessaging;->acknowledgeIncomingGsmSmsWithPdu(IZLjava/lang/String;)V

    goto :goto_18

    .line 97
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_4/IRadio;->acknowledgeIncomingGsmSmsWithPdu(IZLjava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist acknowledgeLastIncomingCdmaSms(IZI)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 111
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 112
    new-instance v0, Landroid/hardware/radio/messaging/CdmaSmsAck;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/CdmaSmsAck;-><init>()V

    .line 114
    iput-boolean p2, v0, Landroid/hardware/radio/messaging/CdmaSmsAck;->errorClass:Z

    .line 115
    iput p3, v0, Landroid/hardware/radio/messaging/CdmaSmsAck;->smsCauseCode:I

    .line 116
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/messaging/IRadioMessaging;->acknowledgeLastIncomingCdmaSms(ILandroid/hardware/radio/messaging/CdmaSmsAck;)V

    goto :goto_2c

    .line 118
    :cond_1c
    new-instance v0, Landroid/hardware/radio/V1_0/CdmaSmsAck;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/CdmaSmsAck;-><init>()V

    xor-int/lit8 p2, p2, 0x1

    .line 120
    iput p2, v0, Landroid/hardware/radio/V1_0/CdmaSmsAck;->errorClass:I

    .line 121
    iput p3, v0, Landroid/hardware/radio/V1_0/CdmaSmsAck;->smsCauseCode:I

    .line 122
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->acknowledgeLastIncomingCdmaSms(ILandroid/hardware/radio/V1_0/CdmaSmsAck;)V

    :goto_2c
    return-void
.end method

.method public blacklist acknowledgeLastIncomingGsmSms(IZI)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 136
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 137
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/messaging/IRadioMessaging;->acknowledgeLastIncomingGsmSms(IZI)V

    goto :goto_18

    .line 139
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2, p3}, Landroid/hardware/radio/V1_4/IRadio;->acknowledgeLastIncomingGsmSms(IZI)V

    :goto_18
    return-void
.end method

.method public blacklist clear()V
    .registers 2

    .line 71
    invoke-super {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->clear()V

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    return-void
.end method

.method public blacklist deleteSmsOnRuim(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 150
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 151
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 152
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->deleteSmsOnRuim(II)V

    goto :goto_18

    .line 154
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->deleteSmsOnRuim(II)V

    :goto_18
    return-void
.end method

.method public blacklist deleteSmsOnSim(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 166
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 167
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->deleteSmsOnSim(II)V

    goto :goto_18

    .line 169
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->deleteSmsOnSim(II)V

    :goto_18
    return-void
.end method

.method public blacklist getAidl()Landroid/hardware/radio/messaging/IRadioMessaging;
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    return-object p0
.end method

.method public blacklist getCdmaBroadcastConfig(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 179
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 180
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 181
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1}, Landroid/hardware/radio/messaging/IRadioMessaging;->getCdmaBroadcastConfig(I)V

    goto :goto_18

    .line 183
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getCdmaBroadcastConfig(I)V

    :goto_18
    return-void
.end method

.method public blacklist getGsmBroadcastConfig(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 193
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 194
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 195
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1}, Landroid/hardware/radio/messaging/IRadioMessaging;->getGsmBroadcastConfig(I)V

    goto :goto_18

    .line 197
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getGsmBroadcastConfig(I)V

    :goto_18
    return-void
.end method

.method public blacklist getSmscAddress(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 208
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 209
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1}, Landroid/hardware/radio/messaging/IRadioMessaging;->getSmscAddress(I)V

    goto :goto_18

    .line 211
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1}, Landroid/hardware/radio/V1_4/IRadio;->getSmscAddress(I)V

    :goto_18
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    if-nez v0, :cond_a

    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public blacklist reportSmsMemoryStatus(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 222
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 223
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 224
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->reportSmsMemoryStatus(IZ)V

    goto :goto_18

    .line 226
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->reportSmsMemoryStatus(IZ)V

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

    .line 236
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 237
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 238
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0}, Landroid/hardware/radio/messaging/IRadioMessaging;->responseAcknowledgement()V

    goto :goto_18

    .line 240
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0}, Landroid/hardware/radio/V1_4/IRadio;->responseAcknowledgement()V

    :goto_18
    return-void
.end method

.method public blacklist sendCdmaSms(I[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 251
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 252
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 253
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessageAidl([B)Landroid/hardware/radio/messaging/CdmaSmsMessage;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->sendCdmaSms(ILandroid/hardware/radio/messaging/CdmaSmsMessage;)V

    goto :goto_36

    .line 254
    :cond_17
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 255
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    .line 256
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    move-result-object p2

    .line 255
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->sendCdmaSms_1_6(ILandroid/hardware/radio/V1_0/CdmaSmsMessage;)V

    goto :goto_36

    .line 258
    :cond_2d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->sendCdmaSms(ILandroid/hardware/radio/V1_0/CdmaSmsMessage;)V

    :goto_36
    return-void
.end method

.method public blacklist sendCdmaSmsExpectMore(I[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 269
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 270
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 271
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    .line 272
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessageAidl([B)Landroid/hardware/radio/messaging/CdmaSmsMessage;

    move-result-object p2

    .line 271
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->sendCdmaSmsExpectMore(ILandroid/hardware/radio/messaging/CdmaSmsMessage;)V

    goto :goto_4c

    .line 273
    :cond_17
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 274
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    .line 275
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    move-result-object p2

    .line 274
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->sendCdmaSmsExpectMore_1_6(ILandroid/hardware/radio/V1_0/CdmaSmsMessage;)V

    goto :goto_4c

    .line 276
    :cond_2d
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 277
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_5/IRadio;

    .line 278
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    move-result-object p2

    .line 277
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_5/IRadio;->sendCdmaSmsExpectMore(ILandroid/hardware/radio/V1_0/CdmaSmsMessage;)V

    goto :goto_4c

    .line 280
    :cond_43
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->sendCdmaSms(ILandroid/hardware/radio/V1_0/CdmaSmsMessage;)V

    :goto_4c
    return-void
.end method

.method public blacklist sendImsSms(ILjava/lang/String;Ljava/lang/String;[BII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 298
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 299
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_46

    .line 300
    new-instance v0, Landroid/hardware/radio/messaging/ImsSmsMessage;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/ImsSmsMessage;-><init>()V

    .line 302
    iput v2, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->tech:I

    int-to-byte p5, p5

    if-lt p5, v1, :cond_1b

    move p5, v1

    goto :goto_1c

    :cond_1b
    move p5, v2

    .line 303
    :goto_1c
    iput-boolean p5, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->retry:Z

    .line 304
    iput p6, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->messageRef:I

    if-eqz p3, :cond_30

    .line 306
    new-array p5, v1, [Landroid/hardware/radio/messaging/GsmSmsMessage;

    .line 307
    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessageAidl(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/messaging/GsmSmsMessage;

    move-result-object p2

    aput-object p2, p5, v2

    iput-object p5, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->gsmMessage:[Landroid/hardware/radio/messaging/GsmSmsMessage;

    .line 308
    new-array p2, v2, [Landroid/hardware/radio/messaging/CdmaSmsMessage;

    iput-object p2, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->cdmaMessage:[Landroid/hardware/radio/messaging/CdmaSmsMessage;

    :cond_30
    if-eqz p4, :cond_40

    .line 311
    new-array p2, v2, [Landroid/hardware/radio/messaging/GsmSmsMessage;

    iput-object p2, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->gsmMessage:[Landroid/hardware/radio/messaging/GsmSmsMessage;

    .line 312
    new-array p2, v1, [Landroid/hardware/radio/messaging/CdmaSmsMessage;

    .line 313
    invoke-static {p4}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessageAidl([B)Landroid/hardware/radio/messaging/CdmaSmsMessage;

    move-result-object p3

    aput-object p3, p2, v2

    iput-object p2, v0, Landroid/hardware/radio/messaging/ImsSmsMessage;->cdmaMessage:[Landroid/hardware/radio/messaging/CdmaSmsMessage;

    .line 315
    :cond_40
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/messaging/IRadioMessaging;->sendImsSms(ILandroid/hardware/radio/messaging/ImsSmsMessage;)V

    goto :goto_71

    .line 317
    :cond_46
    new-instance v0, Landroid/hardware/radio/V1_0/ImsSmsMessage;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/ImsSmsMessage;-><init>()V

    .line 319
    iput v2, v0, Landroid/hardware/radio/V1_0/ImsSmsMessage;->tech:I

    int-to-byte p5, p5

    if-lt p5, v1, :cond_51

    goto :goto_52

    :cond_51
    move v1, v2

    .line 320
    :goto_52
    iput-boolean v1, v0, Landroid/hardware/radio/V1_0/ImsSmsMessage;->retry:Z

    .line 321
    iput p6, v0, Landroid/hardware/radio/V1_0/ImsSmsMessage;->messageRef:I

    if-eqz p3, :cond_61

    .line 323
    iget-object p5, v0, Landroid/hardware/radio/V1_0/ImsSmsMessage;->gsmMessage:Ljava/util/ArrayList;

    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessage(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/V1_0/GsmSmsMessage;

    move-result-object p2

    invoke-virtual {p5, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_61
    if-eqz p4, :cond_6c

    .line 326
    iget-object p2, v0, Landroid/hardware/radio/V1_0/ImsSmsMessage;->cdmaMessage:Ljava/util/ArrayList;

    invoke-static {p4}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 328
    :cond_6c
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->sendImsSms(ILandroid/hardware/radio/V1_0/ImsSmsMessage;)V

    :goto_71
    return-void
.end method

.method public blacklist sendSms(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 341
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 342
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 343
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessageAidl(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/messaging/GsmSmsMessage;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->sendSms(ILandroid/hardware/radio/messaging/GsmSmsMessage;)V

    goto :goto_36

    .line 344
    :cond_17
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 345
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    .line 346
    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessage(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/V1_0/GsmSmsMessage;

    move-result-object p2

    .line 345
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->sendSms_1_6(ILandroid/hardware/radio/V1_0/GsmSmsMessage;)V

    goto :goto_36

    .line 348
    :cond_2d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessage(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/V1_0/GsmSmsMessage;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->sendSms(ILandroid/hardware/radio/V1_0/GsmSmsMessage;)V

    :goto_36
    return-void
.end method

.method public blacklist sendSmsExpectMore(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 361
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 362
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 363
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    .line 364
    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessageAidl(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/messaging/GsmSmsMessage;

    move-result-object p2

    .line 363
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->sendSmsExpectMore(ILandroid/hardware/radio/messaging/GsmSmsMessage;)V

    goto :goto_36

    .line 365
    :cond_17
    iget-object v0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    sget-object v1, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_6:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 366
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    check-cast p0, Landroid/hardware/radio/V1_6/IRadio;

    .line 367
    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessage(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/V1_0/GsmSmsMessage;

    move-result-object p2

    .line 366
    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_6/IRadio;->sendSmsExpectMore_1_6(ILandroid/hardware/radio/V1_0/GsmSmsMessage;)V

    goto :goto_36

    .line 369
    :cond_2d
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-static {p2, p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalGsmSmsMessage(Ljava/lang/String;Ljava/lang/String;)Landroid/hardware/radio/V1_0/GsmSmsMessage;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->sendSMSExpectMore(ILandroid/hardware/radio/V1_0/GsmSmsMessage;)V

    :goto_36
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Landroid/hardware/radio/messaging/IRadioMessaging;)Lcom/android/internal/telephony/HalVersion;
    .registers 7

    .line 44
    const-string v0, "RadioMessagingProxy"

    .line 46
    :try_start_2
    invoke-interface {p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->getInterfaceVersion()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/RIL;->getServiceHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object p1
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_a} :catch_b

    goto :goto_20

    :catch_b
    move-exception v1

    .line 48
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    :goto_20
    iput-object p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 51
    iput-object p2, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    const/4 p1, 0x1

    .line 52
    iput-boolean p1, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mIsAidl:Z

    .line 54
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AIDL initialized mHalVersion="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object p0
.end method

.method public blacklist setCdmaBroadcastActivation(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 381
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 382
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 383
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->setCdmaBroadcastActivation(IZ)V

    goto :goto_18

    .line 385
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setCdmaBroadcastActivation(IZ)V

    :goto_18
    return-void
.end method

.method public blacklist setCdmaBroadcastConfig(I[Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 397
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 398
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_53

    .line 399
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 401
    array-length v2, p2

    :goto_14
    if-ge v1, v2, :cond_3e

    aget-object v3, p2, v1

    .line 402
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->getFromServiceCategory()I

    move-result v4

    :goto_1c
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->getToServiceCategory()I

    move-result v5

    if-gt v4, v5, :cond_3b

    .line 404
    new-instance v5, Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;

    invoke-direct {v5}, Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;-><init>()V

    .line 406
    iput v4, v5, Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;->serviceCategory:I

    .line 407
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->getLanguage()I

    move-result v6

    iput v6, v5, Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;->language:I

    .line 408
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->isSelected()Z

    move-result v6

    iput-boolean v6, v5, Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;->selected:Z

    .line 409
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 412
    :cond_3e
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/RadioMessagingProxy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/RadioMessagingProxy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->setCdmaBroadcastConfig(I[Landroid/hardware/radio/messaging/CdmaBroadcastSmsConfigInfo;)V

    goto :goto_88

    .line 415
    :cond_53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 417
    array-length v2, p2

    :goto_59
    if-ge v1, v2, :cond_83

    aget-object v3, p2, v1

    .line 418
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->getFromServiceCategory()I

    move-result v4

    :goto_61
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->getToServiceCategory()I

    move-result v5

    if-gt v4, v5, :cond_80

    .line 420
    new-instance v5, Landroid/hardware/radio/V1_0/CdmaBroadcastSmsConfigInfo;

    invoke-direct {v5}, Landroid/hardware/radio/V1_0/CdmaBroadcastSmsConfigInfo;-><init>()V

    .line 422
    iput v4, v5, Landroid/hardware/radio/V1_0/CdmaBroadcastSmsConfigInfo;->serviceCategory:I

    .line 423
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->getLanguage()I

    move-result v6

    iput v6, v5, Landroid/hardware/radio/V1_0/CdmaBroadcastSmsConfigInfo;->language:I

    .line 424
    invoke-virtual {v3}, Lcom/android/internal/telephony/cdma/CdmaSmsBroadcastConfigInfo;->isSelected()Z

    move-result v6

    iput-boolean v6, v5, Landroid/hardware/radio/V1_0/CdmaBroadcastSmsConfigInfo;->selected:Z

    .line 425
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_61

    :cond_80
    add-int/lit8 v1, v1, 0x1

    goto :goto_59

    .line 428
    :cond_83
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->setCdmaBroadcastConfig(ILjava/util/ArrayList;)V

    :goto_88
    return-void
.end method

.method public blacklist setGsmBroadcastActivation(IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 440
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 441
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 442
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->setGsmBroadcastActivation(IZ)V

    goto :goto_18

    .line 444
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setGsmBroadcastActivation(IZ)V

    :goto_18
    return-void
.end method

.method public blacklist setGsmBroadcastConfig(I[Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 456
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 457
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4c

    .line 458
    array-length v0, p2

    new-array v0, v0, [Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;

    .line 462
    :goto_11
    array-length v2, p2

    if-ge v1, v2, :cond_46

    .line 463
    new-instance v2, Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;

    invoke-direct {v2}, Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;-><init>()V

    .line 464
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getFromServiceId()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;->fromServiceId:I

    .line 465
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getToServiceId()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;->toServiceId:I

    .line 466
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getFromCodeScheme()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;->fromCodeScheme:I

    .line 467
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getToCodeScheme()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;->toCodeScheme:I

    .line 468
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->isSelected()Z

    move-result v3

    iput-boolean v3, v2, Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;->selected:Z

    .line 469
    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 471
    :cond_46
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/messaging/IRadioMessaging;->setGsmBroadcastConfig(I[Landroid/hardware/radio/messaging/GsmBroadcastSmsConfigInfo;)V

    goto :goto_8c

    .line 473
    :cond_4c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 476
    :goto_51
    array-length v2, p2

    if-ge v1, v2, :cond_87

    .line 477
    new-instance v2, Landroid/hardware/radio/V1_0/GsmBroadcastSmsConfigInfo;

    invoke-direct {v2}, Landroid/hardware/radio/V1_0/GsmBroadcastSmsConfigInfo;-><init>()V

    .line 478
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getFromServiceId()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/V1_0/GsmBroadcastSmsConfigInfo;->fromServiceId:I

    .line 479
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getToServiceId()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/V1_0/GsmBroadcastSmsConfigInfo;->toServiceId:I

    .line 480
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getFromCodeScheme()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/V1_0/GsmBroadcastSmsConfigInfo;->fromCodeScheme:I

    .line 481
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getToCodeScheme()I

    move-result v3

    iput v3, v2, Landroid/hardware/radio/V1_0/GsmBroadcastSmsConfigInfo;->toCodeScheme:I

    .line 482
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->isSelected()Z

    move-result v3

    iput-boolean v3, v2, Landroid/hardware/radio/V1_0/GsmBroadcastSmsConfigInfo;->selected:Z

    .line 483
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_51

    .line 485
    :cond_87
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->setGsmBroadcastConfig(ILjava/util/ArrayList;)V

    :goto_8c
    return-void
.end method

.method public blacklist setSmscAddress(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 496
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 497
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 498
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/messaging/IRadioMessaging;->setSmscAddress(ILjava/lang/String;)V

    goto :goto_18

    .line 500
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, p2}, Landroid/hardware/radio/V1_4/IRadio;->setSmscAddress(ILjava/lang/String;)V

    :goto_18
    return-void
.end method

.method public blacklist writeSmsToRuim(II[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 516
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 517
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 518
    new-instance v0, Landroid/hardware/radio/messaging/CdmaSmsWriteArgs;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/CdmaSmsWriteArgs;-><init>()V

    .line 520
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalSmsWriteArgsStatusAidl(I)I

    move-result p2

    iput p2, v0, Landroid/hardware/radio/messaging/CdmaSmsWriteArgs;->status:I

    .line 521
    invoke-static {p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessageAidl([B)Landroid/hardware/radio/messaging/CdmaSmsMessage;

    move-result-object p2

    iput-object p2, v0, Landroid/hardware/radio/messaging/CdmaSmsWriteArgs;->message:Landroid/hardware/radio/messaging/CdmaSmsMessage;

    .line 522
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/messaging/IRadioMessaging;->writeSmsToRuim(ILandroid/hardware/radio/messaging/CdmaSmsWriteArgs;)V

    goto :goto_3a

    .line 524
    :cond_24
    new-instance v0, Landroid/hardware/radio/V1_0/CdmaSmsWriteArgs;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/CdmaSmsWriteArgs;-><init>()V

    .line 526
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalSmsWriteArgsStatus(I)I

    move-result p2

    iput p2, v0, Landroid/hardware/radio/V1_0/CdmaSmsWriteArgs;->status:I

    .line 527
    invoke-static {p3}, Lcom/android/internal/telephony/RILUtils;->convertToHalCdmaSmsMessage([B)Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    move-result-object p2

    iput-object p2, v0, Landroid/hardware/radio/V1_0/CdmaSmsWriteArgs;->message:Landroid/hardware/radio/V1_0/CdmaSmsMessage;

    .line 528
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->writeSmsToRuim(ILandroid/hardware/radio/V1_0/CdmaSmsWriteArgs;)V

    :goto_3a
    return-void
.end method

.method public blacklist writeSmsToSim(IILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 546
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioMessagingProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 547
    :cond_7
    invoke-virtual {p0}, Lcom/android/internal/telephony/RadioServiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 548
    new-instance v0, Landroid/hardware/radio/messaging/SmsWriteArgs;

    invoke-direct {v0}, Landroid/hardware/radio/messaging/SmsWriteArgs;-><init>()V

    .line 550
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalSmsWriteArgsStatusAidl(I)I

    move-result p2

    iput p2, v0, Landroid/hardware/radio/messaging/SmsWriteArgs;->status:I

    .line 551
    iput-object p3, v0, Landroid/hardware/radio/messaging/SmsWriteArgs;->smsc:Ljava/lang/String;

    .line 552
    iput-object p4, v0, Landroid/hardware/radio/messaging/SmsWriteArgs;->pdu:Ljava/lang/String;

    .line 553
    iget-object p0, p0, Lcom/android/internal/telephony/RadioMessagingProxy;->mMessagingProxy:Landroid/hardware/radio/messaging/IRadioMessaging;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/messaging/IRadioMessaging;->writeSmsToSim(ILandroid/hardware/radio/messaging/SmsWriteArgs;)V

    goto :goto_36

    .line 555
    :cond_22
    new-instance v0, Landroid/hardware/radio/V1_0/SmsWriteArgs;

    invoke-direct {v0}, Landroid/hardware/radio/V1_0/SmsWriteArgs;-><init>()V

    .line 557
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertToHalSmsWriteArgsStatus(I)I

    move-result p2

    iput p2, v0, Landroid/hardware/radio/V1_0/SmsWriteArgs;->status:I

    .line 558
    iput-object p3, v0, Landroid/hardware/radio/V1_0/SmsWriteArgs;->smsc:Ljava/lang/String;

    .line 559
    iput-object p4, v0, Landroid/hardware/radio/V1_0/SmsWriteArgs;->pdu:Ljava/lang/String;

    .line 560
    iget-object p0, p0, Lcom/android/internal/telephony/RadioServiceProxy;->mRadioProxy:Landroid/hardware/radio/V1_4/IRadio;

    invoke-interface {p0, p1, v0}, Landroid/hardware/radio/V1_4/IRadio;->writeSmsToSim(ILandroid/hardware/radio/V1_0/SmsWriteArgs;)V

    :goto_36
    return-void
.end method
