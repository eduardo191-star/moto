.class public Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;
.super Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;
.source "MtkRadioExDataResponse.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 32
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 34
    return-void
.end method


# virtual methods
.method public blacklist acknowledgeRequest(I)V
    .registers 3
    .param p1, "serial"    # I

    .line 43
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processRequestAck(I)V

    .line 44
    return-void
.end method

.method public blacklist dataConnectionAttachResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 47
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 48
    return-void
.end method

.method public blacklist dataConnectionDetachResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 51
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 52
    return-void
.end method

.method public blacklist enableDsdaIndicationResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 55
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 56
    return-void
.end method

.method public blacklist getDsdaStatusResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "mode"    # I

    .line 59
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 60
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 91
    const-string v0, "0f9b0198bf345f123790d9c279bde6bd25a2a227"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 96
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist resetAllConnectionsResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 63
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 64
    return-void
.end method

.method public blacklist resetMdDataRetryCountResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 67
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 68
    return-void
.end method

.method public blacklist setupDataCallResponseSlice(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "setupDataCallResult"    # Lvendor/mediatek/hardware/mtkradioex/data/SetupDataCallResultSlice;

    .line 76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "setupDataCallSlice response, you want this? add more codes."

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 87
    return-void
.end method
