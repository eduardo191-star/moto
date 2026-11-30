.class public Lcom/mediatek/internal/telephony/MtkVoiceResponse;
.super Lcom/android/internal/telephony/VoiceResponse;
.source "MtkVoiceResponse.java"


# instance fields
.field private blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 53
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/VoiceResponse;-><init>(Lcom/android/internal/telephony/RIL;)V

    .line 54
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 55
    return-void
.end method


# virtual methods
.method public blacklist conferenceResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 68
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 70
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 71
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 72
    invoke-super {p0, p1}, Lcom/android/internal/telephony/VoiceResponse;->conferenceResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 73
    return-void

    .line 71
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public blacklist explicitCallTransferResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 98
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 100
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 101
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 102
    invoke-super {p0, p1}, Lcom/android/internal/telephony/VoiceResponse;->explicitCallTransferResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 103
    return-void

    .line 101
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public blacklist separateConnectionResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 91
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 92
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 93
    invoke-super {p0, p1}, Lcom/android/internal/telephony/VoiceResponse;->separateConnectionResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 94
    return-void

    .line 92
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public blacklist startDtmfResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 77
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->serial:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->handleDtmfQueueNext(I)V

    .line 78
    invoke-super {p0, p1}, Lcom/android/internal/telephony/VoiceResponse;->startDtmfResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 79
    return-void
.end method

.method public blacklist stopDtmfResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 83
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->serial:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->handleDtmfQueueNext(I)V

    .line 84
    invoke-super {p0, p1}, Lcom/android/internal/telephony/VoiceResponse;->stopDtmfResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 85
    return-void
.end method

.method public blacklist switchWaitingOrHoldingAndActiveResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 59
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 60
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 61
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 62
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 63
    invoke-super {p0, p1}, Lcom/android/internal/telephony/VoiceResponse;->switchWaitingOrHoldingAndActiveResponse(Landroid/hardware/radio/RadioResponseInfo;)V

    .line 64
    return-void

    .line 62
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method
