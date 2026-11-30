.class public Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;
.super Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;
.source "MtkRadioExMessagingIndication.java"


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 31
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/messaging/IMtkRadioExMessagingIndication$Stub;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 33
    return-void
.end method


# virtual methods
.method public blacklist enterSCBMInd(I)V
    .registers 4
    .param p1, "type"    # I

    .line 95
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 98
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc49

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 102
    return-void
.end method

.method public blacklist esnMeidChangeInd(ILjava/lang/String;)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "esnMeid"    # Ljava/lang/String;

    .line 36
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 39
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbcf

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 41
    return-void
.end method

.method public blacklist exitSCBMInd(I)V
    .registers 4
    .param p1, "type"    # I

    .line 85
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 88
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc4a

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 92
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 106
    const-string v0, "93a2d5af4d82e246ed35f8afe17083da08ba1147"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 111
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist meSmsStorageFullInd(I)V
    .registers 4
    .param p1, "type"    # I

    .line 44
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 47
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbc3

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 50
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMeSmsFullRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v0, :cond_1a

    .line 51
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMeSmsFullRegistrant:Lcom/android/internal/telephony/Registrant;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant()V

    .line 53
    :cond_1a
    return-void
.end method

.method public blacklist smsInfoExtInd(ILjava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "info"    # Ljava/lang/String;

    .line 56
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 59
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc41

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 62
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsInfoExtRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 63
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsInfoExtRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 66
    :cond_24
    return-void
.end method

.method public blacklist smsReadyInd(I)V
    .registers 4
    .param p1, "type"    # I

    .line 69
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 72
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbc4

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 75
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_1f

    .line 76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mSmsReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    goto :goto_2b

    .line 79
    :cond_1f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "Cache sms ready event"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExMessagingIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mIsSmsReady:Z

    .line 82
    :goto_2b
    return-void
.end method
