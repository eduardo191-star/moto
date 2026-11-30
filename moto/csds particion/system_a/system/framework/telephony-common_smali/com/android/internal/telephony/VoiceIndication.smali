.class public Lcom/android/internal/telephony/VoiceIndication;
.super Landroid/hardware/radio/voice/IRadioVoiceIndication$Stub;
.source "VoiceIndication.java"


# instance fields
.field private final blacklist mRil:Lcom/android/internal/telephony/RIL;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/RIL;)V
    .registers 2

    .line 54
    invoke-direct {p0}, Landroid/hardware/radio/voice/IRadioVoiceIndication$Stub;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    return-void
.end method


# virtual methods
.method public blacklist callRing(IZLandroid/hardware/radio/voice/CdmaSignalInfoRecord;)V
    .registers 8

    .line 68
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    const/4 p1, 0x0

    if-nez p2, :cond_2a

    .line 76
    iget-boolean p2, p3, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->isPresent:Z

    int-to-char p2, p2

    .line 77
    iget-byte v0, p3, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->signalType:B

    int-to-char v0, v0

    .line 78
    iget-byte v1, p3, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->alertPitch:B

    int-to-char v1, v1

    .line 79
    iget-byte p3, p3, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->signal:B

    int-to-char p3, p3

    const/4 v2, 0x4

    new-array v2, v2, [C

    const/4 v3, 0x0

    aput-char p2, v2, v3

    const/4 p2, 0x1

    aput-char v0, v2, p2

    const/4 p2, 0x2

    aput-char v1, v2, p2

    const/4 p2, 0x3

    aput-char p3, v2, p2

    .line 80
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p2, v2}, Lcom/android/internal/telephony/RIL;->writeMetricsCallRing([C)V

    goto :goto_2b

    :cond_2a
    move-object v2, p1

    .line 83
    :goto_2b
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p2}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p2

    if-eqz p2, :cond_3a

    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 p3, 0x3fa

    invoke-virtual {p2, p3, v2}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 85
    :cond_3a
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mRingRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz p0, :cond_48

    .line 86
    new-instance p2, Landroid/os/AsyncResult;

    invoke-direct {p2, p1, v2, p1}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    :cond_48
    return-void
.end method

.method public blacklist callStateChanged(I)V
    .registers 4

    .line 95
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 97
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x3e9

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/RIL;->unsljLog(I)V

    .line 99
    :cond_15
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mCallStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    return-void
.end method

.method public blacklist cdmaCallWaiting(ILandroid/hardware/radio/voice/CdmaCallWaiting;)V
    .registers 5

    .line 109
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 113
    new-instance p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;

    invoke-direct {p1}, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;-><init>()V

    .line 114
    iget-object v0, p2, Landroid/hardware/radio/voice/CdmaCallWaiting;->number:Ljava/lang/String;

    iput-object v0, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->number:Ljava/lang/String;

    .line 115
    iget v0, p2, Landroid/hardware/radio/voice/CdmaCallWaiting;->numberPresentation:I

    invoke-static {v0}, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->presentationFromCLIP(I)I

    move-result v0

    iput v0, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->numberPresentation:I

    .line 117
    iget-object v1, p2, Landroid/hardware/radio/voice/CdmaCallWaiting;->name:Ljava/lang/String;

    iput-object v1, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->name:Ljava/lang/String;

    .line 118
    iput v0, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->namePresentation:I

    .line 119
    iget-object v0, p2, Landroid/hardware/radio/voice/CdmaCallWaiting;->signalInfoRecord:Landroid/hardware/radio/voice/CdmaSignalInfoRecord;

    iget-boolean v1, v0, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->isPresent:Z

    iput v1, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->isPresent:I

    .line 120
    iget-byte v1, v0, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->signalType:B

    iput v1, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->signalType:I

    .line 121
    iget-byte v1, v0, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->alertPitch:B

    iput v1, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->alertPitch:I

    .line 122
    iget-byte v0, v0, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->signal:B

    iput v0, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->signal:I

    .line 123
    iget v0, p2, Landroid/hardware/radio/voice/CdmaCallWaiting;->numberType:I

    iput v0, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->numberType:I

    .line 124
    iget p2, p2, Landroid/hardware/radio/voice/CdmaCallWaiting;->numberPlan:I

    iput p2, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->numberPlan:I

    .line 126
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p2}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p2

    if-eqz p2, :cond_46

    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x401

    invoke-virtual {p2, v0, p1}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 128
    :cond_46
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mCallWaitingInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance p2, Landroid/os/AsyncResult;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p1, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    return-void
.end method

