.class public Lcom/mediatek/internal/telephony/MtkModemIndication;
.super Lcom/android/internal/telephony/ModemIndication;
.source "MtkModemIndication.java"


# instance fields
.field private blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 60
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/ModemIndication;-><init>(Lcom/android/internal/telephony/RIL;)V

    .line 61
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 62
    return-void
.end method


# virtual methods
.method public blacklist radioStateChanged(II)V
    .registers 10
    .param p1, "indicationType"    # I
    .param p2, "radioState"    # I

    .line 66
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getRadioState()I

    move-result v0

    .line 67
    .local v0, "oldState":I
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/ModemIndication;->radioStateChanged(II)V

    .line 68
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getRadioState()I

    move-result v1

    .line 69
    .local v1, "newState":I
    if-eq v1, v0, :cond_53

    .line 70
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.mediatek.intent.action.RADIO_STATE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 71
    .local v2, "intent":Landroid/content/Intent;
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertHalRadioState(I)I

    move-result v3

    .line 72
    .local v3, "transferedState":I
    const-string v4, "radioState"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 73
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, v4, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    .line 74
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v4

    .line 73
    const-string v5, "subId"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 75
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, v4, Lcom/mediatek/internal/telephony/MtkRIL;->mMtkContext:Landroid/content/Context;

    sget-object v5, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v4, v2, v5}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 77
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Broadcast for RadioStateChanged: state="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 80
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v3    # "transferedState":I
    :cond_53
    return-void
.end method

.method public blacklist rilConnected(I)V
    .registers 6
    .param p1, "indicationType"    # I

    .line 84
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 86
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x40a

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->getModemService()Ljava/lang/String;

    move-result-object v0

    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_40

    .line 90
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setRadioPower(ZLandroid/os/Message;)V

    .line 92
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rilConnected with service "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->getModemService()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 95
    :cond_40
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget v2, v2, Lcom/mediatek/internal/telephony/MtkRIL;->mCdmaSubscription:I

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setCdmaSubscriptionSource(ILandroid/os/Message;)V

    .line 97
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->notifyRegistrantsRilConnectionChanged(I)V

    .line 98
    return-void
.end method
