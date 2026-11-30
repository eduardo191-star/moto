.class public Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;
.super Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse$Stub;
.source "MtkRadioExModemResponse.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 33
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemResponse$Stub;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 35
    return-void
.end method


# virtual methods
.method public blacklist acknowledgeRequest(I)V
    .registers 3
    .param p1, "serial"    # I

    .line 44
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processRequestAck(I)V

    .line 45
    return-void
.end method

.method public blacklist getEngineeringModeInfoResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # [Ljava/lang/String;

    .line 154
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStrings(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 156
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 160
    const-string v0, "2cdec96ea1c35ef811fd16a086f3b62c2811b3dd"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 165
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist modifyModemTypeResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "applyType"    # I

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 91
    return-void
.end method

.method public blacklist registerCellQltyReportResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 138
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 139
    return-void
.end method

.method public blacklist restartRILDResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 94
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 95
    return-void
.end method

.method public blacklist runGbaAuthenticationResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "resList"    # [Ljava/lang/String;

    .line 46
    return-void
.end method

.method public blacklist sendEmbmsAtCommandResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # Ljava/lang/String;

    .line 47
    return-void
.end method

.method public blacklist sendRequestRawResponse(Landroid/hardware/radio/RadioResponseInfo;[B)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # [B

    .line 50
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 52
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1c

    .line 53
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v1, :cond_17

    .line 54
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 56
    :cond_17
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 58
    :cond_1c
    return-void
.end method

.method public blacklist sendRequestStringsResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "data"    # [Ljava/lang/String;

    .line 61
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStrings(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public blacklist sendSarIndicatorResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 65
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 66
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1e

    .line 67
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 68
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 70
    :cond_18
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_25

    .line 72
    :cond_1e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "sendSarIndicatorResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 74
    :goto_25
    return-void
.end method

.method public blacklist sendWifiAssociatedResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 146
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 147
    return-void
.end method

.method public blacklist sendWifiEnabledResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 143
    return-void
.end method

.method public blacklist sendWifiIpAddressResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 150
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 151
    return-void
.end method

.method public blacklist setModemPowerResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 77
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 78
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1e

    .line 79
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 80
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 82
    :cond_18
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_25

    .line 84
    :cond_1e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "setModemPowerResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 86
    :goto_25
    return-void
.end method

.method public blacklist setTrmResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 98
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 99
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1d

    .line 100
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 101
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 103
    :cond_18
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 105
    :cond_1d
    return-void
.end method

.method public blacklist setTxPowerResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 109
    return-void
.end method

.method public blacklist setTxPowerStatusResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 112
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 113
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1e

    .line 114
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 115
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 117
    :cond_18
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    goto :goto_25

    .line 119
    :cond_1e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "setTxPowerStatusResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 121
    :goto_25
    return-void
.end method

.method public blacklist setVendorSettingResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 124
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 125
    return-void
.end method

.method public blacklist triggerModeSwitchByEccResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 128
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 129
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_18

    .line 130
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    const/4 v2, 0x0

    if-nez v1, :cond_13

    .line 131
    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, v2}, Lcom/android/internal/telephony/RadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 133
    :cond_13
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0, p1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 135
    :cond_18
    return-void
.end method
