.class public Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;
.super Lcom/android/internal/telephony/data/PhoneSwitcher;
.source "MtkPhoneSwitcher.java"


# static fields
.field private static final blacklist EVALUATION_REASON_RADIO_ON:Ljava/lang/String; = "EVENT_RADIO_ON"

.field private static final blacklist EVENT_CALL_EVALUATE:I = 0x3e9

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkPhoneSwitcher"

.field private static final blacklist VDBG:Z = true


# instance fields
.field private blacklist mIsInCall:Z

.field private blacklist mTempDataSwitching:Z


# direct methods
.method public constructor blacklist <init>(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 6
    .param p1, "maxActivePhones"    # I
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "looper"    # Landroid/os/Looper;
    .param p4, "flags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 90
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/PhoneSwitcher;-><init>(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mIsInCall:Z

    .line 74
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mTempDataSwitching:Z

    .line 91
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;
    .registers 1

    .line 94
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;

    return-object v0
.end method

.method public static blacklist mtkMake(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;
    .registers 5
    .param p0, "maxDataAttachModemCount"    # I
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "flags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 81
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    if-nez v0, :cond_b

    .line 83
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;-><init>(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 86
    :cond_b
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;

    return-object v0
.end method

.method private blacklist needHandleDialing(I)Z
    .registers 5
    .param p1, "phoneId"    # I

    .line 285
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->findPhoneById(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 286
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 287
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object v1

    .line 288
    .local v1, "dcm":Lcom/android/internal/telephony/data/DataConfigManager;
    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getHandleDialingDuringCall()Z

    move-result v2

    return v2

    .line 290
    .end local v1    # "dcm":Lcom/android/internal/telephony/data/DataConfigManager;
    :cond_1c
    const/4 v1, 0x1

    return v1
.end method

.method private blacklist updateDataEnabledState(IZ)V
    .registers 10
    .param p1, "primaryDataSubId"    # I
    .param p2, "isUpdatePrimary"    # Z

    .line 216
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->getPhoneBySubId(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 217
    .local v0, "primaryDataPhone":Lcom/android/internal/telephony/Phone;
    const/4 v1, -0x1

    .line 218
    .local v1, "primaryPhoneId":I
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 220
    :cond_b
    const/4 v2, 0x0

    .local v2, "phoneId":I
    :goto_c
    iget v3, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mActiveModemCount:I

    if-ge v2, v3, :cond_36

    .line 221
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v3

    .line 222
    .local v3, "sub":I
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v4

    if-eqz v4, :cond_33

    if-nez p2, :cond_1f

    if-ne v2, v1, :cond_1f

    .line 223
    goto :goto_33

    .line 224
    :cond_1f
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->findPhoneById(I)Lcom/android/internal/telephony/Phone;

    move-result-object v4

    .line 225
    .local v4, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v4, :cond_33

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v5

    if-eqz v5, :cond_33

    .line 226
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v5

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Lcom/android/internal/telephony/data/DataSettingsManager;->updateDataEnabledAndNotify(I)V

    .line 220
    .end local v3    # "sub":I
    .end local v4    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_33
    :goto_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 230
    .end local v2    # "phoneId":I
    :cond_36
    return-void
.end method


# virtual methods
.method public blacklist getPhoneIdInVoiceCall()I
    .registers 2

    .line 346
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    return v0
.end method

.method public blacklist getTempDataSwitchState()Z
    .registers 4

    .line 340
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v0

    .line 341
    .local v0, "subId":I
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mTempDataSwitching:Z

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 342
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v1

    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    if-eq v1, v2, :cond_16

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    .line 341
    :goto_17
    return v1
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 186
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_4e

    .line 210
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->handleMessage(Landroid/os/Message;)V

    goto :goto_4c

    .line 188
    :sswitch_9
    const-string v0, "EVENT_CALL_EVALUATE"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->log(Ljava/lang/String;)V

    .line 189
    const/4 v0, 0x0

    const-string v1, "CALL_EVALUATE"

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    .line 190
    goto :goto_4c

    .line 195
    :sswitch_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "message "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " received"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->log(Ljava/lang/String;)V

    .line 196
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->notifyPreciseCallStateChanged()V

    .line 197
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->handleMessage(Landroid/os/Message;)V

    .line 198
    goto :goto_4c

    .line 201
    :sswitch_3e
    const-string v0, "EVENT_RADIO_ON"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->log(Ljava/lang/String;)V

    .line 205
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->readDeviceResourceConfig()V

    .line 206
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->handleMessage(Landroid/os/Message;)V

    .line 207
    nop

    .line 213
    :goto_4c
    return-void

    nop

    :sswitch_data_4e
    .sparse-switch
        0x6c -> :sswitch_3e
        0x6d -> :sswitch_15
        0x78 -> :sswitch_15
        0x3e9 -> :sswitch_9
    .end sparse-switch
.end method

.method protected blacklist handlePrimaryDataSubChanged(I)V
    .registers 6
    .param p1, "primaryDataSubId"    # I

    .line 247
    const v0, 0x7fffffff

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mAutoSelectedDataSubId:I

    .line 251
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    .line 254
    const/4 v0, 0x0

    .line 255
    .local v0, "validSubCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mActiveModemCount:I

    if-ge v1, v2, :cond_20

    .line 256
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v2

    .line 257
    .local v2, "sub":I
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 258
    add-int/lit8 v0, v0, 0x1

    .line 255
    .end local v2    # "sub":I
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 281
    .end local v1    # "i":I
    :cond_20
    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    invoke-direct {p0, p1, v1}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->updateDataEnabledState(IZ)V

    .line 282
    return-void
.end method

.method protected blacklist isPhoneInVoiceCall(Lcom/android/internal/telephony/Phone;)Z
    .registers 9
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 301
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 306
    :cond_4
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isVoLteCalling(I)Z

    move-result v1

    .line 308
    .local v1, "isVolteCall":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDsdalikeAvailable(I)Z

    move-result v2

    .line 309
    .local v2, "isDsdalikeAvailable":Z
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->needHandleDialing(I)Z

    move-result v3

    .line 311
    .local v3, "isHandleDialing":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ForegroundCall:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", RingingCall:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 312
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", BackgroundCall: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 313
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", getPhoneId(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 314
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", isVolteCall: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", isDsdalikeAvailable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", isHandleDialing: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 311
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->log(Ljava/lang/String;)V

    .line 321
    const/4 v4, 0x1

    if-eqz v2, :cond_ea

    .line 322
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call$State;->isRinging()Z

    move-result v5

    if-eqz v5, :cond_ea

    if-eqz v1, :cond_ea

    .line 323
    const-string v5, "dsdalikable and volte ring call exist."

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->log(Ljava/lang/String;)V

    .line 324
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_e8

    .line 325
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->ALERTING:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_e8

    if-eqz v3, :cond_d0

    .line 327
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->DIALING:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_e8

    .line 328
    :cond_d0
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_e8

    .line 329
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    if-ne v5, v6, :cond_e9

    :cond_e8
    move v0, v4

    .line 324
    :cond_e9
    return v0

    .line 331
    :cond_ea
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_136

    .line 332
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->ALERTING:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_136

    if-eqz v3, :cond_110

    .line 333
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->DIALING:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_136

    .line 334
    :cond_110
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_136

    .line 335
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/Call$State;->HOLDING:Lcom/android/internal/telephony/Call$State;

    if-eq v5, v6, :cond_136

    .line 336
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Call$State;->isRinging()Z

    move-result v5

    if-eqz v5, :cond_137

    :cond_136
    move v0, v4

    .line 331
    :cond_137
    return v0
.end method

.method protected blacklist onGetInVoiceCallPhoneId()V
    .registers 8

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 109
    .local v0, "phoneIdInVoiceCallList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_c
    if-ge v4, v2, :cond_2e

    aget-object v5, v1, v4

    .line 110
    .local v5, "phone":Lcom/android/internal/telephony/Phone;
    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->isPhoneInVoiceCall(Lcom/android/internal/telephony/Phone;)Z

    move-result v6

    if-nez v6, :cond_20

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->isPhoneInVoiceCall(Lcom/android/internal/telephony/Phone;)Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 111
    :cond_20
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 109
    .end local v5    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 115
    :cond_2e
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getNonRadioCallingPhone(Ljava/util/ArrayList;)I

    move-result v1

    .line 117
    .local v1, "nonRadioCallId":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_41

    .line 118
    new-instance v4, Ljava/lang/Integer;

    invoke-direct {v4, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 120
    :cond_41
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_63

    .line 121
    iget v4, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPreferredDataPhoneId:I

    if-eq v4, v2, :cond_51

    .line 132
    iget v4, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPreferredDataPhoneId:I

    iput v4, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    goto :goto_75

    .line 134
    :cond_51
    const-string v4, "seldom case, 2 calling phone but no preferred data phoneId"

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->log(Ljava/lang/String;)V

    .line 135
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    goto :goto_75

    .line 137
    :cond_63
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ne v4, v5, :cond_75

    .line 138
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    .line 143
    :cond_75
    :goto_75
    invoke-static {}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getInstance()Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    move-result-object v4

    .line 144
    .local v4, "smartDataSwitchAssistant":Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;
    iget v6, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    if-eq v6, v2, :cond_92

    .line 145
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mIsInCall:Z

    if-nez v2, :cond_8c

    .line 146
    const/4 v2, 0x0

    iget v3, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    const/16 v6, 0x3e9

    invoke-virtual {v4, p0, v6, v2, v3}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->registerReEvaluateEvent(Landroid/os/Handler;ILjava/lang/Object;I)V

    .line 148
    iput-boolean v5, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mIsInCall:Z

    goto :goto_99

    .line 150
    :cond_8c
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    invoke-virtual {v4, v2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->setInCallPhoneId(I)V

    goto :goto_99

    .line 153
    :cond_92
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mIsInCall:Z

    .line 155
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mTempDataSwitching:Z

    .line 156
    invoke-virtual {v4, p0}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->unregisterReEvaluateEvent(Landroid/os/Handler;)V

    .line 158
    :goto_99
    return-void
.end method

.method protected blacklist shouldSwitchDataDueToInCall()Z
    .registers 8

    .line 169
    invoke-super {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->shouldSwitchDataDueToInCall()Z

    move-result v0

    .line 170
    .local v0, "ret":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getInstance()Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    move-result-object v1

    .line 171
    .local v1, "smartDataSwitchAssistant":Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPrimaryDataSubId:I

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->getPhoneBySubId(I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 172
    .local v2, "defaultDataPhone":Lcom/android/internal/telephony/Phone;
    const/4 v3, 0x1

    if-eqz v2, :cond_25

    .line 174
    if-eqz v0, :cond_23

    iget v4, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPhoneIdInVoiceCall:I

    .line 175
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    iget v6, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mPreferredDataPhoneId:I

    .line 174
    invoke-virtual {v1, v4, v5, v6}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->checkIsSwitchAvailable(III)Z

    move-result v4

    if-eqz v4, :cond_23

    move v4, v3

    goto :goto_24

    :cond_23
    const/4 v4, 0x0

    :goto_24
    move v0, v4

    .line 177
    :cond_25
    if-eqz v0, :cond_29

    .line 179
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mTempDataSwitching:Z

    .line 181
    :cond_29
    return v0
.end method

.method protected blacklist updateHalCommandToUse()V
    .registers 2

    .line 102
    const/4 v0, 0x2

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mHalCommandToUse:I

    .line 103
    return-void
.end method
