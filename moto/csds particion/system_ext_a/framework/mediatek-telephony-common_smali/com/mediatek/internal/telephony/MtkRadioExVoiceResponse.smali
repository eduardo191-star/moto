.class public Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;
.super Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoiceResponse$Stub;
.source "MtkRadioExVoiceResponse.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 56
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoiceResponse$Stub;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 58
    return-void
.end method

.method private blacklist responseCallForwardInfoEx(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;)V
    .registers 14
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "callForwardInfoExs"    # [Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;

    .line 141
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 142
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_ad

    .line 143
    array-length v1, p2

    new-array v1, v1, [Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    .line 144
    .local v1, "ret":[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_d
    array-length v3, p2

    if-ge v2, v3, :cond_9a

    .line 145
    const/4 v3, 0x2

    new-array v4, v3, [J

    .line 146
    .local v4, "timeSlot":[J
    new-array v5, v3, [Ljava/lang/String;

    .line 148
    .local v5, "timeSlotStr":[Ljava/lang/String;
    new-instance v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    invoke-direct {v6}, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;-><init>()V

    aput-object v6, v1, v2

    .line 149
    aget-object v6, v1, v2

    aget-object v7, p2, v2

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->status:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->status:I

    .line 150
    aget-object v6, v1, v2

    aget-object v7, p2, v2

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->reason:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->reason:I

    .line 151
    aget-object v6, v1, v2

    aget-object v7, p2, v2

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->serviceClass:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->serviceClass:I

    .line 152
    aget-object v6, v1, v2

    aget-object v7, p2, v2

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->toa:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->toa:I

    .line 153
    aget-object v6, v1, v2

    aget-object v7, p2, v2

    iget-object v7, v7, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->number:Ljava/lang/String;

    iput-object v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->number:Ljava/lang/String;

    .line 154
    aget-object v6, v1, v2

    aget-object v7, p2, v2

    iget v7, v7, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSeconds:I

    iput v7, v6, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSeconds:I

    .line 155
    aget-object v6, p2, v2

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotBegin:Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    .line 156
    aget-object v6, p2, v2

    iget-object v6, v6, Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;->timeSlotEnd:Ljava/lang/String;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    .line 158
    aget-object v6, v5, v7

    if-eqz v6, :cond_91

    aget-object v6, v5, v8

    if-nez v6, :cond_63

    goto :goto_91

    .line 162
    :cond_63
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_64
    if-ge v6, v3, :cond_8c

    .line 163
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "HH:mm"

    invoke-direct {v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 164
    .local v7, "dateFormat":Ljava/text/SimpleDateFormat;
    const-string v8, "GMT+8"

    invoke-static {v8}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 166
    :try_start_76
    aget-object v8, v5, v6

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    .line 167
    .local v8, "date":Ljava/util/Date;
    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    aput-wide v9, v4, v6
    :try_end_82
    .catch Ljava/text/ParseException; {:try_start_76 .. :try_end_82} :catch_86

    .line 172
    .end local v8    # "date":Ljava/util/Date;
    nop

    .line 162
    .end local v7    # "dateFormat":Ljava/text/SimpleDateFormat;
    add-int/lit8 v6, v6, 0x1

    goto :goto_64

    .line 168
    .restart local v7    # "dateFormat":Ljava/text/SimpleDateFormat;
    :catch_86
    move-exception v3

    .line 169
    .local v3, "e":Ljava/text/ParseException;
    invoke-virtual {v3}, Ljava/text/ParseException;->printStackTrace()V

    .line 170
    const/4 v4, 0x0

    .line 171
    nop

    .line 174
    .end local v3    # "e":Ljava/text/ParseException;
    .end local v6    # "j":I
    .end local v7    # "dateFormat":Ljava/text/SimpleDateFormat;
    :cond_8c
    aget-object v3, v1, v2

    iput-object v4, v3, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSlot:[J

    goto :goto_96

    .line 159
    :cond_91
    :goto_91
    aget-object v3, v1, v2

    const/4 v6, 0x0

    iput-object v6, v3, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSlot:[J

    .line 144
    :goto_96
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_d

    .line 177
    .end local v2    # "i":I
    .end local v4    # "timeSlot":[J
    .end local v5    # "timeSlotStr":[Ljava/lang/String;
    :cond_9a
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_a8

    .line 178
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 180
    :cond_a8
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 182
    .end local v1    # "ret":[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    :cond_ad
    return-void
.end method


# virtual methods
.method public blacklist acknowledgeRequest(I)V
    .registers 3
    .param p1, "serial"    # I

    .line 67
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processRequestAck(I)V

    .line 68
    return-void
.end method

.method public blacklist getCallSubAddressResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "enable"    # I

    .line 99
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 101
    return-void
.end method

.method public blacklist getColpResponse(Landroid/hardware/radio/RadioResponseInfo;II)V
    .registers 7
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "n"    # I
    .param p3, "m"    # I

    .line 111
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2, p3}, [I

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 113
    return-void
.end method

.method public blacklist getColrResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "n"    # I

    .line 123
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 125
    return-void
.end method

.method public blacklist getEccNumResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 133
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 134
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 316
    const-string v0, "6fb707faf11116647ab6b8daa3ee47c2662abaa2"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 321
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist hangupAllResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 78
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 79
    return-void
.end method

.method public blacklist hangupWithReasonResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 90
    return-void
.end method

.method public blacklist queryCallForwardInTimeSlotStatusResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "callForwardInfoExs"    # [Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;

    .line 193
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->responseCallForwardInfoEx(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/voice/CallForwardInfoEx;)V

    .line 194
    return-void
.end method

.method public blacklist resetSuppServResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 196
    return-void
.end method

.method public blacklist sendCnapResponse(Landroid/hardware/radio/RadioResponseInfo;II)V
    .registers 7
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "n"    # I
    .param p3, "m"    # I

    .line 206
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 208
    return-void
.end method

.method public blacklist setCallForwardInTimeSlotResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 216
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 217
    return-void
.end method

.method public blacklist setCallIndicationResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 226
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 227
    return-void
.end method

.method public blacklist setCallSubAddressResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 235
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 236
    return-void
.end method

.method public blacklist setCallValidTimerResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 289
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 290
    return-void
.end method

.method public blacklist setClipResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 244
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 245
    return-void
.end method

.method public blacklist setColpResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 253
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 254
    return-void
.end method

.method public blacklist setColrResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 262
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 263
    return-void
.end method

.method public blacklist setEccModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 271
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 272
    return-void
.end method

.method public blacklist setEccNumResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 280
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 281
    return-void
.end method

.method public blacklist setGwsdModeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 285
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 286
    return-void
.end method

.method public blacklist setIgnoreSameNumberIntervalResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 293
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 294
    return-void
.end method

.method public blacklist setKeepAliveByIpDataResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 297
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 298
    return-void
.end method

.method public blacklist setKeepAliveByPDCPCtrlPDUResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 301
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 302
    return-void
.end method

.method public blacklist setSuppServPropertyResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 311
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x6

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 312
    return-void
.end method
