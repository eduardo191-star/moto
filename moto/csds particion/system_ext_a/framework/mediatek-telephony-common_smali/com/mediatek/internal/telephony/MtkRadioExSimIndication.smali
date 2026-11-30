.class public Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;
.super Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;
.source "MtkRadioExSimIndication.java"


# static fields
.field private static final blacklist ENG:Z


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 36
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 39
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSimIndication$Stub;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 41
    return-void
.end method


# virtual methods
.method public blacklist bipProactiveCommand(ILjava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "cmd"    # Ljava/lang/String;

    .line 42
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 328
    const-string v0, "dd10c80aa3478fddc0a46cab8597191943a29052"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 333
    const/4 v0, 0x2

    return v0
.end method

.method public blacklist iccidChanged(ILjava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "iccid"    # Ljava/lang/String;

    .line 71
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 74
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 75
    invoke-static {p2}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 74
    const/16 v2, 0xc3f

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 78
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->cacheIccid(Ljava/lang/String;)V

    .line 79
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIccidRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_2d

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIccidRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 82
    :cond_2d
    return-void
.end method

.method public blacklist onCardDetectedInd(I)V
    .registers 5
    .param p1, "type"    # I

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 92
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc35

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 95
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCardDetectedIndRegistrant:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_25

    .line 96
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCardDetectedIndRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_35

    .line 100
    :cond_25
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_30

    .line 101
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "Cache card detected event"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 103
    :cond_30
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIsCardDetected:Z

    .line 105
    :goto_35
    return-void
.end method

.method public blacklist onImeiLock(I)V
    .registers 5
    .param p1, "type"    # I

    .line 112
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 114
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbbf

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 116
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImeiLockRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_24

    .line 117
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImeiLockRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 120
    :cond_24
    return-void
.end method

.method public blacklist onImsiRefreshDone(I)V
    .registers 5
    .param p1, "type"    # I

    .line 127
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 129
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbc0

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 131
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImsiRefreshDoneRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_24

    .line 132
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mImsiRefreshDoneRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 135
    :cond_24
    return-void
.end method

.method public blacklist onRsuEvent(IILjava/lang/String;)V
    .registers 8
    .param p1, "type"    # I
    .param p2, "eventId"    # I
    .param p3, "eventString"    # Ljava/lang/String;

    .line 139
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 140
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[RSU-SIMLOCK] onRsuEvent eventId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", eventString: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 142
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_33

    .line 143
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc38

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 146
    :cond_33
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 147
    .local v0, "response":[I
    const/4 v1, 0x0

    aput p2, v0, v1

    .line 149
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_4c

    .line 150
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 153
    :cond_4c
    return-void
.end method

.method public blacklist onRsuSimLockEvent(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "eventId"    # I

    .line 161
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 162
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[RSU-SIMLOCK] onRsuSimLockEvent eventId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 163
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_29

    .line 164
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc38

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 167
    :cond_29
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 168
    .local v0, "response":[I
    const/4 v1, 0x0

    aput p2, v0, v1

    .line 170
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_42

    .line 171
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mRsuSimlockRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 174
    :cond_42
    return-void
.end method

.method public blacklist onSimHotSwapInd(IILjava/lang/String;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "event"    # I
    .param p3, "info"    # Ljava/lang/String;

    .line 183
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 185
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_2c

    .line 186
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSimHotSwapInd event: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " info: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 189
    :cond_2c
    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_84

    .line 230
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "onSimHotSwapInd Invalid event!"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    goto :goto_83

    .line 209
    :pswitch_38
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimMissing:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 210
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimMissing:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_83

    .line 203
    :pswitch_4b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimRecovery:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 204
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimRecovery:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_83

    .line 197
    :pswitch_5e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugOut:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 198
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugOut:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_83

    .line 191
    :pswitch_71
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugIn:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_83

    .line 192
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPlugIn:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    invoke-direct {v2, v0, v0, v0}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 233
    :cond_83
    :goto_83
    return-void

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_71
        :pswitch_5e
        :pswitch_4b
        :pswitch_38
    .end packed-switch
.end method

.method public blacklist onSimPowerChangedInd(I[I)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "info"    # [I

    .line 241
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 243
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 244
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc34

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 247
    :cond_11
    move-object v0, p2

    .line 249
    .local v0, "ret":Ljava/lang/Object;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object p2, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPowerInfo:Ljava/lang/Object;

    .line 250
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPowerChanged:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_2d

    .line 251
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimPowerChanged:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 253
    :cond_2d
    return-void
.end method

.method public blacklist onStkMenuReset(I)V
    .registers 2
    .param p1, "type"    # I

    .line 255
    return-void
.end method

.method public blacklist onVirtualSimStatusChanged(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "simInserted"    # I

    .line 256
    return-void
.end method

.method public blacklist onVsimEventIndication(ILvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;)V
    .registers 9
    .param p1, "type"    # I
    .param p2, "event"    # Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;

    .line 265
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 273
    iget v0, p2, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;->dataLength:I

    if-lez v0, :cond_11

    iget v0, p2, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;->dataLength:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x4

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 275
    .local v0, "length":I
    :goto_12
    new-instance v1, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;->transactionId:I

    iget v3, p2, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;->eventId:I

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, v4, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 277
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    shl-int v4, v5, v4

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(IIII)V

    .line 278
    .local v1, "indicationEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    if-lez v0, :cond_38

    .line 279
    iget v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;->dataLength:I

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 280
    iget-object v2, p2, Lvendor/mediatek/hardware/mtkradioex/sim/VsimOperationEvent;->data:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putBytes([B)I

    .line 283
    :cond_38
    sget-boolean v2, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v2, :cond_47

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 284
    invoke-virtual {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->toString()Ljava/lang/String;

    move-result-object v3

    .line 283
    const/16 v4, 0xc02

    invoke-virtual {v2, v4, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 286
    :cond_47
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mVsimIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v2, :cond_5a

    .line 287
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mVsimIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v3, Landroid/os/AsyncResult;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v4}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 291
    :cond_5a
    return-void
.end method

.method public blacklist phbReadyNotification(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "isPhbReady"    # I

    .line 295
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 297
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 298
    .local v0, "response":[I
    const/4 v1, 0x0

    aput p2, v0, v1

    .line 301
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "phbReadyNotification: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xbd4

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogMore(ILjava/lang/String;)V

    .line 305
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mPhbReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v1, :cond_39

    .line 306
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mPhbReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 309
    :cond_39
    return-void
.end method

.method public blacklist simTypeInfoChangedInd(ILvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "simTypeInfo"    # Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;

    .line 46
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 49
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc4b

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 52
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;-><init>()V

    .line 53
    .local v0, "simTypeInfoExt":Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->support:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->setSupport(I)V

    .line 54
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->simType:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->setCurrentType(I)V

    .line 55
    iget v1, p2, Lvendor/mediatek/hardware/mtkradioex/sim/SimTypeInfo;->source:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->setSource(I)V

    .line 57
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->cacheSimTypeInfo(Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;)V

    .line 58
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimTypeRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_3d

    .line 59
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSimTypeRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 62
    :cond_3d
    return-void
.end method

.method public blacklist smlSlotLockInfoChangedInd(I[I)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "info"    # [I

    .line 312
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 314
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->ENG:Z

    if-eqz v0, :cond_11

    .line 315
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc2b

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 319
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object p2, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmlSlotLockInfo:Ljava/lang/Object;

    .line 320
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmlSlotLockInfoChanged:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_2c

    .line 321
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmlSlotLockInfoChanged:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 324
    :cond_2c
    return-void
.end method
