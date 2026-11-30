.class public Lcom/mediatek/internal/telephony/MtkSignalStrengthController;
.super Lcom/android/internal/telephony/SignalStrengthController;
.source "MtkSignalStrengthController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;
    }
.end annotation


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkSSCtr"

.field private static blacklist sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 65
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;-><init>(II)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 2
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 68
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;-><init>(Lcom/android/internal/telephony/Phone;)V

    .line 69
    return-void
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSSCtr"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    return-void
.end method


# virtual methods
.method public blacklist clearSignalStrengthUpdateRequest(IILandroid/telephony/SignalStrengthUpdateRequest;Landroid/os/Message;)V
    .registers 10
    .param p1, "subId"    # I
    .param p2, "callingUid"    # I
    .param p3, "request"    # Landroid/telephony/SignalStrengthUpdateRequest;
    .param p4, "onCompleted"    # Landroid/os/Message;

    .line 106
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/SignalStrengthController;->clearSignalStrengthUpdateRequest(IILandroid/telephony/SignalStrengthUpdateRequest;Landroid/os/Message;)V

    .line 107
    const/16 v0, 0x3ea

    if-ne p2, v0, :cond_74

    .line 108
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fgetphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6a

    sget-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fgetphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I

    move-result v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 109
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    if-eq v0, v2, :cond_6a

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sLastReqDataForSignalStrengthUpdateByBT, phoneId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fgetphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", subId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fgetsubId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", clear it"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->logd(Ljava/lang/String;)V

    .line 113
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fgetphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 114
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_6a

    .line 115
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSignalStrengthController()Lcom/android/internal/telephony/SignalStrengthController;

    move-result-object v2

    sget-object v3, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fgetsubId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, p2, p3, v4}, Lcom/android/internal/telephony/SignalStrengthController;->clearSignalStrengthUpdateRequest(IILandroid/telephony/SignalStrengthUpdateRequest;Landroid/os/Message;)V

    .line 119
    .end local v0    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_6a
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fputphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;I)V

    .line 120
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fputsubId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;I)V

    .line 122
    :cond_74
    return-void
.end method

.method protected blacklist onSignalStrengthResult(Landroid/os/AsyncResult;)V
    .registers 5
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    const-string v1, ", raw:"

    if-eqz v0, :cond_36

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "old:{level:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    .line 78
    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 77
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->logd(Ljava/lang/String;)V

    .line 81
    :cond_36
    invoke-super {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->onSignalStrengthResult(Landroid/os/AsyncResult;)V

    .line 83
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    if-eqz v0, :cond_6d

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "new:{level:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    .line 85
    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->logd(Ljava/lang/String;)V

    .line 87
    :cond_6d
    return-void
.end method

.method public blacklist setSignalStrengthUpdateRequest(IILandroid/telephony/SignalStrengthUpdateRequest;Landroid/os/Message;)V
    .registers 7
    .param p1, "subId"    # I
    .param p2, "callingUid"    # I
    .param p3, "request"    # Landroid/telephony/SignalStrengthUpdateRequest;
    .param p4, "onCompleted"    # Landroid/os/Message;

    .line 96
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/SignalStrengthController;->setSignalStrengthUpdateRequest(IILandroid/telephony/SignalStrengthUpdateRequest;Landroid/os/Message;)V

    .line 97
    const/16 v0, 0x3ea

    if-ne p2, v0, :cond_17

    .line 98
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fputphoneId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;I)V

    .line 99
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->sLastReqDataForSignalStrengthUpdateByBT:Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;->-$$Nest$fputsubId(Lcom/mediatek/internal/telephony/MtkSignalStrengthController$ReqData;I)V

    .line 101
    :cond_17
    return-void
.end method

.method public blacklist shouldHonorSystemThresholds()Z
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v1, "mtk_disable_signal_strength_thresholds_bool"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 128
    .local v0, "disableThresholds":Z
    if-eqz v0, :cond_11

    .line 129
    const-string v1, "shouldHonorSystemThresholds: return false due to carrier config"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;->logd(Ljava/lang/String;)V

    .line 130
    return v2

    .line 132
    :cond_11
    invoke-super {p0}, Lcom/android/internal/telephony/SignalStrengthController;->shouldHonorSystemThresholds()Z

    move-result v1

    return v1
.end method
