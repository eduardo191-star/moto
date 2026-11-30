.class public Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;
.super Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;
.source "MtkRadioExMessagingResponse.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 36
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingResponse$Stub;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 38
    return-void
.end method


# virtual methods
.method public blacklist acknowledgeRequest(I)V
    .registers 3
    .param p1, "serial"    # I

    .line 47
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processRequestAck(I)V

    .line 48
    return-void
.end method

.method public blacklist exitSCBMResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 125
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 127
    return-void
.end method

.method public blacklist getGsmBroadcastActivationRsp(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "active"    # I

    .line 51
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 53
    return-void
.end method

.method public blacklist getGsmBroadcastLangsResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "langs"    # Ljava/lang/String;

    .line 55
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 57
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 131
    const-string v0, "93a2d5af4d82e246ed35f8afe17083da08ba1147"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 136
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getSmsMemStatusResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;)V
    .registers 9
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "param"    # Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;

    .line 60
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 62
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_3f

    .line 63
    const/4 v1, 0x0

    .line 64
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_3a

    .line 65
    new-instance v2, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;->used:I

    iget v4, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;->total:I

    invoke-direct {v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;-><init>(II)V

    .line 67
    .local v2, "status":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "responseSmsMemStatus: from AIDL: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 68
    move-object v1, v2

    .line 69
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v3, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v3, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 71
    .end local v2    # "status":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    :cond_3a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 73
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_3f
    return-void
.end method

.method public blacklist getSmsParametersResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;)V
    .registers 10
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "param"    # Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;

    .line 76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 78
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_43

    .line 79
    const/4 v1, 0x0

    .line 80
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_3e

    .line 81
    new-instance v2, Lmediatek/telephony/MtkSmsParameters;

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->format:I

    iget v4, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->vp:I

    iget v5, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->pid:I

    iget v6, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsParams;->dcs:I

    invoke-direct {v2, v3, v4, v5, v6}, Lmediatek/telephony/MtkSmsParameters;-><init>(IIII)V

    .line 83
    .local v2, "smsp":Lmediatek/telephony/MtkSmsParameters;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "responseSmsParams: from HIDL: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 84
    move-object v1, v2

    .line 85
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v3, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v3, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 87
    .end local v2    # "smsp":Lmediatek/telephony/MtkSmsParameters;
    :cond_3e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 89
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_43
    return-void
.end method

.method public blacklist getSmsRuimMemoryStatusResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;)V
    .registers 8
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "memStatus"    # Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;

    .line 92
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 94
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_27

    .line 95
    const/4 v1, 0x0

    .line 96
    .local v1, "ret":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_22

    .line 97
    new-instance v2, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;->used:I

    iget v4, p2, Lvendor/mediatek/hardware/mtkradioex/messaging/SmsMemStatus;->total:I

    invoke-direct {v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;-><init>(II)V

    move-object v1, v2

    .line 98
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 100
    :cond_22
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 102
    .end local v1    # "ret":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    :cond_27
    return-void
.end method

.method public blacklist removeCbMsgResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 105
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 107
    return-void
.end method

.method public blacklist setEtwsResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 110
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 112
    return-void
.end method

.method public blacklist setGsmBroadcastLangsResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 115
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 117
    return-void
.end method

.method public blacklist setSmsParametersResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 120
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 122
    return-void
.end method
