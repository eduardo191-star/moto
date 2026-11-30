.class public Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;
.super Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.source "MtkRadioExVoiceProxy.java"


# static fields
.field private static final blacklist CLIENT_RILJ:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioExVoiceProxy"


# instance fields
.field private volatile blacklist mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 54
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;-><init>()V

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    return-void
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 105
    sget-object v0, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 106
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 107
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    .line 108
    return-void
.end method

.method public blacklist getAidl()Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    return-object v0
.end method

.method public blacklist getCallSubAddress(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 170
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 171
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getCallSubAddress(II)V

    goto :goto_19

    .line 173
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getCallSubAddress(I)V

    .line 175
    :goto_19
    return-void
.end method

.method public blacklist getColp(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 376
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 377
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 378
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getColp(II)V

    goto :goto_19

    .line 380
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getColp(I)V

    .line 382
    :goto_19
    return-void
.end method

.method public blacklist getColr(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 391
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 392
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 393
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getColr(II)V

    goto :goto_19

    .line 395
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getColr(I)V

    .line 397
    :goto_19
    return-void
.end method

.method public blacklist getEccNum(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 183
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 184
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 185
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getEccNum(II)V

    goto :goto_19

    .line 187
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getEccNum(I)V

    .line 189
    :goto_19
    return-void
.end method

.method public blacklist hangupAll(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 139
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 140
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 141
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->hangupAll(II)V

    goto :goto_19

    .line 143
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->hangupAll(I)V

    .line 145
    :goto_19
    return-void
.end method

.method public blacklist hangupWithReason(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "callId"    # I
    .param p3, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 156
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 157
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->hangupWithReason(IIII)V

    goto :goto_19

    .line 159
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->hangupWithReason(III)V

    .line 161
    :goto_19
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 116
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist queryCallForwardInTimeSlotStatus(III)V
    .registers 10
    .param p1, "serial"    # I
    .param p2, "cfReason"    # I
    .param p3, "serviceClass"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 409
    const-string v0, ""

    .line 410
    .local v0, "number":Ljava/lang/String;
    const-string v1, ""

    .line 411
    .local v1, "timeSlotBegin":Ljava/lang/String;
    const-string v2, ""

    .line 413
    .local v2, "timeSlotEnd":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    return-void

    .line 414
    :cond_d
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3d

    .line 415
    new-instance v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;

    invoke-direct {v3}, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;-><init>()V

    .line 417
    .local v3, "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    iput p2, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->reason:I

    .line 418
    iput p3, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->serviceClass:I

    .line 419
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v5

    iput v5, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->toa:I

    .line 420
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->number:Ljava/lang/String;

    .line 421
    iput v4, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSeconds:I

    .line 422
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    .line 423
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    .line 425
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    invoke-interface {v5, p1, v3, v4}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->queryCallForwardInTimeSlotStatus(ILvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;I)V

    .line 426
    .end local v3    # "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    goto :goto_65

    .line 427
    :cond_3d
    new-instance v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    invoke-direct {v3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;-><init>()V

    .line 429
    .local v3, "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;
    iput p2, v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->reason:I

    .line 430
    iput p3, v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->serviceClass:I

    .line 431
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v5

    iput v5, v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->toa:I

    .line 432
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->number:Ljava/lang/String;

    .line 433
    iput v4, v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSeconds:I

    .line 434
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    .line 435
    invoke-static {v2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    .line 437
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v4, p1, v3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->queryCallForwardInTimeSlotStatus(ILvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;)V

    .line 439
    .end local v3    # "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;
    :goto_65
    return-void
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 126
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 127
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->responseAcknowledgementMtk()V

    goto :goto_18

    .line 129
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->responseAcknowledgementMtk()V

    .line 131
    :goto_18
    return-void
.end method

.method public blacklist sendCnap(ILjava/lang/String;)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "cnapMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 450
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 451
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 452
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->sendCnap(ILjava/lang/String;I)V

    goto :goto_19

    .line 454
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendCnap(ILjava/lang/String;)V

    .line 456
    :goto_19
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;)Lcom/android/internal/telephony/HalVersion;
    .registers 8
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "voice"    # Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    .line 69
    const-string v0, "MtkRadioExVoiceProxy"

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 70
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    .line 71
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mIsAidl:Z

    .line 74
    :try_start_9
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->getInterfaceVersion()I

    move-result v1

    .line 75
    .local v1, "version":I
    nop

    .line 77
    sget-object v2, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 80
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

    .line 81
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 82
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3a} :catch_3b

    .line 86
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_3a
    goto :goto_52

    .line 84
    :catch_3b
    move-exception v1

    .line 85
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

    .line 88
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AIDL initialized mHalVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0
.end method

.method public blacklist setBarringPasswordCheckedByNW(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 21
    .param p1, "serial"    # I
    .param p2, "facility"    # Ljava/lang/String;
    .param p3, "oldPwd"    # Ljava/lang/String;
    .param p4, "newPwd"    # Ljava/lang/String;
    .param p5, "newCfm"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 356
    move-object v0, p0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    .line 357
    :cond_8
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 358
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v8, 0x0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-interface/range {v2 .. v8}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setBarringPasswordCheckedByNW(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_36

    .line 361
    :cond_1f
    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 362
    invoke-static/range {p2 .. p2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 363
    invoke-static/range {p3 .. p3}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 364
    invoke-static/range {p4 .. p4}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 365
    invoke-static/range {p5 .. p5}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 361
    move/from16 v10, p1

    invoke-interface/range {v9 .. v14}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setBarringPasswordCheckedByNW(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    :goto_36
    return-void
.end method

.method public blacklist setCallForwardInTimeSlot(IIIILjava/lang/String;I[J)V
    .registers 14
    .param p1, "serial"    # I
    .param p2, "action"    # I
    .param p3, "cfReason"    # I
    .param p4, "serviceClass"    # I
    .param p5, "number"    # Ljava/lang/String;
    .param p6, "timeSeconds"    # I
    .param p7, "timeSlot"    # [J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 472
    const-string v0, ""

    .line 473
    .local v0, "timeSlotBegin":Ljava/lang/String;
    const-string v1, ""

    .line 476
    .local v1, "timeSlotEnd":Ljava/lang/String;
    if-eqz p7, :cond_33

    array-length v2, p7

    const/4 v3, 0x2

    if-ne v2, v3, :cond_33

    .line 477
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_b
    array-length v3, p7

    if-ge v2, v3, :cond_33

    .line 478
    new-instance v3, Ljava/util/Date;

    aget-wide v4, p7, v2

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 479
    .local v3, "date":Ljava/util/Date;
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "HH:mm"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 480
    .local v4, "dateFormat":Ljava/text/SimpleDateFormat;
    const-string v5, "GMT+8"

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 482
    if-nez v2, :cond_2c

    .line 483
    invoke-virtual {v4, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    .line 485
    :cond_2c
    invoke-virtual {v4, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 477
    .end local v3    # "date":Ljava/util/Date;
    .end local v4    # "dateFormat":Ljava/text/SimpleDateFormat;
    :goto_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 490
    .end local v2    # "i":I
    :cond_33
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3a

    return-void

    .line 491
    :cond_3a
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v2

    if-eqz v2, :cond_6c

    .line 492
    new-instance v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;

    invoke-direct {v2}, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;-><init>()V

    .line 494
    .local v2, "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    iput p2, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->status:I

    .line 495
    iput p3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->reason:I

    .line 496
    iput p4, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->serviceClass:I

    .line 497
    invoke-static {p5}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->toa:I

    .line 498
    invoke-static {p5}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->number:Ljava/lang/String;

    .line 499
    iput p6, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSeconds:I

    .line 500
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    .line 501
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    .line 503
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v4, 0x0

    invoke-interface {v3, p1, v2, v4}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setCallForwardInTimeSlot(ILvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;I)V

    .line 504
    .end local v2    # "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;
    goto :goto_96

    .line 505
    :cond_6c
    new-instance v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;

    invoke-direct {v2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;-><init>()V

    .line 507
    .local v2, "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;
    iput p2, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->status:I

    .line 508
    iput p3, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->reason:I

    .line 509
    iput p4, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->serviceClass:I

    .line 510
    invoke-static {p5}, Landroid/telephony/PhoneNumberUtils;->toaFromString(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->toa:I

    .line 511
    invoke-static {p5}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->number:Ljava/lang/String;

    .line 512
    iput p6, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSeconds:I

    .line 513
    invoke-static {v0}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    .line 514
    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    .line 516
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v3, p1, v2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setCallForwardInTimeSlot(ILvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;)V

    .line 519
    .end local v2    # "cfInfoEx":Lvendor/mediatek/hardware/mtkradioex/V3_0/CallForwardInfoEx;
    :goto_96
    return-void
.end method

.method public blacklist setCallIndication(IIIII)V
    .registers 21
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "callId"    # I
    .param p4, "seqNumber"    # I
    .param p5, "cause"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 203
    move-object v0, p0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    .line 204
    :cond_8
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 205
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v8, 0x0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-interface/range {v2 .. v8}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setCallIndication(IIIIII)V

    goto :goto_2e

    .line 207
    :cond_1f
    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v10, p1

    move/from16 v11, p2

    move/from16 v12, p3

    move/from16 v13, p4

    move/from16 v14, p5

    invoke-interface/range {v9 .. v14}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setCallIndication(IIIII)V

    .line 209
    :goto_2e
    return-void
.end method

.method public blacklist setCallSubAddress(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 218
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 219
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 220
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setCallSubAddress(IZI)V

    goto :goto_19

    .line 222
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setCallSubAddress(IZ)V

    .line 224
    :goto_19
    return-void
.end method

.method public blacklist setCallValidTimer(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "timer"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 289
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 290
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 291
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setCallValidTimer(III)V

    goto :goto_19

    .line 293
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setCallValidTimer(II)V

    .line 295
    :goto_19
    return-void
.end method

.method public blacklist setClip(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 529
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 530
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 531
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setClip(III)V

    goto :goto_19

    .line 533
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setClip(II)V

    .line 535
    :goto_19
    return-void
.end method

.method public blacklist setColp(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 545
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 546
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 547
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setColp(III)V

    goto :goto_19

    .line 549
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setColp(II)V

    .line 551
    :goto_19
    return-void
.end method

.method public blacklist setColr(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 561
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 562
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 563
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setColr(III)V

    goto :goto_19

    .line 565
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setColr(II)V

    .line 567
    :goto_19
    return-void
.end method

.method public blacklist setEccMode(ILjava/lang/String;III)V
    .registers 21
    .param p1, "serial"    # I
    .param p2, "number"    # Ljava/lang/String;
    .param p3, "enable"    # I
    .param p4, "airplaneMode"    # I
    .param p5, "imsReg"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 237
    move-object v0, p0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    .line 238
    :cond_8
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 239
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v8, 0x0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-interface/range {v2 .. v8}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setEccMode(ILjava/lang/String;IIII)V

    goto :goto_2e

    .line 241
    :cond_1f
    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v10, p1

    move-object/from16 v11, p2

    move/from16 v12, p3

    move/from16 v13, p4

    move/from16 v14, p5

    invoke-interface/range {v9 .. v14}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setEccMode(ILjava/lang/String;III)V

    .line 243
    :goto_2e
    return-void
.end method

.method public blacklist setEccNum(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "ecc_list_with_card"    # Ljava/lang/String;
    .param p3, "ecc_list_no_card"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 255
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 256
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 257
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setEccNum(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_19

    .line 259
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setEccNum(ILjava/lang/String;Ljava/lang/String;)V

    .line 261
    :goto_19
    return-void
.end method

.method public blacklist setGwsdMode(ILjava/util/ArrayList;)V
    .registers 7
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 270
    .local p2, "arrList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 271
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 272
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 273
    .local v0, "strMode":[Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    aput-object v2, v0, v1

    .line 274
    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 275
    const/4 v2, 0x2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    .line 276
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    invoke-interface {v2, p1, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setGwsdMode(I[Ljava/lang/String;I)V

    .line 277
    .end local v0    # "strMode":[Ljava/lang/String;
    goto :goto_36

    .line 278
    :cond_31
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setGwsdMode(ILjava/util/ArrayList;)V

    .line 280
    :goto_36
    return-void
.end method

.method public blacklist setIgnoreSameNumberInterval(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "interval"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 304
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 305
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 306
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setIgnoreSameNumberInterval(III)V

    goto :goto_19

    .line 308
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setIgnoreSameNumberInterval(II)V

    .line 310
    :goto_19
    return-void
.end method

.method public blacklist setKeepAliveByIpData(ILjava/lang/String;)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 334
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 335
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 336
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setKeepAliveByIpData(ILjava/lang/String;I)V

    goto :goto_19

    .line 338
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setKeepAliveByIpData(ILjava/lang/String;)V

    .line 340
    :goto_19
    return-void
.end method

.method public blacklist setKeepAliveByPDCPCtrlPDU(ILjava/lang/String;)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 319
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 320
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 321
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setKeepAliveByPDCPCtrlPDU(ILjava/lang/String;I)V

    goto :goto_19

    .line 323
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setKeepAliveByPDCPCtrlPDU(ILjava/lang/String;)V

    .line 325
    :goto_19
    return-void
.end method

.method public blacklist setSuppServProperty(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 581
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 582
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 583
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mVoiceProxyMtk:Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoice;->setSuppServProperty(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_19

    .line 585
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setSuppServProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 587
    :goto_19
    return-void
.end method