.method public blacklist cdmaInfoRec(I[Landroid/hardware/radio/voice/CdmaInformationRecord;)V
    .registers 13

    .line 139
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    const/4 p1, 0x0

    move v0, p1

    .line 141
    :goto_8
    array-length v1, p2

    if-ge v0, v1, :cond_e6

    .line 142
    aget-object v1, p2, v0

    .line 143
    iget v3, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->name:I

    packed-switch v3, :pswitch_data_e8

    .line 221
    :pswitch_12
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "RIL_UNSOL_CDMA_INFO_REC: unsupported record. Got "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-static {v3}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;->idToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 212
    :pswitch_32
    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->audioCtrl:[Landroid/hardware/radio/voice/CdmaT53AudioControlInfoRecord;

    aget-object v1, v1, p1

    .line 213
    new-instance v2, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaT53AudioControlInfoRec;

    iget-byte v3, v1, Landroid/hardware/radio/voice/CdmaT53AudioControlInfoRecord;->upLink:B

    iget-byte v1, v1, Landroid/hardware/radio/voice/CdmaT53AudioControlInfoRecord;->downLink:B

    invoke-direct {v2, v3, v1}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaT53AudioControlInfoRec;-><init>(II)V

    .line 217
    new-instance v1, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;-><init>(Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaT53AudioControlInfoRec;)V

    goto/16 :goto_ce

    .line 205
    :pswitch_46
    new-instance v2, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaT53ClirInfoRec;

    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->clir:[Landroid/hardware/radio/voice/CdmaT53ClirInfoRecord;

    aget-object v1, v1, p1

    iget-byte v1, v1, Landroid/hardware/radio/voice/CdmaT53ClirInfoRecord;->cause:B

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaT53ClirInfoRec;-><init>(I)V

    .line 207
    new-instance v1, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;-><init>(Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaT53ClirInfoRec;)V

    goto/16 :goto_ce

    .line 193
    :pswitch_58
    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->lineCtrl:[Landroid/hardware/radio/voice/CdmaLineControlInfoRecord;

    aget-object v1, v1, p1

    .line 195
    new-instance v2, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaLineControlInfoRec;

    iget-byte v3, v1, Landroid/hardware/radio/voice/CdmaLineControlInfoRecord;->lineCtrlPolarityIncluded:B

    iget-byte v4, v1, Landroid/hardware/radio/voice/CdmaLineControlInfoRecord;->lineCtrlToggle:B

    iget-byte v5, v1, Landroid/hardware/radio/voice/CdmaLineControlInfoRecord;->lineCtrlReverse:B

    iget-byte v1, v1, Landroid/hardware/radio/voice/CdmaLineControlInfoRecord;->lineCtrlPowerDenial:B

    invoke-direct {v2, v3, v4, v5, v1}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaLineControlInfoRec;-><init>(IIII)V

    .line 201
    new-instance v1, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;-><init>(Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaLineControlInfoRec;)V

    goto :goto_ce

    .line 178
    :pswitch_6f
    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->redir:[Landroid/hardware/radio/voice/CdmaRedirectingNumberInfoRecord;

    aget-object v1, v1, p1

    .line 180
    new-instance v9, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaRedirectingNumberInfoRec;

    iget-object v2, v1, Landroid/hardware/radio/voice/CdmaRedirectingNumberInfoRecord;->redirectingNumber:Landroid/hardware/radio/voice/CdmaNumberInfoRecord;

    iget-object v3, v2, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->number:Ljava/lang/String;

    iget-byte v4, v2, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->numberType:B

    iget-byte v5, v2, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->numberPlan:B

    iget-byte v6, v2, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->pi:B

    iget-byte v7, v2, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->si:B

    iget v8, v1, Landroid/hardware/radio/voice/CdmaRedirectingNumberInfoRecord;->redirectingReason:I

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaRedirectingNumberInfoRec;-><init>(Ljava/lang/String;IIIII)V

    .line 188
    new-instance v1, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;

    invoke-direct {v1, v9}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;-><init>(Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaRedirectingNumberInfoRec;)V

    goto :goto_ce

    .line 167
    :pswitch_8d
    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->signal:[Landroid/hardware/radio/voice/CdmaSignalInfoRecord;

    aget-object v1, v1, p1

    .line 169
    new-instance v2, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaSignalInfoRec;

    .line 171
    iget-boolean v3, v1, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->isPresent:Z

    iget-byte v4, v1, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->signalType:B

    iget-byte v5, v1, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->alertPitch:B

    iget-byte v1, v1, Landroid/hardware/radio/voice/CdmaSignalInfoRecord;->signal:B

    invoke-direct {v2, v3, v4, v5, v1}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaSignalInfoRec;-><init>(IIII)V

    .line 173
    new-instance v1, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;-><init>(Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaSignalInfoRec;)V

    goto :goto_ce

    .line 157
    :pswitch_a4
    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->number:[Landroid/hardware/radio/voice/CdmaNumberInfoRecord;

    aget-object v1, v1, p1

    .line 159
    new-instance v9, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaNumberInfoRec;

    iget-object v4, v1, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->number:Ljava/lang/String;

    iget-byte v5, v1, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->numberType:B

    iget-byte v6, v1, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->numberPlan:B

    iget-byte v7, v1, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->pi:B

    iget-byte v8, v1, Landroid/hardware/radio/voice/CdmaNumberInfoRecord;->si:B

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaNumberInfoRec;-><init>(ILjava/lang/String;IIII)V

    .line 163
    new-instance v1, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;

    invoke-direct {v1, v9}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;-><init>(Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaNumberInfoRec;)V

    goto :goto_ce

    .line 148
    :pswitch_be
    new-instance v2, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaDisplayInfoRec;

    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaInformationRecord;->display:[Landroid/hardware/radio/voice/CdmaDisplayInfoRecord;

    aget-object v1, v1, p1

    iget-object v1, v1, Landroid/hardware/radio/voice/CdmaDisplayInfoRecord;->alphaBuf:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaDisplayInfoRec;-><init>(ILjava/lang/String;)V

    .line 151
    new-instance v1, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/cdma/CdmaInformationRecords;-><init>(Lcom/android/internal/telephony/cdma/CdmaInformationRecords$CdmaDisplayInfoRec;)V

    .line 225
    :goto_ce
    iget-object v2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result v2

    if-eqz v2, :cond_dd

    .line 226
    iget-object v2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v3, 0x403

    invoke-virtual {v2, v3, v1}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 228
    :cond_dd
    iget-object v2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/RIL;->notifyRegistrantsCdmaInfoRec(Lcom/android/internal/telephony/cdma/CdmaInformationRecords;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_8

    :cond_e6
    return-void

    nop

    :pswitch_data_e8
    .packed-switch 0x0
        :pswitch_be
        :pswitch_a4
        :pswitch_a4
        :pswitch_a4
        :pswitch_8d
        :pswitch_6f
        :pswitch_58
        :pswitch_be
        :pswitch_46
        :pswitch_12
        :pswitch_32
    .end packed-switch
.end method

.method public blacklist cdmaOtaProvisionStatus(II)V
    .registers 5

    .line 238
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 240
    filled-new-array {p2}, [I

    move-result-object p1

    .line 242
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p2}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p2

    if-eqz p2, :cond_19

    .line 243
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x402

    invoke-virtual {p2, v0, p1}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 246
    :cond_19
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mOtaProvisionRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance p2, Landroid/os/AsyncResult;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p1, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    return-void
.end method

.method public blacklist currentEmergencyNumberList(I[Landroid/hardware/radio/voice/EmergencyNumber;)V
    .registers 15

    .line 257
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 259
    new-instance p1, Ljava/util/ArrayList;

    array-length v0, p2

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 260
    array-length v0, p2

    const/4 v1, 0x0

    :goto_e
    if-ge v1, v0, :cond_33

    aget-object v2, p2, v1

    .line 261
    new-instance v11, Landroid/telephony/emergency/EmergencyNumber;

    iget-object v4, v2, Landroid/hardware/radio/voice/EmergencyNumber;->number:Ljava/lang/String;

    iget-object v3, v2, Landroid/hardware/radio/voice/EmergencyNumber;->mcc:Ljava/lang/String;

    .line 262
    invoke-static {v3}, Lcom/android/internal/telephony/MccTable;->countryCodeForMcc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v2, Landroid/hardware/radio/voice/EmergencyNumber;->mnc:Ljava/lang/String;

    iget v7, v2, Landroid/hardware/radio/voice/EmergencyNumber;->categories:I

    iget-object v3, v2, Landroid/hardware/radio/voice/EmergencyNumber;->urns:[Ljava/lang/String;

    .line 263
    invoke-static {v3}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v8

    iget v9, v2, Landroid/hardware/radio/voice/EmergencyNumber;->sources:I

    const/4 v10, 0x0

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, Landroid/telephony/emergency/EmergencyNumber;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;II)V

    .line 265
    invoke-interface {p1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 268
    :cond_33
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p2}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p2

    if-eqz p2, :cond_42

    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x44e

    invoke-virtual {p2, v0, p1}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 271
    :cond_42
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/BaseCommands;->cacheEmergencyNumberListIndication(Ljava/util/List;)V

    .line 274
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mEmergencyNumberListRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance p2, Landroid/os/AsyncResult;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p1, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    return-void
.end method

.method public blacklist enterEmergencyCallbackMode(I)V
    .registers 4

    .line 284
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 286
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x400

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/RIL;->unsljLog(I)V

    .line 288
    :cond_15
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mEmergencyCallbackModeRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz p0, :cond_1e

    .line 289
    invoke-virtual {p0}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant()V

    :cond_1e
    return-void
.end method

.method public blacklist exitEmergencyCallbackMode(I)V
    .registers 4

    .line 299
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 301
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x409

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/RIL;->unsljLog(I)V

    .line 303
    :cond_15
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mExitEmergencyCallbackModeRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 450
    const-string p0, "78fb79bcb32590a868b3eb7affb39ab90e4ca782"

    return-object p0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public blacklist indicateRingbackTone(IZ)V
    .registers 5

    .line 312
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 314
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/16 v1, 0x405

    invoke-virtual {p1, v1, v0}, Lcom/android/internal/telephony/RIL;->unsljLogvRet(ILjava/lang/Object;)V

    .line 316
    :cond_19
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mRingbackToneRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance p1, Landroid/os/AsyncResult;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    return-void
.end method

.method public blacklist onSupplementaryServiceIndication(ILandroid/hardware/radio/voice/StkCcUnsolSsResult;)V
    .registers 9

    .line 327
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 330
    new-instance p1, Lcom/android/internal/telephony/gsm/SsData;

    invoke-direct {p1}, Lcom/android/internal/telephony/gsm/SsData;-><init>()V

    .line 332
    iget v0, p2, Landroid/hardware/radio/voice/StkCcUnsolSsResult;->serviceType:I

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/gsm/SsData;->ServiceTypeFromRILInt(I)Lcom/android/internal/telephony/gsm/SsData$ServiceType;

    move-result-object v0

    iput-object v0, p1, Lcom/android/internal/telephony/gsm/SsData;->serviceType:Lcom/android/internal/telephony/gsm/SsData$ServiceType;

    .line 333
    iget v0, p2, Landroid/hardware/radio/voice/StkCcUnsolSsResult;->requestType:I

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/gsm/SsData;->RequestTypeFromRILInt(I)Lcom/android/internal/telephony/gsm/SsData$RequestType;

    move-result-object v0

    iput-object v0, p1, Lcom/android/internal/telephony/gsm/SsData;->requestType:Lcom/android/internal/telephony/gsm/SsData$RequestType;

    .line 334
    iget v0, p2, Landroid/hardware/radio/voice/StkCcUnsolSsResult;->teleserviceType:I

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/gsm/SsData;->TeleserviceTypeFromRILInt(I)Lcom/android/internal/telephony/gsm/SsData$TeleserviceType;

    move-result-object v0

    iput-object v0, p1, Lcom/android/internal/telephony/gsm/SsData;->teleserviceType:Lcom/android/internal/telephony/gsm/SsData$TeleserviceType;

    .line 335
    iget v0, p2, Landroid/hardware/radio/voice/StkCcUnsolSsResult;->serviceClass:I

    iput v0, p1, Lcom/android/internal/telephony/gsm/SsData;->serviceClass:I

    .line 336
    iget v0, p2, Landroid/hardware/radio/voice/StkCcUnsolSsResult;->result:I

    iput v0, p1, Lcom/android/internal/telephony/gsm/SsData;->result:I

    .line 338
    iget-object v0, p1, Lcom/android/internal/telephony/gsm/SsData;->serviceType:Lcom/android/internal/telephony/gsm/SsData$ServiceType;

    invoke-virtual {v0}, Lcom/android/internal/telephony/gsm/SsData$ServiceType;->isTypeCF()Z

    move-result v0

    const-string v1, " : "

    const/4 v2, 0x0

    if-eqz v0, :cond_97

    iget-object v0, p1, Lcom/android/internal/telephony/gsm/SsData;->requestType:Lcom/android/internal/telephony/gsm/SsData$RequestType;

    invoke-virtual {v0}, Lcom/android/internal/telephony/gsm/SsData$RequestType;->isTypeInterrogation()Z

    move-result v0

    if-eqz v0, :cond_97

    .line 339
    iget-object p2, p2, Landroid/hardware/radio/voice/StkCcUnsolSsResult;->cfData:[Landroid/hardware/radio/voice/CfData;

    aget-object p2, p2, v2

    .line 340
    iget-object v0, p2, Landroid/hardware/radio/voice/CfData;->cfInfo:[Landroid/hardware/radio/voice/CallForwardInfo;

    array-length v0, v0

    .line 341
    new-array v3, v0, [Lcom/android/internal/telephony/CallForwardInfo;

    iput-object v3, p1, Lcom/android/internal/telephony/gsm/SsData;->cfInfo:[Lcom/android/internal/telephony/CallForwardInfo;

    :goto_49
    if-ge v2, v0, :cond_cf

    .line 344
    iget-object v3, p2, Landroid/hardware/radio/voice/CfData;->cfInfo:[Landroid/hardware/radio/voice/CallForwardInfo;

    aget-object v3, v3, v2

    .line 345
    iget-object v4, p1, Lcom/android/internal/telephony/gsm/SsData;->cfInfo:[Lcom/android/internal/telephony/CallForwardInfo;

    new-instance v5, Lcom/android/internal/telephony/CallForwardInfo;

    invoke-direct {v5}, Lcom/android/internal/telephony/CallForwardInfo;-><init>()V

    aput-object v5, v4, v2

    .line 346
    iget-object v4, p1, Lcom/android/internal/telephony/gsm/SsData;->cfInfo:[Lcom/android/internal/telephony/CallForwardInfo;

    aget-object v4, v4, v2

    iget v5, v3, Landroid/hardware/radio/voice/CallForwardInfo;->status:I

    iput v5, v4, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    .line 347
    iget v5, v3, Landroid/hardware/radio/voice/CallForwardInfo;->reason:I

    iput v5, v4, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    .line 348
    iget v5, v3, Landroid/hardware/radio/voice/CallForwardInfo;->serviceClass:I

    iput v5, v4, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    .line 349
    iget v5, v3, Landroid/hardware/radio/voice/CallForwardInfo;->toa:I

    iput v5, v4, Lcom/android/internal/telephony/CallForwardInfo;->toa:I

    .line 350
    iget-object v5, v3, Landroid/hardware/radio/voice/CallForwardInfo;->number:Ljava/lang/String;

    iput-object v5, v4, Lcom/android/internal/telephony/CallForwardInfo;->number:Ljava/lang/String;

    .line 351
    iget v3, v3, Landroid/hardware/radio/voice/CallForwardInfo;->timeSeconds:I

    iput v3, v4, Lcom/android/internal/telephony/CallForwardInfo;->timeSeconds:I

    .line 352
    iget-object v3, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[SS Data] CF Info "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/android/internal/telephony/gsm/SsData;->cfInfo:[Lcom/android/internal/telephony/CallForwardInfo;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/RIL;->riljLog(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    .line 355
    :cond_97
    iget-object p2, p2, Landroid/hardware/radio/voice/StkCcUnsolSsResult;->ssInfo:[Landroid/hardware/radio/voice/SsInfoData;

    aget-object p2, p2, v2

    .line 356
    iget-object v0, p2, Landroid/hardware/radio/voice/SsInfoData;->ssInfo:[I

    array-length v0, v0

    .line 357
    new-array v3, v0, [I

    iput-object v3, p1, Lcom/android/internal/telephony/gsm/SsData;->ssInfo:[I

    :goto_a2
    if-ge v2, v0, :cond_cf

    .line 359
    iget-object v3, p1, Lcom/android/internal/telephony/gsm/SsData;->ssInfo:[I

    iget-object v4, p2, Landroid/hardware/radio/voice/SsInfoData;->ssInfo:[I

    aget v4, v4, v2

    aput v4, v3, v2

    .line 360
    iget-object v3, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[SS Data] SS Info "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/android/internal/telephony/gsm/SsData;->ssInfo:[I

    aget v5, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/RIL;->riljLog(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a2

    .line 364
    :cond_cf
    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p2}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p2

    if-eqz p2, :cond_de

    iget-object p2, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x413

    invoke-virtual {p2, v0, p1}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 366
    :cond_de
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mSsRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz p0, :cond_ed

    .line 367
    new-instance p2, Landroid/os/AsyncResult;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p1, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    :cond_ed
    return-void
.end method

.method public blacklist onUssd(IILjava/lang/String;)V
    .registers 7

    .line 379
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 381
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    const-string v0, ""

    if-eqz p1, :cond_26

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3ee

    invoke-virtual {p1, v2, v1}, Lcom/android/internal/telephony/RIL;->unsljLogMore(ILjava/lang/String;)V

    .line 384
    :cond_26
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1, p3}, [Ljava/lang/String;

    move-result-object p1

    .line 385
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mUSSDRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz p0, :cond_48

    .line 386
    new-instance p2, Landroid/os/AsyncResult;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p1, p3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    :cond_48
    return-void
.end method

.method public blacklist resendIncallMute(I)V
    .registers 4

    .line 395
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 397
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x406

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/RIL;->unsljLog(I)V

    .line 399
    :cond_15
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mResendIncallMuteRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    return-void
.end method

.method public blacklist srvccStateNotify(II)V
    .registers 5

    .line 408
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 410
    filled-new-array {p2}, [I

    move-result-object p1

    .line 412
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v1, 0x40f

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 414
    :cond_19
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/RIL;->writeMetricsSrvcc(I)V

    .line 415
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mSrvccStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance p2, Landroid/os/AsyncResult;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p1, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    return-void
.end method

.method public blacklist stkCallControlAlphaNotify(ILjava/lang/String;)V
    .registers 5

    .line 424
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 426
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/16 v0, 0x414

    invoke-virtual {p1, v0, p2}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 428
    :cond_15
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mCatCcAlphaRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz p0, :cond_24

    .line 429
    new-instance p1, Landroid/os/AsyncResult;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    :cond_24
    return-void
.end method

.method public blacklist stkCallSetup(IJ)V
    .registers 6

    .line 439
    iget-object v0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/RIL;->processIndication(II)V

    .line 441
    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RIL;->isLogOrTrace()Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v1, 0x3f7

    invoke-virtual {p1, v1, v0}, Lcom/android/internal/telephony/RIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 443
    :cond_19
    iget-object p0, p0, Lcom/android/internal/telephony/VoiceIndication;->mRil:Lcom/android/internal/telephony/RIL;

    iget-object p0, p0, Lcom/android/internal/telephony/BaseCommands;->mCatCallSetUpRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz p0, :cond_2c

    .line 444
    new-instance p1, Landroid/os/AsyncResult;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {p1, p3, p2, p3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    :cond_2c
    return-void
.end method
