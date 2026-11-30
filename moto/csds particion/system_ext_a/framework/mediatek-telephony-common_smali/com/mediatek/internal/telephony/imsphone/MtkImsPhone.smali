.class public Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;
.super Lcom/android/internal/telephony/imsphone/ImsPhone;
.source "MtkImsPhone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;
    }
.end annotation


# static fields
.field private static final blacklist CFU_TIME_SLOT:Ljava/lang/String; = "persist.vendor.radio.cfu.timeslot."

.field public static final blacklist EVENT_GET_CALL_FORWARD_TIME_SLOT_DONE:I = 0x6d

.field public static final blacklist EVENT_SET_CALL_FORWARD_TIME_SLOT_DONE:I = 0x6e

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkImsPhone"


# instance fields
.field private blacklist mIsCarrierConfigLoaded:Z

.field private blacklist mIsWfcModeHomeForDomRoaming:Z

.field protected blacklist mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mhandleCarrierConfigChanged(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->handleCarrierConfigChanged(Landroid/content/Intent;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "notifier"    # Lcom/android/internal/telephony/PhoneNotifier;
    .param p3, "defaultPhone"    # Lcom/android/internal/telephony/Phone;
    .param p4, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 150
    new-instance v4, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$$ExternalSyntheticLambda0;-><init>()V

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/imsphone/ImsPhone$ImsManagerFactory;ZLcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 151
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/imsphone/ImsPhone$ImsManagerFactory;ZLcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "notifier"    # Lcom/android/internal/telephony/PhoneNotifier;
    .param p3, "defaultPhone"    # Lcom/android/internal/telephony/Phone;
    .param p4, "imsManagerFactory"    # Lcom/android/internal/telephony/imsphone/ImsPhone$ImsManagerFactory;
    .param p5, "unitTestMode"    # Z
    .param p6, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 156
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/telephony/imsphone/ImsPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/imsphone/ImsPhone$ImsManagerFactory;ZLcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 131
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mIsCarrierConfigLoaded:Z

    .line 138
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$1;-><init>(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 157
    const-string v0, "Start to create MtkImsPhone."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 158
    const-string v0, "MtkImsPhone"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setPhoneName(Ljava/lang/String;)V

    .line 162
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->cacheCarrierConfiguration()V

    .line 163
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->registerForListenCarrierConfigChanged()V

    .line 164
    return-void
.end method

.method private blacklist cacheCarrierConfiguration()V
    .registers 6

    .line 849
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getSubId()I

    move-result v0

    .line 850
    .local v0, "subId":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mContext:Landroid/content/Context;

    .line 851
    const-string v2, "carrier_config"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    .line 852
    .local v1, "configMgr":Landroid/telephony/CarrierConfigManager;
    if-nez v1, :cond_16

    .line 853
    const-string v2, "cacheCarrierConfiguration failed: config mgr access failed"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 854
    return-void

    .line 857
    :cond_16
    invoke-virtual {v1, v0}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v2

    .line 859
    .local v2, "carrierConfig":Landroid/os/PersistableBundle;
    if-nez v2, :cond_22

    .line 860
    const-string v3, "cacheCarrierConfiguration failed: carrier config access failed"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 861
    return-void

    .line 864
    :cond_22
    const-string v3, "mtk_carrier_wfc_mode_domestic_roaming_to_home"

    invoke-virtual {v2, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mIsWfcModeHomeForDomRoaming:Z

    .line 867
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cacheCarrierConfiguration,  WfcModeHomeForDomRoaming: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mIsWfcModeHomeForDomRoaming:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 869
    return-void
.end method

.method private blacklist getMtkCallForwardInfo(Lcom/mediatek/ims/MtkImsCallForwardInfo;)Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    .registers 4
    .param p1, "info"    # Lcom/mediatek/ims/MtkImsCallForwardInfo;

    .line 422
    new-instance v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;-><init>()V

    .line 423
    .local v0, "cfInfo":Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    iget v1, p1, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mStatus:I

    iput v1, v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->status:I

    .line 424
    iget v1, p1, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mCondition:I

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCFReasonFromCondition(I)I

    move-result v1

    iput v1, v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->reason:I

    .line 425
    iget v1, p1, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mServiceClass:I

    iput v1, v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->serviceClass:I

    .line 426
    iget v1, p1, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mToA:I

    iput v1, v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->toa:I

    .line 427
    iget-object v1, p1, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mNumber:Ljava/lang/String;

    iput-object v1, v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->number:Ljava/lang/String;

    .line 428
    iget v1, p1, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mTimeSeconds:I

    iput v1, v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSeconds:I

    .line 429
    iget-object v1, p1, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mTimeSlot:[J

    iput-object v1, v0, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSlot:[J

    .line 430
    return-object v0
.end method

.method private blacklist handleCarrierConfigChanged(Landroid/content/Intent;)V
    .registers 8
    .param p1, "intent"    # Landroid/content/Intent;

    .line 822
    const-string v0, "android.telephony.extra.SLOT_INDEX"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 824
    .local v0, "phoneId":I
    iget v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPhoneId:I

    if-eq v0, v2, :cond_c

    .line 826
    return-void

    .line 829
    :cond_c
    const-string v2, "android.telephony.extra.REBROADCAST_ON_UNLOCK"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 832
    return-void

    .line 835
    :cond_16
    const-string v2, "subscription"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 837
    .local v2, "subId":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getSubId()I

    move-result v4

    if-ne v2, v4, :cond_4f

    .line 838
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Receive carrierConfig changed phoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " subId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 839
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->cacheCarrierConfiguration()V

    .line 840
    if-eq v2, v1, :cond_4d

    .line 841
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mIsCarrierConfigLoaded:Z

    goto :goto_4f

    .line 843
    :cond_4d
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mIsCarrierConfigLoaded:Z

    .line 846
    :cond_4f
    :goto_4f
    return-void
.end method

.method private blacklist handleCfInTimeSlotQueryResult([Lcom/mediatek/ims/MtkImsCallForwardInfo;)[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    .registers 10
    .param p1, "infos"    # [Lcom/mediatek/ims/MtkImsCallForwardInfo;

    .line 391
    const/4 v0, 0x0

    .line 393
    .local v0, "cfInfos":[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    if-eqz p1, :cond_9

    array-length v1, p1

    if-eqz v1, :cond_9

    .line 394
    array-length v1, p1

    new-array v0, v1, [Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    .line 397
    :cond_9
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v1

    .line 398
    .local v1, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_4c

    array-length v4, p1

    if-nez v4, :cond_17

    goto :goto_4c

    .line 405
    :cond_17
    const/4 v4, 0x0

    .local v4, "i":I
    array-length v5, p1

    .local v5, "s":I
    :goto_19
    if-ge v4, v5, :cond_52

    .line 406
    aget-object v6, p1, v4

    iget v6, v6, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mCondition:I

    if-nez v6, :cond_41

    aget-object v6, p1, v4

    iget v6, v6, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mServiceClass:I

    and-int/2addr v6, v3

    if-eqz v6, :cond_41

    .line 408
    if-eqz v1, :cond_41

    .line 409
    aget-object v6, p1, v4

    iget v6, v6, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mStatus:I

    if-ne v6, v3, :cond_32

    move v6, v3

    goto :goto_33

    :cond_32
    move v6, v2

    :goto_33
    aget-object v7, p1, v4

    iget-object v7, v7, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mNumber:Ljava/lang/String;

    invoke-virtual {p0, v1, v3, v6, v7}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V

    .line 411
    aget-object v6, p1, v4

    iget-object v6, v6, Lcom/mediatek/ims/MtkImsCallForwardInfo;->mTimeSlot:[J

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->saveTimeSlot([J)V

    .line 414
    :cond_41
    aget-object v6, p1, v4

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getMtkCallForwardInfo(Lcom/mediatek/ims/MtkImsCallForwardInfo;)Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    move-result-object v6

    aput-object v6, v0, v4

    .line 405
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    .line 399
    .end local v4    # "i":I
    .end local v5    # "s":I
    :cond_4c
    :goto_4c
    if-eqz v1, :cond_52

    .line 402
    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V

    .line 418
    :cond_52
    return-object v0
.end method

.method private blacklist isSsCdmaCsPreferred(I)Z
    .registers 7
    .param p1, "errerCode"    # I

    .line 599
    const/4 v0, 0x0

    .line 600
    .local v0, "result":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isC2kSupported()Z

    move-result v1

    .line 601
    .local v1, "c2kRat":Z
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isCdmaSubscriptionAppPresent()Z

    move-result v2

    .line 603
    .local v2, "c2kCardType":Z
    if-eqz v1, :cond_1c

    if-eqz v2, :cond_1c

    .line 604
    const v3, 0xf006

    if-eq p1, v3, :cond_1a

    const v3, 0xf007

    if-ne p1, v3, :cond_18

    goto :goto_1a

    :cond_18
    const/4 v3, 0x0

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 v3, 0x1

    :goto_1b
    move v0, v3

    .line 609
    :cond_1c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSsCdmaCsPreferred, c2kRat = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", c2kCardType = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", err = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", ret = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 613
    return v0
.end method

.method private blacklist isSupportCdma(I)Z
    .registers 7
    .param p1, "slotId"    # I

    .line 626
    const/4 v0, 0x0

    .line 627
    .local v0, "isSupportCdma":Z
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSupportCardType(I)[Ljava/lang/String;

    move-result-object v1

    .line 628
    .local v1, "type":[Ljava/lang/String;
    if-eqz v1, :cond_29

    .line 629
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    array-length v3, v1

    if-ge v2, v3, :cond_29

    .line 630
    const-string v3, "RUIM"

    aget-object v4, v1, v2

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    const-string v3, "CSIM"

    aget-object v4, v1, v2

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    goto :goto_27

    .line 629
    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 631
    :cond_27
    :goto_27
    const/4 v0, 0x1

    .line 632
    nop

    .line 637
    .end local v2    # "i":I
    :cond_29
    return v0
.end method

.method private blacklist isSupportImsEcc()Z
    .registers 2

    .line 797
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mCT:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isSupportImsEcc()Z

    move-result v0

    return v0
.end method

.method private blacklist registerForListenCarrierConfigChanged()V
    .registers 4

    .line 812
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mContext:Landroid/content/Context;

    if-nez v0, :cond_a

    .line 813
    const-string v0, "registerForListenCarrierConfigChanged failed"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 814
    return-void

    .line 816
    :cond_a
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 817
    .local v0, "intentfilter":Landroid/content/IntentFilter;
    const-string v1, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 818
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 819
    return-void
.end method


# virtual methods
.method protected blacklist IsWfcModeHomeForDomRoaming(Landroid/telephony/ServiceState;Lcom/android/ims/ImsManager;)Z
    .registers 8
    .param p1, "ss"    # Landroid/telephony/ServiceState;
    .param p2, "imsManager"    # Lcom/android/ims/ImsManager;

    .line 895
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mIsWfcModeHomeForDomRoaming:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3f

    .line 896
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceRoamingType()I

    move-result v0

    .line 897
    .local v0, "voiceRoamingType":I
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v2

    .line 899
    .local v2, "dataRoamingType":I
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mLastKnownRoamingState:Z

    if-eqz v3, :cond_3f

    const/4 v3, 0x2

    if-eq v0, v3, :cond_16

    if-ne v2, v3, :cond_3f

    .line 902
    :cond_16
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Convert new roaming to HOME if it\'s domestic roaming,  voiceRoamingType: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " dataRoamingType: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 906
    invoke-virtual {p2, v1}, Lcom/android/ims/ImsManager;->getWfcMode(Z)I

    move-result v3

    invoke-virtual {p2, v3, v1}, Lcom/android/ims/ImsManager;->setWfcMode(IZ)V

    .line 907
    const/4 v1, 0x1

    return v1

    .line 910
    .end local v0    # "voiceRoamingType":I
    .end local v2    # "dataRoamingType":I
    :cond_3f
    return v1
.end method

.method public bridge synthetic blacklist activateCellBroadcastSms(ILandroid/os/Message;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->activateCellBroadcastSms(ILandroid/os/Message;)V

    return-void
.end method

.method public bridge synthetic blacklist disableDataConnectivity()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->disableDataConnectivity()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist disableLocationUpdates()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->disableLocationUpdates()V

    return-void
.end method

.method public blacklist dispose()V
    .registers 3

    .line 168
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->dispose()V

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_e

    .line 170
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 172
    :cond_e
    return-void
.end method

.method public blacklist dumpPendingMmi()V
    .registers 5

    .line 185
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPendingMMIs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 186
    .local v0, "size":I
    if-nez v0, :cond_e

    .line 187
    const-string v1, "dumpPendingMmi: none"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 188
    return-void

    .line 190
    :cond_e
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_f
    if-ge v1, v0, :cond_30

    .line 191
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dumpPendingMmi: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPendingMMIs:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 190
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 193
    .end local v1    # "i":I
    :cond_30
    return-void
.end method

.method public bridge synthetic blacklist enableDataConnectivity()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->enableDataConnectivity()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist enableLocationUpdates()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->enableLocationUpdates()V

    return-void
.end method

.method public bridge synthetic blacklist getAvailableNetworks(Landroid/os/Message;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getAvailableNetworks(Landroid/os/Message;)V

    return-void
.end method

.method protected blacklist getCBTypeFromFacility(Ljava/lang/String;)I
    .registers 3
    .param p1, "facility"    # Ljava/lang/String;

    .line 267
    const-string v0, "ACR"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 268
    const/4 v0, 0x6

    return v0

    .line 271
    :cond_a
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCBTypeFromFacility(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected blacklist getCFReasonFromCondition(I)I
    .registers 3
    .param p1, "condition"    # I

    .line 216
    packed-switch p1, :pswitch_data_a

    .line 219
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCFReasonFromCondition(I)I

    move-result v0

    return v0

    .line 217
    :pswitch_8
    const/4 v0, 0x6

    return v0

    :pswitch_data_a
    .packed-switch 0x6
        :pswitch_8
    .end packed-switch
.end method

.method public blacklist getCallForwardInTimeSlot(ILandroid/os/Message;)V
    .registers 7
    .param p1, "commandInterfaceCFReason"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCallForwardInTimeSlot reason = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 328
    if-nez p1, :cond_39

    .line 330
    const-string v0, "requesting call forwarding in a time slot query."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 334
    const/16 v0, 0x6d

    invoke-virtual {p0, v0, p2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 337
    .local v0, "resp":Landroid/os/Message;
    :try_start_23
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mCT:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v1

    .line 338
    .local v1, "ut":Lcom/android/ims/ImsUtInterface;
    move-object v2, v1

    check-cast v2, Lcom/mediatek/ims/MtkImsUt;

    .line 339
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getConditionFromCFReason(I)I

    move-result v3

    .line 338
    invoke-virtual {v2, v3, v0}, Lcom/mediatek/ims/MtkImsUt;->queryCallForwardInTimeSlot(ILandroid/os/Message;)V
    :try_end_33
    .catch Lcom/android/ims/ImsException; {:try_start_23 .. :try_end_33} :catch_34

    .line 343
    .end local v1    # "ut":Lcom/android/ims/ImsUtInterface;
    goto :goto_3f

    .line 341
    :catch_34
    move-exception v1

    .line 342
    .local v1, "e":Lcom/android/ims/ImsException;
    invoke-virtual {p0, p2, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendErrorResponse(Landroid/os/Message;Ljava/lang/Throwable;)V

    goto :goto_3f

    .line 344
    .end local v0    # "resp":Landroid/os/Message;
    .end local v1    # "e":Lcom/android/ims/ImsException;
    :cond_39
    if-eqz p2, :cond_3f

    .line 345
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendErrorResponse(Landroid/os/Message;)V

    goto :goto_40

    .line 344
    :cond_3f
    :goto_3f
    nop

    .line 347
    :goto_40
    return-void
.end method

.method protected blacklist getCallForwardInfo(Landroid/telephony/ims/ImsCallForwardInfo;)Lcom/android/internal/telephony/CallForwardInfo;
    .registers 4
    .param p1, "info"    # Landroid/telephony/ims/ImsCallForwardInfo;

    .line 505
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCallForwardInfo(Landroid/telephony/ims/ImsCallForwardInfo;)Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v0

    .line 506
    .local v0, "cfInfo":Lcom/android/internal/telephony/CallForwardInfo;
    iget v1, p1, Landroid/telephony/ims/ImsCallForwardInfo;->mServiceClass:I

    iput v1, v0, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    .line 508
    return-object v0
.end method

.method public blacklist getCallForwardingOptionForServiceClass(IILandroid/os/Message;)V
    .registers 6
    .param p1, "commandInterfaceCFReason"    # I
    .param p2, "serviceClass"    # I
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCallForwardingOptionForServiceClass reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", service class= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 387
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallForwardingOption(IILandroid/os/Message;)V

    .line 388
    return-void
.end method

.method public bridge synthetic blacklist getCellBroadcastSmsConfig(Landroid/os/Message;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCellBroadcastSmsConfig(Landroid/os/Message;)V

    return-void
.end method

.method protected blacklist getCommandException(ILjava/lang/String;)Lcom/android/internal/telephony/CommandException;
    .registers 5
    .param p1, "code"    # I
    .param p2, "errorString"    # Ljava/lang/String;

    .line 442
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCommandException code= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", errorString= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 444
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    .line 446
    .local v0, "error":Lcom/android/internal/telephony/CommandException$Error;
    sparse-switch p1, :sswitch_data_5c

    goto :goto_56

    .line 494
    :sswitch_26
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_22:Lcom/android/internal/telephony/CommandException$Error;

    .line 495
    goto :goto_56

    .line 491
    :sswitch_29
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_23:Lcom/android/internal/telephony/CommandException$Error;

    .line 492
    goto :goto_56

    .line 488
    :sswitch_2c
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_24:Lcom/android/internal/telephony/CommandException$Error;

    .line 489
    goto :goto_56

    .line 485
    :sswitch_2f
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_6:Lcom/android/internal/telephony/CommandException$Error;

    .line 486
    goto :goto_56

    .line 482
    :sswitch_32
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_7:Lcom/android/internal/telephony/CommandException$Error;

    .line 483
    goto :goto_56

    .line 479
    :sswitch_35
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_25:Lcom/android/internal/telephony/CommandException$Error;

    .line 480
    goto :goto_56

    .line 475
    :sswitch_38
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_3:Lcom/android/internal/telephony/CommandException$Error;

    .line 476
    goto :goto_56

    .line 472
    :sswitch_3b
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OPERATION_NOT_ALLOWED:Lcom/android/internal/telephony/CommandException$Error;

    .line 473
    goto :goto_56

    .line 469
    :sswitch_3e
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->SS_MODIFIED_TO_DIAL_VIDEO:Lcom/android/internal/telephony/CommandException$Error;

    .line 470
    goto :goto_56

    .line 466
    :sswitch_41
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->SS_MODIFIED_TO_SS:Lcom/android/internal/telephony/CommandException$Error;

    .line 467
    goto :goto_56

    .line 463
    :sswitch_44
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->SS_MODIFIED_TO_USSD:Lcom/android/internal/telephony/CommandException$Error;

    .line 464
    goto :goto_56

    .line 460
    :sswitch_47
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->SS_MODIFIED_TO_DIAL:Lcom/android/internal/telephony/CommandException$Error;

    .line 461
    goto :goto_56

    .line 451
    :sswitch_4a
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->PASSWORD_INCORRECT:Lcom/android/internal/telephony/CommandException$Error;

    .line 452
    goto :goto_56

    .line 454
    :sswitch_4d
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->RADIO_NOT_AVAILABLE:Lcom/android/internal/telephony/CommandException$Error;

    .line 455
    goto :goto_56

    .line 448
    :sswitch_50
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    .line 449
    goto :goto_56

    .line 457
    :sswitch_53
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->FDN_CHECK_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    .line 458
    nop

    .line 500
    :goto_56
    new-instance v1, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v1, v0, p2}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    return-object v1

    :sswitch_data_5c
    .sparse-switch
        0xf1 -> :sswitch_53
        0x321 -> :sswitch_50
        0x322 -> :sswitch_4d
        0x335 -> :sswitch_4a
        0x336 -> :sswitch_47
        0x337 -> :sswitch_44
        0x338 -> :sswitch_41
        0x339 -> :sswitch_3e
        0xf006 -> :sswitch_3b
        0xf007 -> :sswitch_38
        0xf009 -> :sswitch_35
        0xf00a -> :sswitch_32
        0xf010 -> :sswitch_2f
        0xf011 -> :sswitch_2c
        0xf012 -> :sswitch_29
        0xf013 -> :sswitch_26
    .end sparse-switch
.end method

.method protected blacklist getConditionFromCFReason(I)I
    .registers 3
    .param p1, "reason"    # I

    .line 207
    packed-switch p1, :pswitch_data_a

    .line 210
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getConditionFromCFReason(I)I

    move-result v0

    return v0

    .line 208
    :pswitch_8
    const/4 v0, 0x6

    return v0

    :pswitch_data_a
    .packed-switch 0x6
        :pswitch_8
    .end packed-switch
.end method

.method public bridge synthetic blacklist getDataActivityState()I
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDataActivityState()I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist getDataRoamingEnabled()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDataRoamingEnabled()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist getDeviceId()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getDeviceSvn()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDeviceSvn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getEsn()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getEsn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getGroupIdLevel1()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getGroupIdLevel1()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getGroupIdLevel2()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getGroupIdLevel2()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getIccCard()Lcom/android/internal/telephony/IccCard;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getIccFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getIccFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getIccPhoneBookInterfaceManager()Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getIccPhoneBookInterfaceManager()Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getIccRecordsLoaded()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getIccRecordsLoaded()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist getIccSerialNumber()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getIccSerialNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getImei()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getImei()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getImeiType()I
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getImeiType()I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist getLine1AlphaTag()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getLine1AlphaTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getMeid()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getMeid()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getMessageWaitingIndicator()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getMessageWaitingIndicator()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist getPhoneType()I
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPhoneType()I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist getSignalStrength()Landroid/telephony/SignalStrength;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getSubscriberId()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getTerminalBasedCallWaitingState(Z)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getTerminalBasedCallWaitingState(Z)I

    move-result p1

    return p1
.end method

.method public blacklist getTimeSlot()[J
    .registers 15

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.vendor.radio.cfu.timeslot."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 300
    .local v0, "timeSlotKey":Ljava/lang/String;
    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 301
    .local v2, "timeSlotString":Ljava/lang/String;
    const/4 v3, 0x0

    .line 302
    .local v3, "timeSlot":[J
    if-eqz v2, :cond_6b

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b

    .line 303
    const-string v1, ","

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 304
    .local v1, "timeArray":[Ljava/lang/String;
    array-length v4, v1

    const/4 v5, 0x2

    if-ne v4, v5, :cond_6b

    .line 305
    new-array v3, v5, [J

    .line 306
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_31
    if-ge v4, v5, :cond_6b

    .line 307
    aget-object v6, v1, v4

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    aput-wide v6, v3, v4

    .line 308
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v6

    .line 309
    .local v6, "calenar":Ljava/util/Calendar;
    aget-wide v7, v3, v4

    invoke-virtual {v6, v7, v8}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 310
    const/16 v7, 0xb

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->get(I)I

    move-result v8

    .line 311
    .local v8, "hour":I
    const/16 v9, 0xc

    invoke-virtual {v6, v9}, Ljava/util/Calendar;->get(I)I

    move-result v10

    .line 312
    .local v10, "min":I
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v11

    invoke-static {v11}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v11

    .line 313
    .local v11, "calenar2":Ljava/util/Calendar;
    invoke-virtual {v11, v7, v8}, Ljava/util/Calendar;->set(II)V

    .line 314
    invoke-virtual {v11, v9, v10}, Ljava/util/Calendar;->set(II)V

    .line 315
    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    aput-wide v12, v3, v4

    .line 306
    .end local v6    # "calenar":Ljava/util/Calendar;
    .end local v8    # "hour":I
    .end local v10    # "min":I
    .end local v11    # "calenar2":Ljava/util/Calendar;
    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    .line 319
    .end local v1    # "timeArray":[Ljava/lang/String;
    .end local v4    # "i":I
    :cond_6b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "timeSlot = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v3}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 320
    return-object v3
.end method

.method public bridge synthetic blacklist getVoiceMailAlphaTag()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getVoiceMailAlphaTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist getVoiceMailNumber()Ljava/lang/String;
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getVoiceMailNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist handleCbQueryResult([Landroid/telephony/ims/ImsSsInfo;)[I
    .registers 5
    .param p1, "infos"    # [Landroid/telephony/ims/ImsSsInfo;

    .line 583
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 591
    .local v0, "cbInfos":[I
    const/4 v1, 0x0

    aget-object v2, p1, v1

    iget v2, v2, Landroid/telephony/ims/ImsSsInfo;->mStatus:I

    aput v2, v0, v1

    .line 593
    return-object v0
.end method

.method public blacklist handleCfQueryResult([Landroid/telephony/ims/ImsCallForwardInfo;I)[Lcom/android/internal/telephony/CallForwardInfo;
    .registers 14
    .param p1, "infos"    # [Landroid/telephony/ims/ImsCallForwardInfo;
    .param p2, "sc"    # I

    .line 512
    const/4 v0, 0x0

    .line 514
    .local v0, "cfInfos":[Lcom/android/internal/telephony/CallForwardInfo;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleCfQueryResult, sc:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 515
    if-eqz p1, :cond_1f

    array-length v1, p1

    if-eqz v1, :cond_1f

    .line 516
    array-length v1, p1

    new-array v0, v1, [Lcom/android/internal/telephony/CallForwardInfo;

    .line 519
    :cond_1f
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_ca

    array-length v3, p1

    if-nez v3, :cond_28

    goto/16 :goto_ca

    .line 524
    :cond_28
    const/4 v3, -0x1

    .line 525
    .local v3, "voiceIndex":I
    const/4 v4, -0x1

    .line 526
    .local v4, "videoIndex":I
    const/4 v5, 0x0

    .line 528
    .local v5, "hasVideo":Z
    if-eqz p2, :cond_35

    and-int/lit8 v6, p2, 0x10

    if-nez v6, :cond_35

    and-int/lit16 v6, p2, 0x200

    if-eqz v6, :cond_36

    .line 531
    :cond_35
    const/4 v5, 0x1

    .line 534
    :cond_36
    const/4 v6, 0x0

    .local v6, "i":I
    array-length v7, p1

    .local v7, "s":I
    :goto_38
    if-ge v6, v7, :cond_b0

    .line 535
    aget-object v8, p1, v6

    iget v8, v8, Landroid/telephony/ims/ImsCallForwardInfo;->mCondition:I

    if-nez v8, :cond_5c

    aget-object v8, p1, v6

    iget v8, v8, Landroid/telephony/ims/ImsCallForwardInfo;->mServiceClass:I

    and-int/2addr v8, v2

    if-eqz v8, :cond_5c

    .line 537
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v8

    aget-object v9, p1, v6

    iget v9, v9, Landroid/telephony/ims/ImsCallForwardInfo;->mStatus:I

    if-ne v9, v2, :cond_53

    move v9, v2

    goto :goto_54

    :cond_53
    move v9, v1

    :goto_54
    aget-object v10, p1, v6

    iget-object v10, v10, Landroid/telephony/ims/ImsCallForwardInfo;->mNumber:Ljava/lang/String;

    invoke-virtual {p0, v8, v2, v9, v10}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V

    .line 539
    move v3, v6

    .line 541
    :cond_5c
    aget-object v8, p1, v6

    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallForwardInfo(Landroid/telephony/ims/ImsCallForwardInfo;)Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v8

    aput-object v8, v0, v6

    .line 542
    if-eqz v5, :cond_ad

    .line 543
    aget-object v8, v0, v6

    iget v8, v8, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    and-int/lit8 v8, v8, 0x10

    if-eqz v8, :cond_8e

    .line 545
    aget-object v8, v0, v6

    iget v9, v8, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    or-int/lit16 v9, v9, 0x200

    iput v9, v8, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    .line 546
    move v4, v6

    .line 547
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleCfQueryResult, add SERVICE_CLASS_VIDEO, index="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    goto :goto_ad

    .line 548
    :cond_8e
    aget-object v8, v0, v6

    iget v8, v8, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    and-int/lit16 v8, v8, 0x200

    if-eqz v8, :cond_ad

    .line 550
    move v4, v6

    .line 551
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleCfQueryResult, SERVICE_CLASS_VIDEO, index="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 534
    :cond_ad
    :goto_ad
    add-int/lit8 v6, v6, 0x1

    goto :goto_38

    .line 556
    .end local v6    # "i":I
    .end local v7    # "s":I
    :cond_b0
    if-eqz p2, :cond_d2

    .line 557
    if-ne p2, v2, :cond_bd

    .line 559
    if-ltz v3, :cond_d2

    .line 560
    new-array v2, v2, [Lcom/android/internal/telephony/CallForwardInfo;

    .line 561
    .local v2, "scCfInfosIndex":[Lcom/android/internal/telephony/CallForwardInfo;
    aget-object v6, v0, v3

    aput-object v6, v2, v1

    .line 563
    return-object v2

    .line 565
    .end local v2    # "scCfInfosIndex":[Lcom/android/internal/telephony/CallForwardInfo;
    :cond_bd
    const/16 v6, 0x210

    if-ne p2, v6, :cond_d2

    .line 568
    if-ltz v4, :cond_d2

    .line 569
    new-array v2, v2, [Lcom/android/internal/telephony/CallForwardInfo;

    .line 570
    .restart local v2    # "scCfInfosIndex":[Lcom/android/internal/telephony/CallForwardInfo;
    aget-object v6, v0, v4

    aput-object v6, v2, v1

    .line 572
    return-object v2

    .line 522
    .end local v2    # "scCfInfosIndex":[Lcom/android/internal/telephony/CallForwardInfo;
    .end local v3    # "voiceIndex":I
    .end local v4    # "videoIndex":I
    .end local v5    # "hasVideo":Z
    :cond_ca
    :goto_ca
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v2, v1, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V

    .line 578
    :cond_d2
    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 14
    .param p1, "msg"    # Landroid/os/Message;

    .line 643
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 645
    .local v0, "ar":Landroid/os/AsyncResult;
    const/4 v1, 0x0

    .line 646
    .local v1, "ss":Lcom/android/internal/telephony/imsphone/ImsPhone$SS;
    if-eqz v0, :cond_12

    iget-object v2, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    instance-of v2, v2, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;

    if-eqz v2, :cond_12

    .line 647
    iget-object v2, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v1, v2

    check-cast v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;

    .line 650
    :cond_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Mtk handleMessage what="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 653
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0xc

    const/4 v4, 0x0

    if-eq v2, v3, :cond_43

    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0xd

    if-eq v2, v3, :cond_43

    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x4e

    if-eq v2, v3, :cond_43

    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x4f

    if-ne v2, v3, :cond_71

    .line 657
    :cond_43
    if-eqz v0, :cond_71

    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v2, v2, Lcom/android/ims/ImsException;

    if-eqz v2, :cond_71

    .line 658
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 659
    .local v2, "e":Ljava/lang/Throwable;
    const-string v3, "SS IMS exception"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 660
    if-eqz v1, :cond_71

    move-object v3, v2

    check-cast v3, Lcom/android/ims/ImsException;

    invoke-virtual {v3}, Lcom/android/ims/ImsException;->getCode()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isSsCdmaCsPreferred(I)Z

    move-result v3

    if-eqz v3, :cond_71

    .line 661
    new-instance v3, Lcom/android/ims/ImsException;

    const-string v5, "Preferred CDMA dialing method"

    const/16 v6, 0x92

    invoke-direct {v3, v5, v6}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    move-object v2, v3

    .line 663
    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendResponseOrRetryOnCsfbSs(Lcom/android/internal/telephony/imsphone/ImsPhone$SS;ILjava/lang/Throwable;Ljava/lang/Object;)V

    .line 664
    return-void

    .line 670
    .end local v2    # "e":Ljava/lang/Throwable;
    :cond_71
    iget v2, p1, Landroid/os/Message;->what:I

    const v3, 0xf006

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v2, :sswitch_data_188

    .line 772
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_186

    .line 728
    :sswitch_80
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v2

    .line 729
    .local v2, "records":Lcom/android/internal/telephony/uicc/IccRecords;
    iget-object v7, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v7, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;

    .line 730
    .local v7, "cfEx":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;
    iget-boolean v8, v7, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;->mIsCfu:Z

    if-eqz v8, :cond_a7

    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v8, :cond_a7

    if-eqz v2, :cond_a7

    .line 731
    iget v8, p1, Landroid/os/Message;->arg1:I

    .line 732
    .local v8, "cfAction":I
    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isCfEnable(I)Z

    move-result v9

    .line 734
    .local v9, "cfEnable":I
    if-ne v9, v6, :cond_9d

    move v5, v6

    :cond_9d
    iget-object v10, v7, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;->mSetCfNumber:Ljava/lang/String;

    invoke-virtual {p0, v2, v6, v5, v10}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V

    .line 735
    iget-object v5, v7, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;->mSetTimeSlot:[J

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->saveTimeSlot([J)V

    .line 738
    .end local v8    # "cfAction":I
    .end local v9    # "cfEnable":I
    :cond_a7
    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v5, :cond_cf

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v5, v5, Lcom/android/ims/ImsException;

    if-eqz v5, :cond_cf

    .line 739
    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v5, Lcom/android/ims/ImsException;

    .line 740
    .local v5, "imsException":Lcom/android/ims/ImsException;
    if-eqz v5, :cond_cf

    invoke-virtual {v5}, Lcom/android/ims/ImsException;->getCode()I

    move-result v6

    if-ne v6, v3, :cond_cf

    .line 742
    iget-object v3, v7, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;->mOnComplete:Landroid/os/Message;

    .line 743
    .local v3, "resp":Landroid/os/Message;
    if-eqz v3, :cond_cf

    .line 744
    new-instance v6, Lcom/android/internal/telephony/CommandException;

    sget-object v8, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v6, v8}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    invoke-static {v3, v4, v6}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 746
    invoke-virtual {v3}, Landroid/os/Message;->sendToTarget()V

    .line 747
    return-void

    .line 751
    .end local v3    # "resp":Landroid/os/Message;
    .end local v5    # "imsException":Lcom/android/ims/ImsException;
    :cond_cf
    iget-object v3, v7, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;->mOnComplete:Landroid/os/Message;

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, v3, v4, v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendResponse(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 752
    goto/16 :goto_186

    .line 705
    .end local v2    # "records":Lcom/android/internal/telephony/uicc/IccRecords;
    .end local v7    # "cfEx":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;
    :sswitch_d8
    const/4 v2, 0x0

    .line 706
    .local v2, "mtkCfInfos":[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v4, :cond_e5

    .line 707
    iget-object v4, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, [Lcom/mediatek/ims/MtkImsCallForwardInfo;

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->handleCfInTimeSlotQueryResult([Lcom/mediatek/ims/MtkImsCallForwardInfo;)[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    move-result-object v2

    .line 711
    :cond_e5
    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v4, :cond_10f

    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v4, v4, Lcom/android/ims/ImsException;

    if-eqz v4, :cond_10f

    .line 712
    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v4, Lcom/android/ims/ImsException;

    .line 713
    .local v4, "imsException":Lcom/android/ims/ImsException;
    if-eqz v4, :cond_10f

    invoke-virtual {v4}, Lcom/android/ims/ImsException;->getCode()I

    move-result v5

    if-ne v5, v3, :cond_10f

    .line 715
    iget-object v3, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Message;

    .line 716
    .restart local v3    # "resp":Landroid/os/Message;
    if-eqz v3, :cond_10f

    .line 717
    new-instance v5, Lcom/android/internal/telephony/CommandException;

    sget-object v6, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v5, v6}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    invoke-static {v3, v2, v5}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 719
    invoke-virtual {v3}, Landroid/os/Message;->sendToTarget()V

    .line 720
    return-void

    .line 724
    .end local v3    # "resp":Landroid/os/Message;
    .end local v4    # "imsException":Lcom/android/ims/ImsException;
    :cond_10f
    iget-object v3, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Message;

    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, v3, v2, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendResponse(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 725
    goto/16 :goto_186

    .line 757
    .end local v2    # "mtkCfInfos":[Lcom/mediatek/internal/telephony/MtkCallForwardInfo;
    :sswitch_11a
    const/4 v2, 0x0

    .line 758
    .local v2, "ssInfos":[I
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_127

    .line 759
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [Landroid/telephony/ims/ImsSsInfo;

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->handleCbQueryResult([Landroid/telephony/ims/ImsSsInfo;)[I

    move-result-object v2

    .line 761
    :cond_127
    iget-object v3, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, v3, v2, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendResponse(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 763
    .end local v2    # "ssInfos":[I
    goto :goto_186

    .line 767
    :sswitch_12f
    iget-object v2, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, v2, v4, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendResponse(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 769
    goto :goto_186

    .line 697
    :sswitch_137
    const/4 v2, 0x0

    .line 698
    .local v2, "cfInfos":[Lcom/android/internal/telephony/CallForwardInfo;
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_146

    .line 699
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [Landroid/telephony/ims/ImsCallForwardInfo;

    iget v4, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mServiceClass:I

    invoke-virtual {p0, v3, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->handleCfQueryResult([Landroid/telephony/ims/ImsCallForwardInfo;I)[Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v2

    .line 701
    :cond_146
    iget-object v3, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, v3, v2, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendResponse(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 702
    goto :goto_186

    .line 673
    .end local v2    # "cfInfos":[Lcom/android/internal/telephony/CallForwardInfo;
    :sswitch_14e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v2

    .line 674
    .local v2, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    iget v3, p1, Landroid/os/Message;->arg1:I

    .line 675
    .local v3, "cfAction":I
    iget v7, p1, Landroid/os/Message;->arg2:I

    .line 676
    .local v7, "cfReason":I
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isCfEnable(I)Z

    move-result v8

    .line 678
    .local v8, "cfEnable":I
    const/4 v9, 0x0

    .line 679
    .local v9, "isCfu":Z
    const/4 v10, -0x1

    .line 681
    .local v10, "serviceClass":I
    if-eqz v1, :cond_16a

    .line 682
    iget v11, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mCfReason:I

    if-nez v11, :cond_166

    move v11, v6

    goto :goto_167

    :cond_166
    move v11, v5

    :goto_167
    move v9, v11

    .line 683
    iget v10, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mServiceClass:I

    .line 686
    :cond_16a
    if-eqz v9, :cond_17e

    iget-object v11, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v11, :cond_17e

    if-eqz v2, :cond_17e

    .line 687
    and-int/lit8 v11, v10, 0x1

    if-eqz v11, :cond_17e

    .line 688
    if-ne v8, v6, :cond_179

    move v5, v6

    :cond_179
    iget-object v11, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mDialingNumber:Ljava/lang/String;

    invoke-virtual {p0, v2, v6, v5, v11}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V

    .line 692
    :cond_17e
    iget-object v5, v1, Lcom/android/internal/telephony/imsphone/ImsPhone$SS;->mOnComplete:Landroid/os/Message;

    iget-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, v5, v4, v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendResponse(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 694
    .end local v2    # "r":Lcom/android/internal/telephony/uicc/IccRecords;
    .end local v3    # "cfAction":I
    .end local v7    # "cfReason":I
    .end local v8    # "cfEnable":I
    .end local v9    # "isCfu":Z
    .end local v10    # "serviceClass":I
    nop

    .line 775
    :goto_186
    return-void

    nop

    :sswitch_data_188
    .sparse-switch
        0xc -> :sswitch_14e
        0xd -> :sswitch_137
        0x4c -> :sswitch_12f
        0x4d -> :sswitch_11a
        0x6d -> :sswitch_d8
        0x6e -> :sswitch_80
    .end sparse-switch
.end method

.method public bridge synthetic blacklist handlePinMmi(Ljava/lang/String;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->handlePinMmi(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public blacklist hangupAll()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 177
    const-string v0, "hangupAll"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 179
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mCT:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->hangupAll()V

    .line 180
    return-void
.end method

.method public blacklist isCdmaSubscriptionAppPresent()Z
    .registers 4

    .line 619
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPhoneId:I

    .line 620
    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccCardApplication(II)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v0

    .line 621
    .local v0, "cdmaApplication":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_CSIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    if-eq v1, v2, :cond_1d

    .line 622
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_RUIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    if-ne v1, v2, :cond_1f

    :cond_1d
    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    .line 621
    :goto_20
    return v1
.end method

.method public bridge synthetic blacklist isDataAllowed()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isDataAllowed()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist isUserDataEnabled()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isUserDataEnabled()Z

    move-result v0

    return v0
.end method

.method protected blacklist isValidCommandInterfaceCFReason(I)Z
    .registers 3
    .param p1, "commandInterfaceCFReason"    # I

    .line 197
    packed-switch p1, :pswitch_data_a

    .line 201
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isValidCommandInterfaceCFReason(I)Z

    move-result v0

    return v0

    .line 199
    :pswitch_8
    const/4 v0, 0x1

    return v0

    :pswitch_data_a
    .packed-switch 0x6
        :pswitch_8
    .end packed-switch
.end method

.method public bridge synthetic blacklist migrateFrom(Lcom/android/internal/telephony/Phone;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->migrateFrom(Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method protected blacklist needNotifySrvccState()Z
    .registers 2

    .line 890
    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic blacklist needsOtaServiceProvisioning()Z
    .registers 2

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->needsOtaServiceProvisioning()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist notifyCallForwardingIndicator()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifyCallForwardingIndicator()V

    return-void
.end method

.method public bridge synthetic blacklist notifyDisconnect(Lcom/android/internal/telephony/Connection;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifyDisconnect(Lcom/android/internal/telephony/Connection;)V

    return-void
.end method

.method public bridge synthetic blacklist notifyImsReason(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifyImsReason(Landroid/telephony/ims/ImsReasonInfo;)V

    return-void
.end method

.method public bridge synthetic blacklist notifyPhoneStateChanged()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifyPhoneStateChanged()V

    return-void
.end method

.method public bridge synthetic blacklist notifyPreciseCallStateChanged()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifyPreciseCallStateChanged()V

    return-void
.end method

.method public bridge synthetic blacklist notifyPreciseCallStateToNotifier()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifyPreciseCallStateToNotifier()V

    return-void
.end method

.method public bridge synthetic blacklist notifySuppServiceFailed(Lcom/android/internal/telephony/PhoneInternalInterface$SuppService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifySuppServiceFailed(Lcom/android/internal/telephony/PhoneInternalInterface$SuppService;)V

    return-void
.end method

.method public bridge synthetic blacklist onCallQualityChanged(Landroid/telephony/CallQuality;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->onCallQualityChanged(Landroid/telephony/CallQuality;I)V

    return-void
.end method

.method public bridge synthetic blacklist onMediaQualityStatusChanged(Landroid/telephony/ims/MediaQualityStatus;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->onMediaQualityStatusChanged(Landroid/telephony/ims/MediaQualityStatus;)V

    return-void
.end method

.method public bridge synthetic blacklist onTtyModeReceived(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->onTtyModeReceived(I)V

    return-void
.end method

.method public bridge synthetic blacklist registerForOnHoldTone(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->registerForOnHoldTone(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic blacklist registerForRingbackTone(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->registerForRingbackTone(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic blacklist registerForTtyModeReceived(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->registerForTtyModeReceived(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist saveTimeSlot([J)V
    .registers 7
    .param p1, "timeSlot"    # [J

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.vendor.radio.cfu.timeslot."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 290
    .local v0, "timeSlotKey":Ljava/lang/String;
    const-string v1, ""

    .line 291
    .local v1, "timeSlotString":Ljava/lang/String;
    if-eqz p1, :cond_42

    array-length v2, p1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_42

    .line 292
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    aget-wide v3, p1, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-wide v3, p1, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 294
    :cond_42
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "timeSlotString = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 296
    return-void
.end method

.method public bridge synthetic blacklist selectNetworkManually(Lcom/android/internal/telephony/OperatorInfo;ZLandroid/os/Message;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->selectNetworkManually(Lcom/android/internal/telephony/OperatorInfo;ZLandroid/os/Message;)V

    return-void
.end method

.method public blacklist sendUssdResponse(Ljava/lang/String;)V
    .registers 2
    .param p1, "ussdMessge"    # Ljava/lang/String;

    .line 436
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->dumpPendingMmi()V

    .line 437
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->sendUssdResponse(Ljava/lang/String;)V

    .line 438
    return-void
.end method

.method public blacklist setCallForwardInTimeSlot(IILjava/lang/String;I[JLandroid/os/Message;)V
    .registers 23
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "timerSeconds"    # I
    .param p5, "timeSlot"    # [J
    .param p6, "onComplete"    # Landroid/os/Message;

    .line 356
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setCallForwardInTimeSlot action = "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", reason = "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 359
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isValidCommandInterfaceCFAction(I)Z

    move-result v0

    if-eqz v0, :cond_63

    if-nez v3, :cond_63

    .line 362
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;

    const/4 v5, 0x1

    move-object/from16 v13, p3

    move-object/from16 v14, p5

    invoke-direct {v0, v13, v14, v5, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;-><init>(Ljava/lang/String;[JZLandroid/os/Message;)V

    move-object v5, v0

    .line 363
    .local v5, "cfEx":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;
    const/16 v0, 0x6e

    const/4 v6, 0x0

    invoke-virtual {v1, v0, v2, v6, v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v15

    .line 367
    .local v15, "resp":Landroid/os/Message;
    :try_start_42
    iget-object v0, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mCT:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    .line 368
    .local v0, "ut":Lcom/android/ims/ImsUtInterface;
    move-object v6, v0

    check-cast v6, Lcom/mediatek/ims/MtkImsUt;

    .line 369
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getActionFromCFAction(I)I

    move-result v7

    .line 370
    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getConditionFromCFReason(I)I

    move-result v8

    .line 368
    move-object/from16 v9, p3

    move/from16 v10, p4

    move-object/from16 v11, p5

    move-object v12, v15

    invoke-virtual/range {v6 .. v12}, Lcom/mediatek/ims/MtkImsUt;->updateCallForwardInTimeSlot(IILjava/lang/String;I[JLandroid/os/Message;)V
    :try_end_5d
    .catch Lcom/android/ims/ImsException; {:try_start_42 .. :try_end_5d} :catch_5e

    .line 377
    .end local v0    # "ut":Lcom/android/ims/ImsUtInterface;
    goto :goto_6d

    .line 375
    :catch_5e
    move-exception v0

    .line 376
    .local v0, "e":Lcom/android/ims/ImsException;
    invoke-virtual {v1, v4, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendErrorResponse(Landroid/os/Message;Ljava/lang/Throwable;)V

    goto :goto_6d

    .line 359
    .end local v0    # "e":Lcom/android/ims/ImsException;
    .end local v5    # "cfEx":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone$CfEx;
    .end local v15    # "resp":Landroid/os/Message;
    :cond_63
    move-object/from16 v13, p3

    move-object/from16 v14, p5

    .line 378
    if-eqz v4, :cond_6d

    .line 379
    invoke-virtual {v1, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendErrorResponse(Landroid/os/Message;)V

    goto :goto_6e

    .line 378
    :cond_6d
    :goto_6d
    nop

    .line 381
    :goto_6e
    return-void
.end method

.method public blacklist setCallForwardingOption(IILjava/lang/String;IILandroid/os/Message;)V
    .registers 9
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "serviceClass"    # I
    .param p5, "timerSeconds"    # I
    .param p6, "onComplete"    # Landroid/os/Message;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCallForwardingOption action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " serviceClass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 257
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isValidCommandInterfaceCFAction(I)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 258
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isValidCommandInterfaceCFReason(I)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 259
    invoke-super/range {p0 .. p6}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setCallForwardingOption(IILjava/lang/String;IILandroid/os/Message;)V

    goto :goto_3f

    .line 261
    :cond_3a
    if-eqz p6, :cond_3f

    .line 262
    invoke-virtual {p0, p6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->sendErrorResponse(Landroid/os/Message;)V

    .line 264
    :cond_3f
    :goto_3f
    return-void
.end method

.method public bridge synthetic blacklist setCellBroadcastSmsConfig([ILandroid/os/Message;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setCellBroadcastSmsConfig([ILandroid/os/Message;)V

    return-void
.end method

.method public bridge synthetic blacklist setDataRoamingEnabled(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setDataRoamingEnabled(Z)V

    return-void
.end method

.method public bridge synthetic blacklist setLine1Number(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)Z
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setLine1Number(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic blacklist setNetworkSelectionModeAutomatic(Landroid/os/Message;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setNetworkSelectionModeAutomatic(Landroid/os/Message;)V

    return-void
.end method

.method public bridge synthetic blacklist setRadioPower(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setRadioPower(Z)V

    return-void
.end method

.method public blacklist setServiceState(I)V
    .registers 7
    .param p1, "state"    # I

    .line 781
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setServiceState(I)V

    .line 782
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->updateIsEmergencyOnly()V

    .line 784
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isImsRegistered()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 785
    const-string v0, "wifi_calling"

    .line 786
    .local v0, "notificationTag":Ljava/lang/String;
    const/4 v1, 0x1

    .line 788
    .local v1, "notificationId":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mContext:Landroid/content/Context;

    .line 789
    const-string v3, "notification"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 791
    .local v2, "notificationManager":Landroid/app/NotificationManager;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isImsRegistered: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isImsRegistered()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MtkImsPhone"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    const-string v3, "wifi_calling"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    .line 794
    .end local v0    # "notificationTag":Ljava/lang/String;
    .end local v1    # "notificationId":I
    .end local v2    # "notificationManager":Landroid/app/NotificationManager;
    :cond_3b
    return-void
.end method

.method public bridge synthetic blacklist setTerminalBasedCallWaitingSupported(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setTerminalBasedCallWaitingSupported(Z)V

    return-void
.end method

.method public blacklist setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V
    .registers 8
    .param p1, "r"    # Lcom/android/internal/telephony/uicc/IccRecords;
    .param p2, "line"    # I
    .param p3, "enable"    # Z
    .param p4, "number"    # Ljava/lang/String;

    .line 873
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setVoiceCallForwardingFlag(Lcom/android/internal/telephony/uicc/IccRecords;IZLjava/lang/String;)V

    .line 874
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_33

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 876
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 877
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    .line 878
    .local v0, "uiccCtl":Lcom/android/internal/telephony/uicc/UiccController;
    if-eqz v0, :cond_2e

    .line 879
    iget v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mPhoneId:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v1

    .line 880
    .local v1, "record":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eqz v1, :cond_2e

    .line 881
    invoke-virtual {v1, p2, p3, p4}, Lcom/android/internal/telephony/uicc/IccRecords;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 884
    .end local v1    # "record":Lcom/android/internal/telephony/uicc/IccRecords;
    :cond_2e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->notifyCallForwardingIndicator()V

    .line 886
    .end local v0    # "uiccCtl":Lcom/android/internal/telephony/uicc/UiccController;
    :cond_33
    return-void
.end method

.method public bridge synthetic blacklist setVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public bridge synthetic blacklist startNetworkScan(Landroid/telephony/NetworkScanRequest;Landroid/os/Message;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->startNetworkScan(Landroid/telephony/NetworkScanRequest;Landroid/os/Message;)V

    return-void
.end method

.method public bridge synthetic blacklist startOnHoldTone(Lcom/android/internal/telephony/Connection;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->startOnHoldTone(Lcom/android/internal/telephony/Connection;)V

    return-void
.end method

.method public bridge synthetic blacklist startRingbackTone()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->startRingbackTone()V

    return-void
.end method

.method public bridge synthetic blacklist stopNetworkScan(Landroid/os/Message;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->stopNetworkScan(Landroid/os/Message;)V

    return-void
.end method

.method public bridge synthetic blacklist stopOnHoldTone(Lcom/android/internal/telephony/Connection;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->stopOnHoldTone(Lcom/android/internal/telephony/Connection;)V

    return-void
.end method

.method public bridge synthetic blacklist stopRingbackTone()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->stopRingbackTone()V

    return-void
.end method

.method public bridge synthetic blacklist unregisterForOnHoldTone(Landroid/os/Handler;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->unregisterForOnHoldTone(Landroid/os/Handler;)V

    return-void
.end method

.method public bridge synthetic blacklist unregisterForRingbackTone(Landroid/os/Handler;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->unregisterForRingbackTone(Landroid/os/Handler;)V

    return-void
.end method

.method public bridge synthetic blacklist unregisterForTtyModeReceived(Landroid/os/Handler;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 126
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->unregisterForTtyModeReceived(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist updateIsEmergencyOnly()V
    .registers 4

    .line 801
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    .line 802
    .local v0, "ss":Landroid/telephony/ServiceState;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateIsEmergencyOnly() sst: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " supportImsEcc: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 803
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isSupportImsEcc()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 802
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 804
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3f

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->isSupportImsEcc()Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 805
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v1, v2}, Landroid/telephony/ServiceState;->setEmergencyOnly(Z)V

    goto :goto_45

    .line 807
    :cond_3f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mSS:Landroid/telephony/ServiceState;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/telephony/ServiceState;->setEmergencyOnly(Z)V

    .line 809
    :goto_45
    return-void
.end method

.method protected blacklist updateLastKnownRoamingState(Z)V
    .registers 4
    .param p1, "roamingState"    # Z

    .line 915
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mLastKnownRoamingState:Z

    .line 916
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateRoamingState mLastKnownRoamingState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->mLastKnownRoamingState:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->logd(Ljava/lang/String;)V

    .line 917
    return-void
.end method

.method public bridge synthetic blacklist updateServiceLocation()V
    .registers 1

    .line 126
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->updateServiceLocation()V

    return-void
.end method
