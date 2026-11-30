.class public Lcom/mediatek/internal/telephony/MtkSuppServHelper;
.super Landroid/os/Handler;
.source "MtkSuppServHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;,
        Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;
    }
.end annotation


# static fields
.field private static final blacklist ACTION_SYSTEM_UPDATE_SUCCESSFUL:Ljava/lang/String; = "com.mediatek.systemupdate.UPDATE_SUCCESSFUL"

.field private static final blacklist CFU_QUERY_WHEN_IMS_REGISTERED_DEFAULT:Z = false

.field private static final blacklist CFU_SETTING_ALWAYS_NOT_QUERY:Ljava/lang/String; = "1"

.field private static final blacklist CFU_SETTING_ALWAYS_QUERY:Ljava/lang/String; = "2"

.field private static final blacklist CFU_SETTING_DEFAULT:Ljava/lang/String; = "0"

.field private static final blacklist CFU_SETTING_QUERY_IF_EFCFIS_INVALID:Ljava/lang/String; = "3"

.field private static final blacklist CONNECTOR_RETRY_DELAY_MS:I = 0x1388

.field private static final blacklist DBG:Z = true

.field private static final blacklist EFCFIS_STATUS_INVALID:I = 0x3

.field private static final blacklist EFCFIS_STATUS_NOT_READY:I = 0x0

.field private static final blacklist EFCFIS_STATUS_VALID:I = 0x2

.field private static final blacklist EVENT_CALL_FORWARDING_STATUS_FROM_MD:I = 0x6

.field private static final blacklist EVENT_CARRIER_CONFIG_LOADED:I = 0xf

.field private static final blacklist EVENT_CFU_STATUS_FROM_MD:I = 0x8

.field public static final blacklist EVENT_CLEAN_CFU_STATUS:I = 0x10

.field private static final blacklist EVENT_DATA_CONNECTION_ATTACHED:I = 0x2

.field private static final blacklist EVENT_DATA_CONNECTION_DETACHED:I = 0x3

.field private static final blacklist EVENT_GET_CALL_FORWARD_BY_GSM_DONE:I = 0x4

.field private static final blacklist EVENT_GET_CALL_FORWARD_BY_IMS_DONE:I = 0x5

.field private static final blacklist EVENT_GET_CALL_FORWARD_TIME_SLOT_BY_GSM_DONE:I = 0xa

.field private static final blacklist EVENT_GET_CALL_FORWARD_TIME_SLOT_BY_IMS_DONE:I = 0xb

.field private static final blacklist EVENT_ICCRECORDS_READY:I = 0x1

.field private static final blacklist EVENT_ICC_CHANGED:I = 0xd

.field private static final blacklist EVENT_QUERY_CFU_OVER_CS:I = 0x7

.field private static final blacklist EVENT_QUERY_CFU_OVER_CS_AFTER_DATA_NOT_ATTACHED:I = 0xe

.field private static final blacklist EVENT_REGISTERED_TO_NETWORK:I = 0x0

.field private static final blacklist EVENT_SIM_RECORDS_LOADED:I = 0xc

.field private static final blacklist EVENT_SS_RESET:I = 0x9

.field private static final blacklist IMS_NOT_QUERY_YET:Ljava/lang/String; = "1"

.field private static final blacklist IMS_NO_NEED_QUERY:Ljava/lang/String; = "0"

.field private static final blacklist IMS_QUERY_DONE:Ljava/lang/String; = "2"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkSuppServHelper"

.field private static final blacklist QUERY_OVER_GSM:I = 0x0

.field private static final blacklist QUERY_OVER_GSM_OVER_UT:I = 0x1

.field private static final blacklist QUERY_OVER_IMS:I = 0x2

.field private static final blacklist SDBG:Z

.field private static final blacklist SIM_CHANGED:Ljava/lang/String; = "1"

.field private static final blacklist SIM_NO_CHANGED:Ljava/lang/String; = "0"

.field private static final blacklist TASK_CLEAN_CFU_STATUS:I = 0x4

.field private static final blacklist TASK_QUERY_CFU:I = 0x0

