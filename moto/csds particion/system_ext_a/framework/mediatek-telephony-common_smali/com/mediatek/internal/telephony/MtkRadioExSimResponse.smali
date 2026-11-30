.class public Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;
.super Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;
.source "MtkRadioExSimResponse.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 46
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimResponse$Stub;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 48
    return-void
.end method

.method private blacklist responseGetPhbMemStorage(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "phbMemStorage"    # Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 144
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_30

    .line 145
    new-instance v1, Lcom/mediatek/internal/telephony/phb/PBMemStorage;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;-><init>()V

    .line 146
    .local v1, "ret":Lcom/mediatek/internal/telephony/phb/PBMemStorage;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_2b

    .line 147
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;->storage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;->setStorage(Ljava/lang/String;)V

    .line 148
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;->used:I

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;->setUsed(I)V

    .line 149
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;->total:I

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/PBMemStorage;->setTotal(I)V

    .line 150
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 152
    :cond_2b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 154
    .end local v1    # "ret":Lcom/mediatek/internal/telephony/phb/PBMemStorage;
    :cond_30
    return-void
.end method

.method private blacklist responsePhbEntries(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;)V
    .registers 8
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "phbEntry"    # [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    .line 213
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 215
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_56

    .line 216
    const/4 v1, 0x0

    .line 217
    .local v1, "ret":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_51

    .line 218
    array-length v2, p2

    new-array v1, v2, [Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 219
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_12
    array-length v3, p2

    if-ge v2, v3, :cond_47

    .line 220
    new-instance v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;

    invoke-direct {v3}, Lcom/mediatek/internal/telephony/phb/PhbEntry;-><init>()V

    aput-object v3, v1, v2

    .line 221
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->type:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->type:I

    .line 222
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->index:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    .line 223
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->number:Ljava/lang/String;

    iput-object v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    .line 224
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->ton:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    .line 225
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->alphaId:Ljava/lang/String;

    iput-object v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    .line 219
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 227
    .end local v2    # "i":I
    :cond_47
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 229
    :cond_51
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 231
    .end local v1    # "ret":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    :cond_56
    return-void
.end method

.method private blacklist responseReadPhbEntryExt(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;)V
    .registers 8
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "phbEntryExts"    # [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;

    .line 240
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 242
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_88

    .line 243
    const/4 v1, 0x0

    .line 244
    .local v1, "ret":[Lcom/mediatek/internal/telephony/phb/PBEntry;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_83

    .line 245
    array-length v2, p2

    new-array v1, v2, [Lcom/mediatek/internal/telephony/phb/PBEntry;

    .line 246
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_12
    array-length v3, p2

    if-ge v2, v3, :cond_79

    .line 247
    new-instance v3, Lcom/mediatek/internal/telephony/phb/PBEntry;

    invoke-direct {v3}, Lcom/mediatek/internal/telephony/phb/PBEntry;-><init>()V

    aput-object v3, v1, v2

    .line 248
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->type:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setIndex1(I)V

    .line 249
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->number:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setNumber(Ljava/lang/String;)V

    .line 250
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->type:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setType(I)V

    .line 251
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setText(Ljava/lang/String;)V

    .line 252
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->hidden:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setHidden(I)V

    .line 253
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->group:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setGroup(Ljava/lang/String;)V

    .line 254
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->adnumber:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setAdnumber(Ljava/lang/String;)V

    .line 255
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->adtype:I

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setAdtype(I)V

    .line 256
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->secondtext:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setSecondtext(Ljava/lang/String;)V

    .line 257
    aget-object v3, v1, v2

    aget-object v4, p2, v2

    iget-object v4, v4, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->email:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/PBEntry;->setEmail(Ljava/lang/String;)V

    .line 246
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 259
    .end local v2    # "i":I
    :cond_79
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 261
    :cond_83
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 263
    .end local v1    # "ret":[Lcom/mediatek/internal/telephony/phb/PBEntry;
    :cond_88
    return-void
.end method


# virtual methods
.method public blacklist acknowledgeRequest(I)V
    .registers 3
    .param p1, "serial"    # I

    .line 57
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processRequestAck(I)V

    .line 58
    return-void
.end method

.method public blacklist activateUiccCardRsp(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "simPowerOnOffResponse"    # I

    .line 93
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 94
    return-void
.end method

.method public blacklist deactivateUiccCardRsp(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "simPowerOnOffResponse"    # I

    .line 101
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 102
    return-void
.end method

.method public blacklist deleteUPBEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 105
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 106
    return-void
.end method

.method public blacklist editUPBEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 109
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 110
    return-void
.end method

.method public blacklist getATRResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "response"    # Ljava/lang/String;

    .line 117
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 118
    return-void
.end method

.method public blacklist getCurrentUiccCardProvisioningStatusRsp(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "simPowerOnOffStatus"    # I

    .line 125
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 126
    return-void
.end method

.method public blacklist getIccidResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "iccid"    # Ljava/lang/String;

    .line 86
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 87
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 398
    const-string v0, "dd10c80aa3478fddc0a46cab8597191943a29052"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 403
    const/4 v0, 0x2

    return v0
.end method

.method public blacklist getPhoneBookMemStorageResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "phbMemStorage"    # Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;

    .line 158
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->responseGetPhbMemStorage(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/PhbMemStorageResponse;)V

    .line 159
    return-void
.end method

.method public blacklist getPhoneBookStringsLengthResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "stringLengthInfo"    # [I

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 163
    .local v0, "stringLength":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p2

    if-ge v1, v2, :cond_15

    .line 164
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 166
    .end local v1    # "i":I
    :cond_15
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v1, v2, p1, v0}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 168
    return-void
.end method

.method public blacklist getSimTypeInfoResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "simTypeInfo"    # Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;

    .line 66
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 68
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_30

    .line 69
    new-instance v1, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;-><init>()V

    .line 70
    .local v1, "simTypeInfoExt":Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_2b

    .line 71
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->support:I

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->setSupport(I)V

    .line 72
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->simType:I

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->setCurrentType(I)V

    .line 73
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->source:I

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->setSource(I)V

    .line 74
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 76
    :cond_2b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 78
    .end local v1    # "simTypeInfoExt":Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
    :cond_30
    return-void
.end method

.method public blacklist handleStkCallSetupRequestFromSimWithResCodeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 136
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 137
    return-void
.end method

.method public blacklist queryNetworkLockResponse(Landroid/hardware/radio/RadioResponseInfo;IIIIIII)V
    .registers 12
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "catagory"    # I
    .param p3, "state"    # I
    .param p4, "retry_cnt"    # I
    .param p5, "autolock_cnt"    # I
    .param p6, "num_set"    # I
    .param p7, "total_set"    # I
    .param p8, "key_state"    # I

    .line 172
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array/range {p2 .. p8}, [I

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 175
    return-void
.end method

.method public blacklist queryPhbStorageInfoResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "storageInfo"    # [I

    .line 183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 184
    .local v0, "storInfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p2

    if-ge v1, v2, :cond_15

    .line 185
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 184
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 187
    .end local v1    # "i":I
    :cond_15
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v1, v2, p1, v0}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 189
    return-void
.end method

.method public blacklist queryUPBAvailableResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "upbAvailable"    # [I

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 193
    .local v0, "upb":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p2

    if-ge v1, v2, :cond_15

    .line 194
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 196
    .end local v1    # "i":I
    :cond_15
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v1, v2, p1, v0}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 198
    return-void
.end method

.method public blacklist queryUPBCapabilityResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "upbCapability"    # [I

    .line 202
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 203
    .local v0, "capability":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p2

    if-ge v1, v2, :cond_15

    .line 204
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 206
    .end local v1    # "i":I
    :cond_15
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v1, v2, p1, v0}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 208
    return-void
.end method

.method public blacklist readPhbEntryResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "phbEntries"    # [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    .line 235
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->responsePhbEntries(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;)V

    .line 236
    return-void
.end method

.method public blacklist readPhoneBookEntryExtResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "phbEntryExts"    # [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;

    .line 267
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->responseReadPhbEntryExt(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;)V

    .line 268
    return-void
.end method

.method public blacklist readUPBAasListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "aasList"    # [Ljava/lang/String;

    .line 271
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStrings(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 274
    return-void
.end method

.method public blacklist readUPBAnrEntryResponse(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;)V
    .registers 3
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "anrs"    # [Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    .line 277
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->responsePhbEntries(Landroid/hardware/radio/RadioResponseInfo;[Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;)V

    .line 278
    return-void
.end method

.method public blacklist readUPBEmailEntryResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "email"    # Ljava/lang/String;

    .line 281
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 282
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_1e

    .line 283
    iget v1, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v1, :cond_17

    .line 284
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v1, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 286
    :cond_17
    const-string v1, "xxx@email.com"

    .line 287
    .local v1, "str":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 289
    .end local v1    # "str":Ljava/lang/String;
    :cond_1e
    return-void
.end method

.method public blacklist readUPBGasListResponse(Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V
    .registers 5
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "gasList"    # [Ljava/lang/String;

    .line 292
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseStrings(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[Ljava/lang/String;)V

    .line 294
    return-void
.end method

.method public blacklist readUPBGrpEntryResponse(Landroid/hardware/radio/RadioResponseInfo;[I)V
    .registers 6
    .param p1, "responseInfo"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "grpEntries"    # [I

    .line 297
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 298
    .local v0, "grp":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    array-length v2, p2

    if-ge v1, v2, :cond_15

    .line 299
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 298
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 301
    .end local v1    # "i":I
    :cond_15
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v1, v2, p1, v0}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseIntArrayList(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/util/ArrayList;)V

    .line 303
    return-void
.end method

.method public blacklist readUPBSneEntryResponse(Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V
    .registers 5
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "sne"    # Ljava/lang/String;

    .line 306
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1, p2}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseString(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/String;)V

    .line 308
    return-void
.end method

.method public blacklist sendRsuRequestResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;)V
    .registers 7
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "rsuInfo"    # Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;

    .line 311
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 312
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_58

    .line 313
    new-instance v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;-><init>()V

    .line 314
    .local v1, "rrs":Lcom/mediatek/internal/telephony/rsu/RsuResponseData;
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->opId:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->opId:I

    .line 315
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->requestId:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->requestId:I

    .line 316
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->errCode:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->errCode:I

    .line 317
    iget-wide v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->time:J

    iput-wide v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->time:J

    .line 318
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->version:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->version:I

    .line 319
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->status:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->status:I

    .line 320
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt1:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveInt1:I

    .line 321
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt2:I

    iput v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveInt2:I

    .line 322
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->data:Ljava/lang/String;

    const-string v3, ""

    if-nez v2, :cond_36

    move-object v2, v3

    goto :goto_38

    :cond_36
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->data:Ljava/lang/String;

    :goto_38
    iput-object v2, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->data:Ljava/lang/String;

    .line 323
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveString1:Ljava/lang/String;

    if-nez v2, :cond_3f

    goto :goto_41

    :cond_3f
    iget-object v3, p2, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveString1:Ljava/lang/String;

    :goto_41
    iput-object v3, v1, Lcom/mediatek/internal/telephony/rsu/RsuResponseData;->reserveString1:Ljava/lang/String;

    .line 325
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_52

    .line 326
    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 327
    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 329
    :cond_52
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 330
    .end local v1    # "rrs":Lcom/mediatek/internal/telephony/rsu/RsuResponseData;
    goto :goto_5f

    .line 331
    :cond_58
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v2, "sendRsuRequestResponse, rr is null"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 333
    :goto_5f
    return-void
.end method

.method public blacklist setNetworkLockResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 178
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 180
    return-void
.end method

.method public blacklist setPhoneBookMemStorageResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 359
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 360
    return-void
.end method

.method public blacklist setPhonebookReadyResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 363
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 364
    return-void
.end method

.method public blacklist setSimPowerResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 370
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 371
    return-void
.end method

.method public blacklist supplyDepersonalizationResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "remainingRetries"    # I

    .line 386
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 388
    return-void
.end method

.method public blacklist supplyDeviceNetworkDepersonalizationResponse(Landroid/hardware/radio/RadioResponseInfo;I)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "remainingRetries"    # I

    .line 392
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    filled-new-array {p2}, [I

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseInts(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;[I)V

    .line 394
    return-void
.end method

.method public blacklist switchSimTypeResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 62
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 63
    return-void
.end method

.method public blacklist vsimNotificationResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "event"    # Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;

    .line 340
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponse(ILandroid/hardware/radio/RadioResponseInfo;)Lcom/android/internal/telephony/RILRequest;

    move-result-object v0

    .line 341
    .local v0, "rr":Lcom/android/internal/telephony/RILRequest;
    if-eqz v0, :cond_23

    .line 342
    const/4 v1, 0x0

    .line 343
    .local v1, "ret":Ljava/lang/Object;
    iget v2, p1, Landroid/hardware/radio/RadioResponseInfo;->error:I

    if-nez v2, :cond_1e

    .line 344
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/VsimEvent;->transactionId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 345
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    iget-object v2, v0, Lcom/android/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->sendMessageResponse(Landroid/os/Message;Ljava/lang/Object;)V

    .line 347
    :cond_1e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->processResponseDone(Lcom/android/internal/telephony/RILRequest;Landroid/hardware/radio/RadioResponseInfo;Ljava/lang/Object;)V

    .line 350
    .end local v1    # "ret":Ljava/lang/Object;
    :cond_23
    return-void
.end method

.method public blacklist vsimOperationResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 355
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 356
    return-void
.end method

.method public blacklist writePhbEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 374
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 375
    return-void
.end method

.method public blacklist writePhoneBookEntryExtResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 378
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 379
    return-void
.end method

.method public blacklist writeUPBGrpEntryResponse(Landroid/hardware/radio/RadioResponseInfo;)V
    .registers 4
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;

    .line 382
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioResponse()Lcom/mediatek/internal/telephony/MtkRadioResponse;

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimResponse;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRadioResponse;->responseVoid(ILcom/android/internal/telephony/RIL;Landroid/hardware/radio/RadioResponseInfo;)V

    .line 383
    return-void
.end method
