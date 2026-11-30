.class public Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;
.super Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoiceIndication$Stub;
.source "MtkRadioExVoiceIndication.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 58
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/voice/IMtkRadioExVoiceIndication$Stub;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 60
    return-void
.end method


# virtual methods
.method public blacklist callAdditionalInfoInd(II[Ljava/lang/String;)V
    .registers 8
    .param p1, "type"    # I
    .param p2, "ciType"    # I
    .param p3, "info"    # [Ljava/lang/String;

    .line 64
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 66
    array-length v0, p3

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 67
    .local v0, "notification":[Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 68
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_13
    array-length v2, p3

    if-ge v1, v2, :cond_1f

    .line 69
    add-int/lit8 v2, v1, 0x1

    aget-object v3, p3, v1

    aput-object v3, v0, v2

    .line 68
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 73
    .end local v1    # "i":I
    :cond_1f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc36

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 77
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallAdditionalInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_39

    .line 78
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallAdditionalInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 79
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 81
    :cond_39
    return-void
.end method

.method public blacklist cdmaCallAccepted(I)V
    .registers 2
    .param p1, "type"    # I

    .line 85
    return-void
.end method

.method public blacklist cfuStatusNotify(ILvendor/mediatek/hardware/mtkradioex/voice/CfuStatusNotification;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "cfuStatus"    # Lvendor/mediatek/hardware/mtkradioex/voice/CfuStatusNotification;

    .line 90
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 92
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 93
    .local v0, "notification":[I
    const/4 v1, 0x0

    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CfuStatusNotification;->status:I

    aput v2, v0, v1

    .line 94
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CfuStatusNotification;->lineId:I

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 97
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xbfe

    invoke-virtual {v1, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 100
    aget v1, v0, v2

    if-ne v1, v2, :cond_22

    .line 101
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCfuReturnValue:Ljava/lang/Object;

    .line 105
    :cond_22
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallForwardingInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_3d

    aget v1, v0, v2

    if-ne v1, v2, :cond_3d

    .line 107
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallForwardingInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 108
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 110
    :cond_3d
    return-void
.end method

.method public blacklist cipherIndication(ILvendor/mediatek/hardware/mtkradioex/voice/CipherNotification;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "cipherNotify"    # Lvendor/mediatek/hardware/mtkradioex/voice/CipherNotification;

    .line 114
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 116
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    .line 117
    .local v0, "notification":[Ljava/lang/String;
    const/4 v1, 0x0

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CipherNotification;->simCipherStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 118
    const/4 v1, 0x1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CipherNotification;->sessionStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 119
    const/4 v1, 0x2

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CipherNotification;->csStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 120
    const/4 v1, 0x3

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CipherNotification;->psStatus:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 123
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbd0

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 126
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_37

    .line 127
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 128
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 131
    :cond_37
    return-void
.end method

.method public blacklist confSRVCC(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "callIds"    # [I

    .line 135
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 138
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc00

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 140
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mEconfSrvccRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 141
    return-void
.end method

.method public blacklist crssIndication(ILvendor/mediatek/hardware/mtkradioex/voice/CrssNotification;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "crssNotify"    # Lvendor/mediatek/hardware/mtkradioex/voice/CrssNotification;

    .line 145
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 147
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;-><init>()V

    .line 148
    .local v0, "notification":Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CrssNotification;->code:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->code:I

    .line 149
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CrssNotification;->type:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->type:I

    .line 150
    iget-object v1, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CrssNotification;->alphaid:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->alphaid:Ljava/lang/String;

    .line 151
    iget-object v1, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CrssNotification;->number:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->number:Ljava/lang/String;

    .line 152
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/voice/CrssNotification;->cli_validity:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->cli_validity:I

    .line 155
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbd1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 158
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallRelatedSuppSvcRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v1, :cond_39

    .line 159
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mCallRelatedSuppSvcRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 160
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 163
    :cond_39
    return-void
.end method

.method public blacklist eccNumIndication(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "eccListWithCard"    # Ljava/lang/String;
    .param p3, "eccListMoCard"    # Ljava/lang/String;

    .line 167
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 213
    const-string v0, "6fb707faf11116647ab6b8daa3ee47c2662abaa2"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 218
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist incomingCallIndication(ILvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "inCallNotify"    # Lvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;

    .line 171
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 173
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    .line 174
    .local v0, "notification":[Ljava/lang/String;
    const/4 v1, 0x0

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;->callId:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 175
    const/4 v1, 0x1

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;->number:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 176
    const/4 v1, 0x2

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;->type:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 177
    const/4 v1, 0x3

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;->callMode:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 178
    const/4 v1, 0x4

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;->seqNo:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 179
    const/4 v1, 0x5

    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/voice/IncomingCallNotification;->redirectNumber:Ljava/lang/String;

    aput-object v2, v0, v1

    .line 182
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbc7

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 184
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mIncomingCallIndicationRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v1, :cond_41

    .line 185
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mIncomingCallIndicationRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 186
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 189
    :cond_41
    return-void
.end method

.method public blacklist suppSvcNotifyEx(ILandroid/hardware/radio/network/SuppSvcNotification;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "suppSvc"    # Landroid/hardware/radio/network/SuppSvcNotification;

    .line 193
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 195
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;-><init>()V

    .line 196
    .local v0, "notification":Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;
    iget-boolean v1, p2, Landroid/hardware/radio/network/SuppSvcNotification;->isMT:Z

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->notificationType:I

    .line 197
    iget v1, p2, Landroid/hardware/radio/network/SuppSvcNotification;->code:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->code:I

    .line 198
    iget v1, p2, Landroid/hardware/radio/network/SuppSvcNotification;->index:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->index:I

    .line 199
    iget v1, p2, Landroid/hardware/radio/network/SuppSvcNotification;->type:I

    iput v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->type:I

    .line 200
    iget-object v1, p2, Landroid/hardware/radio/network/SuppSvcNotification;->number:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->number:Ljava/lang/String;

    .line 203
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xbd2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 206
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSsnExRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v1, :cond_39

    .line 207
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExVoiceIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSsnExRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 209
    :cond_39
    return-void
.end method