.field private static final blacklist TASK_QUERY_CFU_OVER_GSM:I = 0x1

.field private static final blacklist TASK_QUERY_CFU_OVER_IMS:I = 0x2

.field private static final blacklist TASK_SET_CW_STATUS:I = 0x5

.field private static final blacklist TASK_TIME_SLOT_FAILED:I = 0x3

.field private static final blacklist TIMER_FOR_RETRY_QUERY_CFU:I = 0x4e20

.field private static final blacklist TIMER_FOR_WAIT_DATA_ATTACHED:I = 0x4e20

.field private static final blacklist VDBG:Z


# instance fields
.field private blacklist mAttached:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private blacklist mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mCarrierConfigLoaded:Z

.field private blacklist mConnectorRunnable:Ljava/lang/Runnable;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mExecutor:Landroid/os/HandlerExecutor;

.field private blacklist mImsManager:Lcom/android/ims/ImsManager;

.field private final blacklist mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

.field private blacklist mMtkSuppServHelper:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

.field private blacklist mNeeedSyncForOTA:I

.field private blacklist mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

.field private blacklist mSimRecordsLoaded:Z

.field private blacklist mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

.field private blacklist mUiccController:Lcom/android/internal/telephony/uicc/UiccController;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mhandleSubinfoUpdate(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->handleSubinfoUpdate()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$misSupportSuppServUTTest(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isSupportSuppServUTTest()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mlogd(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmakeMtkSuppServUtTest(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Landroid/content/Intent;)Lcom/mediatek/internal/telephony/MtkSuppServUtTest;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->makeMtkSuppServUtTest(Landroid/content/Intent;)Lcom/mediatek/internal/telephony/MtkSuppServUtTest;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mtaskDone(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->taskDone()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 124
    nop

    .line 123
    const-string v0, "ro.build.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 124
    const-string v2, "eng"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->VDBG:Z

    .line 126
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 127
    const/4 v0, 0x0

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x1

    :goto_1e
    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->SDBG:Z

    .line 126
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 394
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 131
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 133
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 135
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mAttached:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 137
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mMtkSuppServHelper:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    .line 139
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    .line 143
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSimRecordsLoaded:Z

    .line 144
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mCarrierConfigLoaded:Z

    .line 146
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsManager:Lcom/android/ims/ImsManager;

    .line 207
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mNeeedSyncForOTA:I

    .line 386
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$1;-><init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mConnectorRunnable:Ljava/lang/Runnable;

    .line 736
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;-><init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 857
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$3;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$3;-><init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 395
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mContext:Landroid/content/Context;

    .line 396
    move-object v0, p2

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 397
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    invoke-direct {v0, p0, p3}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;-><init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    .line 398
    new-instance v0, Landroid/os/HandlerExecutor;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    invoke-direct {v0, v1}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mExecutor:Landroid/os/HandlerExecutor;

    .line 425
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->registerBroadcastReceiver()V

    .line 427
    const-string v0, "MtkSuppServHelper init done."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 428
    return-void
.end method

.method private blacklist checkEfCfis()I
    .registers 3

    .line 800
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    .line 801
    .local v0, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eqz v0, :cond_19

    instance-of v1, v0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    if-eqz v1, :cond_19

    .line 803
    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->checkEfCfis()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 804
    const/4 v1, 0x2

    return v1

    .line 806
    :cond_17
    const/4 v1, 0x3

    return v1

    .line 811
    :cond_19
    const/4 v1, 0x0

    return v1
.end method

.method private blacklist checkInitCriteria(Ljava/lang/StringBuilder;)Z
    .registers 4
    .param p1, "criteriaFailReason"    # Ljava/lang/StringBuilder;

    .line 436
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isSubInfoReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 437
    const-string v0, "SubInfo not ready, "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    return v1

    .line 441
    :cond_d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isIccCardMncMccAvailable(I)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 442
    const-string v0, "MCC MNC not ready, "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    return v1

    .line 446
    :cond_1f
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isIccRecordsAvailable()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 447
    const-string v0, "Icc record available, "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    return v1

    .line 451
    :cond_2b
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isVoiceInService()Z

    move-result v0

    if-nez v0, :cond_37

    .line 452
    const-string v0, "Network is not registered, "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    return v1

    .line 456
    :cond_37
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getSimRecordsLoaded()Z

    move-result v0

    if-nez v0, :cond_43

    .line 457
    const-string v0, "Sim not loaded, "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 458
    return v1

    .line 461
    :cond_43
    const-string v0, "All Criteria ready."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist encryptString(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "message"    # Ljava/lang/String;

    .line 1043
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    .line 1044
    .local v0, "encoder":Ljava/util/Base64$Encoder;
    const/4 v1, 0x0

    .line 1046
    .local v1, "textByte":[B
    if-nez p0, :cond_a

    :try_start_7
    const-string v2, "null"

    return-object v2

    .line 1048
    :cond_a
    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_10} :catch_12

    move-object v1, v2

    .line 1052
    goto :goto_17

    .line 1049
    :catch_12
    move-exception v2

    .line 1050
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 1051
    const/4 v1, 0x0

    .line 1054
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_17
    if-nez v1, :cond_1c

    const-string v2, ""

    return-object v2

    .line 1056
    :cond_1c
    invoke-virtual {v0, v1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v2

    .line 1057
    .local v2, "encryptedString":Ljava/lang/String;
    return-object v2
.end method

.method private blacklist getCarrierConfigLoaded()Z
    .registers 3

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCarrierConfigLoaded: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mCarrierConfigLoaded:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logi(Ljava/lang/String;)V

    .line 481
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mCarrierConfigLoaded:Z

    return v0
.end method

.method private blacklist getSIMChangedRecordFromSystemProp()Z
    .registers 5

    .line 633
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.vendor.radio.cfu.change."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 634
    .local v0, "isChangedProp":Ljava/lang/String;
    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 636
    .local v1, "isChanged":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSIMChangedRecordFromSystemProp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 638
    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 639
    const/4 v2, 0x1

    return v2

    .line 641
    :cond_3f
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist getSimRecordsLoaded()Z
    .registers 3

    .line 470
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mSimRecordsLoaded: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSimRecordsLoaded:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logi(Ljava/lang/String;)V

    .line 471
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSimRecordsLoaded:Z

    return v0
.end method

.method private blacklist getUiccRecords(I)Lcom/android/internal/telephony/uicc/IccRecords;
    .registers 4
    .param p1, "appFamily"    # I

    .line 466
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    return-object v0
.end method

.method private blacklist handleSubinfoUpdate()V
    .registers 2

    .line 490
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isSubInfoReady()Z

    move-result v0

    if-nez v0, :cond_7

    .line 491
    return-void

    .line 495
    :cond_7
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->handleSuppServInit()V

    .line 497
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isIccRecordsAvailable()Z

    .line 498
    return-void
.end method

.method private blacklist handleSuppServIfSimChanged()V
    .registers 8

    .line 606
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getSIMChangedRecordFromSystemProp()Z

    move-result v0

    if-eqz v0, :cond_76

    .line 607
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->reset()V

    .line 609
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    new-instance v1, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;

    const/4 v2, 0x5

    const/4 v3, 0x0

    const-string v4, "Sim Changed"

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;-><init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;IZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->appendTask(Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;)V

    .line 613
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->saveTimeSlot([J)V

    .line 616
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mContext:Landroid/content/Context;

    .line 617
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 618
    .local v0, "sp":Landroid/content/SharedPreferences;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clir_sub_key"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, -0x1

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 619
    .local v1, "clirSetting":I
    if-eq v1, v5, :cond_6c

    .line 620
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 621
    .local v5, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 622
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-nez v2, :cond_6c

    .line 623
    const-string v2, "failed to commit the removal of CLIR preference"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->loge(Ljava/lang/String;)V

    .line 627
    .end local v5    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_6c
    new-instance v2, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;

    invoke-direct {v2, p0, v3, v3, v4}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;-><init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;IZLjava/lang/String;)V

    .line 628
    .local v2, "task":Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->appendTask(Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;)V

    .line 630
    .end local v0    # "sp":Landroid/content/SharedPreferences;
    .end local v1    # "clirSetting":I
    .end local v2    # "task":Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;
    :cond_76
    return-void
.end method

.method private blacklist handleSuppServInit()V
    .registers 8

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.vendor.radio.cfu.iccid."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 574
    .local v0, "mySettingName":Ljava/lang/String;
    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 576
    .local v1, "oldIccId":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v2

    .line 577
    .local v2, "subMgr":Landroid/telephony/SubscriptionManager;
    const/4 v3, 0x0

    .line 578
    .local v3, "mySubInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v2, :cond_32

    .line 579
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v3

    .line 585
    :cond_32
    if-nez v3, :cond_38

    .line 586
    const/4 v4, -0x1

    iput v4, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mNeeedSyncForOTA:I

    goto :goto_ab

    .line 588
    :cond_38
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getIccId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->encryptString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 589
    .local v4, "newIccId":Ljava/lang/String;
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_47

    .line 590
    return-void

    .line 593
    :cond_47
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mySubId "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " mySettingName "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-boolean v6, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->SDBG:Z

    .line 594
    invoke-static {v6, v0}, Landroid/telephony/Rlog;->pii(ZLjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " old iccid : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " new iccid : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 593
    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logw(Ljava/lang/String;)V

    .line 597
    invoke-static {v0, v4}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "persist.vendor.radio.cfu.change."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 599
    .local v5, "isChanged":Ljava/lang/String;
    const-string v6, "1"

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->handleSuppServIfSimChanged()V

    .line 603
    .end local v4    # "newIccId":Ljava/lang/String;
    .end local v5    # "isChanged":Ljava/lang/String;
    :goto_ab
    return-void
.end method

.method private blacklist isIMSRegistered()Z
    .registers 3

    .line 645
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 646
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_14

    .line 647
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-nez v1, :cond_14

    .line 648
    const/4 v1, 0x1

    return v1

    .line 650
    :cond_14
    const/4 v1, 0x0

    return v1
.end method

.method private blacklist isIccCardMncMccAvailable(I)Z
    .registers 7
    .param p1, "phoneId"    # I

    .line 535
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    .line 536
    .local v0, "uiccCtl":Lcom/android/internal/telephony/uicc/UiccController;
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v2

    .line 537
    .local v2, "iccRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    const/4 v3, 0x0

    if-eqz v2, :cond_15

    .line 538
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/IccRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v4

    .line 539
    .local v4, "mccMnc":Ljava/lang/String;
    if-eqz v4, :cond_13

    goto :goto_14

    :cond_13
    move v1, v3

    :goto_14
    return v1

    .line 541
    .end local v4    # "mccMnc":Ljava/lang/String;
    :cond_15
    return v3
.end method

.method private blacklist isIccRecordsAvailable()Z
    .registers 3

    .line 545
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    .line 546
    .local v0, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eqz v0, :cond_a

    .line 547
    const/4 v1, 0x1

    return v1

    .line 549
    :cond_a
    const/4 v1, 0x0

    return v1
.end method

.method private blacklist isMDSupportIMSSuppServ()Z
    .registers 4

    .line 884
    const/4 v0, 0x0

    .line 885
    .local v0, "r":Z
    const-string v1, "ro.vendor.md_auto_setup_ims"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 886
    const/4 v0, 0x1

    .line 888
    :cond_10
    return v0
.end method

.method private blacklist isNotMachineTest()Z
    .registers 8

    .line 503
    const-string v0, "0"

    .line 505
    .local v0, "isTestSim":Ljava/lang/String;
    const/4 v1, 0x0

    .line 506
    .local v1, "isRRMEnv":Z
    const/4 v2, 0x0

    .line 508
    .local v2, "operatorNumeric":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    const/4 v4, 0x1

    const-string v5, "0"

    if-nez v3, :cond_16

    .line 509
    const-string v3, "vendor.gsm.sim.ril.testsim"

    invoke-static {v3, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_24

    .line 511
    :cond_16
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    if-ne v3, v4, :cond_24

    .line 512
    const-string v3, "vendor.gsm.sim.ril.testsim.2"

    invoke-static {v3, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 518
    :cond_24
    :goto_24
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v2

    .line 519
    if-eqz v2, :cond_39

    const-string v3, "46602"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 520
    const/4 v1, 0x1

    .line 524
    :cond_39
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isTestSIM : "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " isRRMEnv : "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 526
    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_62

    if-nez v1, :cond_62

    goto :goto_63

    :cond_62
    const/4 v4, 0x0

    :goto_63
    return v4
.end method

.method private blacklist isSubInfoReady()Z
    .registers 4

    .line 561
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    .line 562
    .local v0, "subMgr":Landroid/telephony/SubscriptionManager;
    const/4 v1, 0x0

    .line 563
    .local v1, "mySubInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v0, :cond_13

    .line 564
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v1

    .line 566
    :cond_13
    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getIccId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1d

    .line 567
    const/4 v2, 0x1

    return v2

    .line 569
    :cond_1d
    const/4 v2, 0x0

    return v2
.end method

.method private blacklist isSupportCFUTimeSlot()Z
    .registers 2

    .line 892
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isSupportCFUTimeSlot()Z

    move-result v0

    return v0
.end method

.method private blacklist isSupportSuppServUTTest()Z
    .registers 3

    .line 875
    const-string v0, "persist.vendor.ims_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 876
    const-string v0, "persist.vendor.volte_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 877
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    .line 875
    :goto_25
    return v0
.end method

.method private blacklist isVoiceInService()Z
    .registers 2

    .line 553
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 554
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-nez v0, :cond_1c

    .line 555
    const/4 v0, 0x1

    return v0

    .line 557
    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1035
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSuppServHelper"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1021
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSuppServHelper"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1030
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSuppServHelper"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1031
    return-void
.end method

.method private blacklist logv(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1039
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSuppServHelper"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    return-void
.end method

.method private blacklist logw(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1025
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSuppServHelper"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    return-void
.end method

.method private blacklist makeMtkSuppServUtTest(Landroid/content/Intent;)Lcom/mediatek/internal/telephony/MtkSuppServUtTest;
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 896
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-direct {v0, v1, p1, v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;-><init>(Landroid/content/Context;Landroid/content/Intent;Lcom/android/internal/telephony/Phone;)V

    return-object v0
.end method

.method private blacklist notifyCdmaCallForwardingIndicator()V
    .registers 3

    .line 900
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 901
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    .line 902
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyCallForwardingIndicator()V

    .line 904
    :cond_16
    return-void
.end method

.method private blacklist registerBroadcastReceiver()V
    .registers 8

    .line 719
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 720
    .local v0, "utTestFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.ACTION_SUPPLEMENTARY_SERVICE_UT_TEST"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 721
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const-string v4, "com.mediatek.permission.SUPPLEMENTARY_SERVICE_UT_TEST"

    move-object v3, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 724
    return-void
.end method

.method private blacklist registerEvent()V
    .registers 5

    .line 676
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p0, v2, v3}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForDataConnectionAttached(ILandroid/os/Handler;ILjava/lang/Object;)V

    .line 679
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v0, v1, p0, v2, v3}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForDataConnectionDetached(ILandroid/os/Handler;ILjava/lang/Object;)V

    .line 682
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, v3}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForNetworkAttached(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 684
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    const/16 v1, 0xc

    invoke-virtual {v0, p0, v1, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->registerForSimRecordsLoaded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 685
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 686
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    const/16 v1, 0xd

    invoke-virtual {v0, p0, v1, v3}, Lcom/android/internal/telephony/uicc/UiccController;->registerForIccChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 687
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x8

    invoke-virtual {v0, p0, v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCallForwardingInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 689
    return-void
.end method

.method private blacklist reset()V
    .registers 2

    .line 854
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->clearPendingTask()V

    .line 855
    return-void
.end method

.method private blacklist setCarrierConfigLoaded(Z)V
    .registers 4
    .param p1, "value"    # Z

    .line 485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set mCarrierConfigLoaded: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logi(Ljava/lang/String;)V

    .line 486
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mCarrierConfigLoaded:Z

    .line 487
    return-void
.end method

.method private blacklist setImsCallback()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 659
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsManager:Lcom/android/ims/ImsManager;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    if-eqz v0, :cond_16

    .line 660
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsManager:Lcom/android/ims/ImsManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mExecutor:Landroid/os/HandlerExecutor;

    invoke-virtual {v0, v1, v2}, Lcom/android/ims/ImsManager;->addRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V

    .line 661
    const-string v0, "ImsManager addRegistrationCallback"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V
    :try_end_16
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_16} :catch_17

    .line 665
    :cond_16
    goto :goto_32

    .line 663
    :catch_17
    move-exception v0

    .line 664
    .local v0, "ie":Lcom/android/ims/ImsException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ImsManager addRegistrationCallback failed, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 666
    .end local v0    # "ie":Lcom/android/ims/ImsException;
    :goto_32
    return-void
.end method

.method private blacklist setSimRecordsLoaded(Z)V
    .registers 4
    .param p1, "value"    # Z

    .line 475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set mSimRecordsLoaded: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logi(Ljava/lang/String;)V

    .line 476
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSimRecordsLoaded:Z

    .line 477
    return-void
.end method

.method private blacklist syncSysPropToSIMforOTA()Z
    .registers 6

    .line 815
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mNeeedSyncForOTA:I

    const/4 v1, 0x1

    if-nez v0, :cond_1e

    .line 816
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "syncSysPropToSIMforOTA: No need to sync (sim change): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mNeeedSyncForOTA:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 818
    return v1

    .line 819
    :cond_1e
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mNeeedSyncForOTA:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v0, v2, :cond_3d

    .line 820
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "syncSysPropToSIMforOTA: No need to sync (unknown): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mNeeedSyncForOTA:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 822
    return v3

    .line 825
    :cond_3d
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getSimRecordsLoaded()Z

    move-result v0

    if-nez v0, :cond_49

    .line 826
    const-string v0, "syncSysPropToSIMforOTA: SIM not loaded."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 827
    return v3

    .line 830
    :cond_49
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->checkEfCfis()I

    move-result v0

    .line 831
    .local v0, "checkEfCfis":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "syncSysPropToSIMforOTA: checkEfCfis = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 832
    if-nez v0, :cond_66

    .line 833
    return v3

    .line 834
    :cond_66
    const/4 v2, 0x2

    if-ne v0, v2, :cond_7e

    .line 835
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingIndicator()Z

    move-result v2

    .line 836
    .local v2, "cfuStatus":Z
    if-eqz v2, :cond_7d

    .line 837
    const-string v3, "syncSysPropToSIMforOTA: true from system preference."

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 838
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    const-string v4, ""

    invoke-virtual {v3, v1, v2, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 840
    :cond_7d
    return v1

    .line 841
    .end local v2    # "cfuStatus":Z
    :cond_7e
    nop

    .line 842
    return v1
.end method

.method private blacklist taskDone()V
    .registers 3

    .line 530
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mSuppServTaskDriven:Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 531
    .local v0, "ssmsg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 532
    return-void
.end method

.method private blacklist toEventString(I)Ljava/lang/String;
    .registers 3
    .param p1, "event"    # I

    .line 980
    packed-switch p1, :pswitch_data_3a

    .line 1017
    const-string v0, "UNKNOWN_EVENT_ID"

    return-object v0

    .line 1014
    :pswitch_6
    const-string v0, "EVENT_CLEAN_CFU_STATUS"

    return-object v0

    .line 1010
    :pswitch_9
    const-string v0, "EVENT_CARRIER_CONFIG_LOADED"

    return-object v0

    .line 1012
    :pswitch_c
    const-string v0, "EVENT_QUERY_CFU_OVER_CS_AFTER_DATA_NOT_ATTACHED"

    return-object v0

    .line 1008
    :pswitch_f
    const-string v0, "EVENT_ICC_CHANGED"

    return-object v0

    .line 1006
    :pswitch_12
    const-string v0, "EVENT_SIM_RECORDS_LOADED"

    return-object v0

    .line 1004
    :pswitch_15
    const-string v0, "EVENT_GET_CALL_FORWARD_TIME_SLOT_BY_IMS_DONE"

    return-object v0

    .line 1002
    :pswitch_18
    const-string v0, "EVENT_GET_CALL_FORWARD_TIME_SLOT_BY_GSM_DONE"

    return-object v0

    .line 1000
    :pswitch_1b
    const-string v0, "EVENT_SS_RESET"

    return-object v0

    .line 998
    :pswitch_1e
    const-string v0, "EVENT_CFU_STATUS_FROM_MD"

    return-object v0

    .line 996
    :pswitch_21
    const-string v0, "EVENT_QUERY_CFU_OVER_CS"

    return-object v0

    .line 994
    :pswitch_24
    const-string v0, "EVENT_CALL_FORWARDING_STATUS_FROM_MD"

    return-object v0

    .line 992
    :pswitch_27
    const-string v0, "EVENT_GET_CALL_FORWARD_BY_IMS_DONE"

    return-object v0

    .line 990
    :pswitch_2a
    const-string v0, "EVENT_GET_CALL_FORWARD_BY_GSM_DONE"

    return-object v0

    .line 988
    :pswitch_2d
    const-string v0, "EVENT_DATA_CONNECTION_DETACHED"

    return-object v0

    .line 986
    :pswitch_30
    const-string v0, "EVENT_DATA_CONNECTION_ATTACHED"

    return-object v0

    .line 984
    :pswitch_33
    const-string v0, "EVENT_ICCRECORDS_READY"

    return-object v0

    .line 982
    :pswitch_36
    const-string v0, "EVENT_REGISTERED_TO_NETWORK"

    return-object v0

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private blacklist toReasonString(I)Ljava/lang/String;
    .registers 3
    .param p1, "event"    # I

    .line 961
    sparse-switch p1, :sswitch_data_18

    .line 976
    const-string v0, "Unknown reason, should not be here."

    return-object v0

    .line 973
    :sswitch_6
    const-string v0, "Clean CFU status"

    return-object v0

    .line 971
    :sswitch_9
    const-string v0, "Carrier config loaded"

    return-object v0

    .line 969
    :sswitch_c
    const-string v0, "SIM records loaded"

    return-object v0

    .line 963
    :sswitch_f
    const-string v0, "Data Attached"

    return-object v0

    .line 967
    :sswitch_12
    const-string v0, "ICCRecords ready"

    return-object v0

    .line 965
    :sswitch_15
    const-string v0, "CS in service"

    return-object v0

    :sswitch_data_18
    .sparse-switch
        0x0 -> :sswitch_15
        0x1 -> :sswitch_12
        0x2 -> :sswitch_f
        0xc -> :sswitch_c
        0xf -> :sswitch_9
        0x10 -> :sswitch_6
    .end sparse-switch
.end method

.method private blacklist unRegisterBroadReceiver()V
    .registers 3

    .line 727
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 728
    return-void
.end method

.method private blacklist unRegisterEvent()V
    .registers 3

    .line 692
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    .line 693
    const/4 v1, 0x1

    invoke-virtual {v0, v1, p0}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForDataConnectionAttached(ILandroid/os/Handler;)V

    .line 695
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    .line 696
    invoke-virtual {v0, v1, p0}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForDataConnectionDetached(ILandroid/os/Handler;)V

    .line 698
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForNetworkAttached(Landroid/os/Handler;)V

    .line 699
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->unregisterForSimRecordsLoaded(Landroid/os/Handler;)V

    .line 700
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 701
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/uicc/UiccController;->unregisterForIccChanged(Landroid/os/Handler;)V

    .line 702
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForCallForwardingInfo(Landroid/os/Handler;)V

    .line 703
    return-void
.end method

.method private blacklist unSetImsCallback()V
    .registers 3

    .line 669
    const-string v0, "unSetImsCallback"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 670
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsManager:Lcom/android/ims/ImsManager;

    if-eqz v0, :cond_10

    .line 671
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsManager:Lcom/android/ims/ImsManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mImsRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    invoke-virtual {v0, v1}, Lcom/android/ims/ImsManager;->removeRegistrationListener(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    .line 673
    :cond_10
    return-void
.end method


# virtual methods
.method public blacklist dispose()V
    .registers 1

    .line 732
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->unRegisterBroadReceiver()V

    .line 734
    return-void
.end method

.method public blacklist getIMSRegistered()Z
    .registers 2

    .line 654
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->isIMSRegistered()Z

    move-result v0

    return v0
.end method

.method public blacklist getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;
    .registers 11
    .param p1, "error"    # Lcom/android/internal/telephony/CommandException$Error;

    .line 907
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vendor.gsm.radio.ss.errormsg."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 909
    .local v0, "propNamePrefix":Ljava/lang/String;
    const-string v1, ""

    .line 910
    .local v1, "fullErrorMsg":Ljava/lang/String;
    const/4 v2, 0x0

    .line 912
    .local v2, "errorMsg":Ljava/lang/String;
    const/4 v3, 0x0

    .line 913
    .local v3, "idx":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 914
    .local v4, "propName":Ljava/lang/String;
    const-string v6, ""

    .line 916
    .local v6, "propValue":Ljava/lang/String;
    const-string v7, ""

    invoke-static {v4, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 919
    :goto_3c
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6f

    .line 920
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 922
    add-int/lit8 v3, v3, 0x1

    .line 923
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 924
    invoke-static {v4, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_3c

    .line 927
    :cond_6f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fullErrorMsg: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 929
    const-string v5, ""

    .line 930
    .local v5, "errorCode":Ljava/lang/String;
    sget-object v7, Lcom/mediatek/internal/telephony/MtkSuppServHelper$4;->$SwitchMap$com$android$internal$telephony$CommandException$Error:[I

    invoke-virtual {p1}, Lcom/android/internal/telephony/CommandException$Error;->ordinal()I

    move-result v8

    aget v7, v7, v8

    packed-switch v7, :pswitch_data_ca

    .line 947
    return-object v2

    .line 944
    :pswitch_93
    const-string v5, "503"

    .line 945
    goto :goto_a2

    .line 941
    :pswitch_96
    const-string v5, "500"

    .line 942
    goto :goto_a2

    .line 938
    :pswitch_99
    const-string v5, "415"

    .line 939
    goto :goto_a2

    .line 935
    :pswitch_9c
    const-string v5, "412"

    .line 936
    goto :goto_a2

    .line 932
    :pswitch_9f
    const-string v5, "409"

    .line 933
    nop

    .line 950
    :goto_a2
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_a9

    .line 951
    return-object v2

    .line 954
    :cond_a9
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 955
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "errorMsg: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 957
    return-object v2

    :pswitch_data_ca
    .packed-switch 0x1
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
    .end packed-switch
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->toEventString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    .line 775
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 776
    .local v0, "ar":Landroid/os/AsyncResult;
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_64

    .line 792
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bypass msg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->logd(Ljava/lang/String;)V

    goto :goto_63

    .line 788
    :sswitch_51
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->setCarrierConfigLoaded(Z)V

    .line 789
    goto :goto_63

    .line 781
    :sswitch_55
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->setSimRecordsLoaded(Z)V

    .line 783
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->notifyCdmaCallForwardingIndicator()V

    .line 785
    goto :goto_63

    .line 778
    :sswitch_5c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->mAttached:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 779
    nop

    .line 796
    :goto_63
    return-void

    :sswitch_data_64
    .sparse-switch
        0x3 -> :sswitch_5c
        0xc -> :sswitch_55
        0xf -> :sswitch_51
    .end sparse-switch
.end method

.method public blacklist init(Landroid/os/Looper;)V
    .registers 2
    .param p1, "looper"    # Landroid/os/Looper;

    .line 432
    return-void
.end method

.method public blacklist notifyCarrierConfigLoaded()V
    .registers 2

    .line 869
    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 870
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 871
    return-void
.end method

.method public blacklist setIccRecordsReady()V
    .registers 2

    .line 849
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 850
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 851
    return-void
.end method
