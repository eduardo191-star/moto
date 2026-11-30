.class public Lcom/mediatek/internal/telephony/MtkRadioResponse;
.super Lcom/android/internal/telephony/RadioResponse;
.source "MtkRadioResponse.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioResp"


# instance fields
.field private blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/RIL;)V
    .registers 3
    .param p1, "ril"    # Lcom/android/internal/telephony/RIL;

    .line 68
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/RadioResponse;-><init>(Lcom/android/internal/telephony/RIL;)V

    .line 69
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 70
    return-void
.end method

.method private blacklist getSubId(I)I
    .registers 5
    .param p1, "phoneId"    # I

    .line 139
    const/4 v0, -0x1

    .line 140
    .local v0, "subId":I
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 141
    .local v1, "subIds":[I
    if-eqz v1, :cond_d

    array-length v2, v1

    if-lez v2, :cond_d

    .line 142
    const/4 v2, 0x0

    aget v0, v1, v2

    .line 144
    :cond_d
    return v0
.end method


# virtual methods
.method public blacklist conferenceResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 91
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 92
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 93
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RadioResponse;->conferenceResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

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

.method public blacklist explicitCallTransferResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 131
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 133
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 134
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 135
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RadioResponse;->explicitCallTransferResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 136
    return-void

    .line 134
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public blacklist getAvailableNetworksResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V
    .registers 11
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/radio/V1_0/RadioResponseInfo;",
            "Ljava/util/ArrayList<",
            "Landroid/hardware/radio/V1_0/OperatorInfo;",
            ">;)V"
        }
    .end annotation

    .line 151
    .local p2, "networkInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hardware/radio/V1_0/OperatorInfo;>;"
    const/4 v0, -0x1

    .line 152
    .local v0, "mLac":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    .line 153
    .local v1, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v1, :cond_1c

    .line 154
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v2

    .line 155
    .local v2, "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    iget-object v3, v2, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 156
    .local v3, "ss":Landroid/telephony/ServiceState;
    move-object v4, v2

    check-cast v4, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getLac()I

    move-result v0

    .line 158
    .end local v2    # "sst":Lcom/android/internal/telephony/ServiceStateTracker;
    .end local v3    # "ss":Landroid/telephony/ServiceState;
    :cond_1c
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1d
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_64

    .line 159
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v3, v3, Landroid/hardware/radio/V1_0/OperatorInfo;->operatorNumeric:Ljava/lang/String;

    .line 160
    .local v3, "mccmnc":Ljava/lang/String;
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, v6, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 161
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->getSubId(I)I

    move-result v6

    .line 160
    const/4 v7, 0x1

    invoke-virtual {v5, v6, v3, v7, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaLong:Ljava/lang/String;

    .line 163
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/radio/V1_0/OperatorInfo;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, v6, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 164
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->getSubId(I)I

    move-result v6

    .line 163
    const/4 v7, 0x0

    invoke-virtual {v5, v6, v3, v7, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorNameForPlmnList(ILjava/lang/String;ZI)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Landroid/hardware/radio/V1_0/OperatorInfo;->alphaShort:Ljava/lang/String;

    .line 158
    .end local v3    # "mccmnc":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 167
    .end local v2    # "i":I
    :cond_64
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/RadioResponse;->getAvailableNetworksResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 168
    return-void
.end method

.method public blacklist getPreferredNetworkTypeBitmapResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;
    .param p2, "halRadioAccessFamilyBitmap"    # I

    .line 174
    nop

    .line 175
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertHalNetworkTypeBitMask(I)I

    move-result v0

    .line 174
    invoke-static {v0}, Landroid/telephony/MtkRadioAccessFamily;->getNetworkTypeFromRaf(I)I

    move-result v0

    .line 176
    .local v0, "networkType":I
    invoke-super {p0, p1, v0}, Lcom/android/internal/telephony/RadioResponse;->getPreferredNetworkTypeResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;I)V

    .line 177
    return-void
.end method

.method public blacklist separateConnectionResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 119
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 120
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 121
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 122
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 123
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RadioResponse;->separateConnectionResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 124
    return-void

    .line 122
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public blacklist startDtmfResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 101
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->serial:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->handleDtmfQueueNext(I)V

    .line 102
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RadioResponse;->startDtmfResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 103
    return-void
.end method

.method public blacklist startNetworkScanResponse_1_5(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 8
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 181
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 182
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-nez v0, :cond_9

    .line 183
    return-void

    .line 185
    :cond_9
    const/4 v1, 0x0

    .line 186
    .local v1, "nsr":Lcom/android/internal/telephony/NetworkScanResult;
    iget v2, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->error:I

    if-nez v2, :cond_1c

    .line 187
    new-instance v2, Lcom/android/internal/telephony/NetworkScanResult;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-direct {v2, v5, v3, v4}, Lcom/android/internal/telephony/NetworkScanResult;-><init>(IILjava/util/List;)V

    move-object v1, v2

    .line 189
    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 191
    :cond_1c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/V1_0/RadioResponseInfo;Ljava/lang/Object;)V

    .line 192
    return-void
.end method

.method public blacklist stopDtmfResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 110
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget v1, p1, Landroid/hardware/radio/V1_0/RadioResponseInfo;->serial:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->handleDtmfQueueNext(I)V

    .line 111
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RadioResponse;->stopDtmfResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 112
    return-void
.end method

.method public blacklist switchWaitingOrHoldingAndActiveResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/V1_0/RadioResponseInfo;

    .line 77
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "clear mIsSendChldRequest"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    monitor-enter v0

    .line 79
    :try_start_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mDtmfReqQueue:Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL$DtmfQueueHandler;->resetSendChldRequest()V

    .line 80
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 81
    invoke-super {p0, p1}, Lcom/android/internal/telephony/RadioResponse;->switchWaitingOrHoldingAndActiveResponse(Landroid/hardware/radio/V1_0/RadioResponseInfo;)V

    .line 82
    return-void

    .line 80
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method
