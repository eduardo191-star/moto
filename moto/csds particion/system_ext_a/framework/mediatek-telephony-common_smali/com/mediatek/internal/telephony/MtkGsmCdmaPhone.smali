.class public Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;
.super Lcom/android/internal/telephony/GsmCdmaPhone;
.source "MtkGsmCdmaPhone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;,
        Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;,
        Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;
    }
.end annotation


# static fields
.field public static final blacklist ACT_TYPE_GSM:Ljava/lang/String; = "0"

.field public static final blacklist ACT_TYPE_LTE:Ljava/lang/String; = "7"

.field public static final blacklist ACT_TYPE_NR:Ljava/lang/String; = "11"

.field public static final blacklist ACT_TYPE_UTRAN:Ljava/lang/String; = "2"

.field private static final blacklist CFU_TIME_SLOT:Ljava/lang/String; = "persist.vendor.radio.cfu.timeslot."

.field private static final blacklist DBG:Z = true

.field protected static final blacklist EVENT_CIPHER_INDICATION:I = 0x3e8

.field protected static final blacklist EVENT_CRSS_IND:I = 0x3eb

.field protected static final blacklist EVENT_GET_APC_INFO:I = 0x3e9

.field public static final blacklist EVENT_GET_CALL_BARRING_COMPLETE:I = 0x7d6

.field public static final blacklist EVENT_GET_CALL_FORWARD_TIME_SLOT_DONE:I = 0x6d

.field public static final blacklist EVENT_GET_CALL_WAITING_DONE:I = 0x12d

.field public static final blacklist EVENT_GET_CLIR_COMPLETE:I = 0x7d4

.field protected static final blacklist EVENT_MTK_BASE:I = 0x3e8

.field protected static final blacklist EVENT_OEM_RAW_URC:I = 0x3ed

.field public static final blacklist EVENT_SET_CALL_BARRING_COMPLETE:I = 0x7d5

.field public static final blacklist EVENT_SET_CALL_FORWARD_TIME_SLOT_DONE:I = 0x6e

.field public static final blacklist EVENT_SET_CALL_WAITING_DONE:I = 0x12e

.field protected static final blacklist EVENT_SET_SS_PROPERTY:I = 0x3ec

.field protected static final blacklist EVENT_SSN_EX:I = 0x3ea

.field public static final blacklist EVENT_UNSOL_RADIO_CAPABILITY_CHANGED:I = 0x6f

.field public static final blacklist GSM_INDICATOR:Ljava/lang/String; = "2G"

.field public static final blacklist LOG_TAG:Ljava/lang/String; = "MtkGsmCdmaPhone"

.field public static final blacklist LTE_INDICATOR:Ljava/lang/String; = "4G"

.field public static final blacklist NR_INDICATOR:Ljava/lang/String; = "5G"

.field public static final blacklist NT_MODE_LTE_GSM:I = 0x65

.field public static final blacklist NT_MODE_LTE_TDD_ONLY:I = 0x66

.field private static final blacklist OPERATION_TIME_OUT_MILLIS:I = 0xbb8

.field private static final blacklist PROPERTY_DISABLE_AUTO_RETURN_RPLMN:Ljava/lang/String; = "persist.vendor.radio.disable_auto_return_rplmn"

.field private static final blacklist PROPERTY_MODE_BOOL:I = 0x1

.field private static final blacklist PROPERTY_MODE_INT:I = 0x0

.field private static final blacklist PROPERTY_MODE_STRING:I = 0x2

.field private static final blacklist PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

.field private static final blacklist SS_SERVICE_CLASS_PROP:Ljava/lang/String; = "vendor.gsm.radio.ss.sc"

.field public static final blacklist UTRAN_INDICATOR:Ljava/lang/String; = "3G"


# instance fields
.field private blacklist enableFakeSS:Z

.field private blacklist mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mCachedCrssn:Landroid/os/AsyncResult;

.field private blacklist mCachedSsn:Landroid/os/AsyncResult;

.field blacklist mCallRelatedSuppSvcRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private blacklist mCallbackLatch:Ljava/util/concurrent/CountDownLatch;

.field private blacklist mCarrierConfig:Landroid/os/PersistableBundle;

.field protected final blacklist mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private blacklist mEccRadioOnStatus:Z

.field private blacklist mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private blacklist mIsEccSelectedPhone:Z

.field private final blacklist mLock:Ljava/lang/Object;

.field public blacklist mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

.field public blacklist mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

.field private blacklist mNewVoiceTech:I

.field protected final blacklist mOemIndRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private blacklist mSelfActInstance:Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

.field private blacklist mSsOverCdma:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 284
    const-string v0, "vendor.gsm.ril.fulluicctype.3"

    const-string v1, "vendor.gsm.ril.fulluicctype.4"

    const-string v2, "vendor.gsm.ril.fulluicctype"

    const-string v3, "vendor.gsm.ril.fulluicctype.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 17
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "notifier"    # Lcom/android/internal/telephony/PhoneNotifier;
    .param p4, "phoneId"    # I
    .param p5, "precisePhoneType"    # I
    .param p6, "telephonyComponentFactory"    # Lcom/android/internal/telephony/TelephonyComponentFactory;
    .param p7, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 380
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;ZIILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 382
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;ZIILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "notifier"    # Lcom/android/internal/telephony/PhoneNotifier;
    .param p4, "unitTestMode"    # Z
    .param p5, "phoneId"    # I
    .param p6, "precisePhoneType"    # I
    .param p7, "telephonyComponentFactory"    # Lcom/android/internal/telephony/TelephonyComponentFactory;
    .param p8, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 346
    invoke-direct/range {p0 .. p8}, Lcom/android/internal/telephony/GsmCdmaPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;ZIILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 220
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNewVoiceTech:I

    .line 222
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mLock:Ljava/lang/Object;

    .line 253
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 257
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallRelatedSuppSvcRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 258
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedSsn:Landroid/os/AsyncResult;

    .line 259
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedCrssn:Landroid/os/AsyncResult;

    .line 263
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mEccRadioOnStatus:Z

    .line 264
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIsEccSelectedPhone:Z

    .line 267
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSelfActInstance:Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    .line 307
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 316
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->enableFakeSS:Z

    .line 321
    new-instance v2, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v2}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mOemIndRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 323
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 413
    new-instance v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$1;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$1;-><init>(Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 1577
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdma:Z

    .line 349
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "constructor: sub = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    move-object v1, p2

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 351
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 354
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x3e8

    invoke-virtual {v1, p0, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCipherIndication(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 357
    const/4 v0, 0x0

    .line 358
    .local v0, "telephonyCustomizationFactory":Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;
    nop

    .line 359
    invoke-static {p1}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->getOpFactory(Landroid/content/Context;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    move-result-object v0

    .line 360
    nop

    .line 361
    invoke-virtual {v0, p5}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;->makeSelfActivationInstance(I)Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSelfActInstance:Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    .line 362
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSelfActInstance:Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    .line 363
    invoke-interface {v1, p1}, Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;->setContext(Landroid/content/Context;)Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    move-result-object v1

    .line 364
    invoke-interface {v1, p2}, Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;->setCommandsInterface(Lcom/android/internal/telephony/CommandsInterface;)Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    move-result-object v1

    .line 365
    invoke-interface {v1}, Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;->buildParams()Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    .line 371
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v2, 0x28

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->getVoiceRadioTechnology(Landroid/os/Message;)V

    .line 373
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIsCarrierNrSupported:Z

    .line 374
    return-void
.end method

.method private blacklist getCallForwardingOptionCdmaCs(Landroid/os/Message;Ljava/lang/String;)V
    .registers 7
    .param p1, "onComplete"    # Landroid/os/Message;
    .param p2, "additional"    # Ljava/lang/String;

    .line 1726
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdmaSupported:Z

    const/4 v1, 0x0

    if-nez v0, :cond_12

    .line 1729
    new-instance v0, Lcom/android/internal/telephony/CommandException;

    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->INVALID_STATE:Lcom/android/internal/telephony/CommandException$Error;

    const-string v3, "Call Forwarding over CDMA unavailable"

    invoke-direct {v0, v2, v3}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    invoke-static {p1, v1, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    goto :goto_2f

    .line 1733
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCallForwardingOption: not possible in CDMA, just return empty result, case:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 1735
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->makeEmptyCallForward()[Lcom/android/internal/telephony/CallForwardInfo;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1738
    :goto_2f
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 1739
    return-void
.end method

.method private blacklist getCallWaitingCdmaCs(Landroid/os/Message;Ljava/lang/String;)V
    .registers 7
    .param p1, "onComplete"    # Landroid/os/Message;
    .param p2, "additional"    # Ljava/lang/String;

    .line 2188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCallWaitingCdmaCs, case:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2189
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdmaSupported:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isC2kSupported()Z

    move-result v0

    if-nez v0, :cond_24

    goto :goto_2f

    .line 2196
    :cond_24
    const/16 v0, 0xff

    const/4 v2, 0x0

    filled-new-array {v0, v2}, [I

    move-result-object v0

    .line 2198
    .local v0, "arr":[I
    invoke-static {p1, v0, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    goto :goto_3b

    .line 2192
    .end local v0    # "arr":[I
    :cond_2f
    :goto_2f
    new-instance v0, Lcom/android/internal/telephony/CommandException;

    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->INVALID_STATE:Lcom/android/internal/telephony/CommandException$Error;

    const-string v3, "Call Waiting over CDMA unavailable"

    invoke-direct {v0, v2, v3}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    invoke-static {p1, v1, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 2201
    :goto_3b
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 2202
    return-void
.end method

.method private blacklist handleCfuInTimeSlotQueryResult([Lcom/mediatek/internal/telephony/MtkCallForwardInfo;)V
    .registers 8
    .param p1, "infos"    # [Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    .line 2039
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/uicc/IccRecords;

    .line 2040
    .local v0, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eqz v0, :cond_3a

    .line 2041
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_36

    array-length v3, p1

    if-nez v3, :cond_12

    goto :goto_36

    .line 2046
    :cond_12
    const/4 v3, 0x0

    .local v3, "i":I
    array-length v4, p1

    .local v4, "s":I
    :goto_14
    if-ge v3, v4, :cond_3a

    .line 2047
    aget-object v5, p1, v3

    iget v5, v5, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->serviceClass:I

    and-int/2addr v5, v2

    if-eqz v5, :cond_33

    .line 2048
    aget-object v5, p1, v3

    iget v5, v5, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->status:I

    if-ne v5, v2, :cond_24

    move v1, v2

    :cond_24
    aget-object v5, p1, v3

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->number:Ljava/lang/String;

    invoke-virtual {p0, v2, v1, v5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 2050
    aget-object v1, p1, v3

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkCallForwardInfo;->timeSlot:[J

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->saveTimeSlot([J)V

    .line 2051
    goto :goto_3a

    .line 2046
    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 2044
    .end local v3    # "i":I
    .end local v4    # "s":I
    :cond_36
    :goto_36
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v1, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 2056
    :cond_3a
    :goto_3a
    return-void
.end method

.method private blacklist handleUdubIncallSupplementaryService(Ljava/lang/String;)Z
    .registers 5
    .param p1, "dialString"    # Ljava/lang/String;

    .line 1441
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_9

    .line 1442
    const/4 v0, 0x0

    return v0

    .line 1445
    :cond_9
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v2, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v2, :cond_21

    .line 1446
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getBackgroundCall()Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v2, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-eq v0, v2, :cond_2d

    .line 1447
    :cond_21
    const-string v0, "MtkGsmCdmaPhone"

    const-string v2, "MmiCode 0: hangupWaitingOrBackground"

    invoke-static {v0, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1449
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCT:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->hangupWaitingOrBackground()V

    .line 1452
    :cond_2d
    return v1
.end method

.method private blacklist isCallbackDone()Z
    .registers 6

    .line 2843
    const/4 v0, 0x0

    .line 2846
    .local v0, "isDone":Z
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallbackLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xbb8

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_b} :catch_d

    move v0, v1

    .line 2850
    goto :goto_f

    .line 2848
    :catch_d
    move-exception v1

    .line 2849
    .local v1, "e":Ljava/lang/InterruptedException;
    const/4 v0, 0x0

    .line 2852
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "waitForCallback: isDone="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2853
    return v0
.end method

.method private blacklist isCardSupportCdma(I)Z
    .registers 7
    .param p1, "slotId"    # I

    .line 1641
    const/4 v0, 0x0

    .line 1642
    .local v0, "isSupportCdma":Z
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSupportCardType(I)[Ljava/lang/String;

    move-result-object v1

    .line 1643
    .local v1, "type":[Ljava/lang/String;
    if-eqz v1, :cond_29

    .line 1644
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    array-length v3, v1

    if-ge v2, v3, :cond_29

    .line 1645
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

    .line 1644
    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 1646
    :cond_27
    :goto_27
    const/4 v0, 0x1

    .line 1647
    nop

    .line 1652
    .end local v2    # "i":I
    :cond_29
    return v0
.end method

.method private blacklist isCdmaWithoutLteCard()Z
    .registers 3

    .line 512
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getIccAppFamily(I)I

    move-result v0

    .line 514
    .local v0, "iccFamily":I
    const/4 v1, 0x2

    if-ne v0, v1, :cond_11

    .line 515
    const/4 v1, 0x1

    return v1

    .line 517
    :cond_11
    const/4 v1, 0x0

    return v1
.end method

.method private blacklist isIccCardMncMccAvailable(I)Z
    .registers 10
    .param p1, "phoneId"    # I

    .line 2447
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    .line 2448
    .local v0, "uiccCtl":Lcom/android/internal/telephony/uicc/UiccController;
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v2

    .line 2449
    .local v2, "iccRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    const/4 v3, 0x0

    const-string v4, "MtkGsmCdmaPhone"

    if-eqz v2, :cond_2d

    .line 2450
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/IccRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v5

    .line 2451
    .local v5, "mccMnc":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isIccCardMncMccAvailable(): mccMnc is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2452
    if-eqz v5, :cond_2b

    goto :goto_2c

    :cond_2b
    move v1, v3

    :goto_2c
    return v1

    .line 2454
    .end local v5    # "mccMnc":Ljava/lang/String;
    :cond_2d
    const-string v1, "isIccCardMncMccAvailable(): false"

    invoke-static {v4, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2455
    return v3
.end method

.method private blacklist isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z
    .registers 3
    .param p1, "id"    # Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    .line 2443
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/MtkOperatorUtils;->isOperator(Ljava/lang/String;Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v0

    return v0
.end method

.method private blacklist isUsimCard()Z
    .registers 11

    .line 2407
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    const-string v1, "USIM"

    const-string v2, "MtkGsmCdmaPhone"

    if-eqz v0, :cond_4d

    sget-object v0, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP09:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v0

    if-nez v0, :cond_4d

    .line 2408
    const/4 v0, 0x0

    .line 2409
    .local v0, "r":Z
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    .line 2410
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/IccCard;->getIccCardType()Ljava/lang/String;

    move-result-object v3

    .line 2411
    .local v3, "iccCardType":Ljava/lang/String;
    if-eqz v3, :cond_2c

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 2412
    const/4 v0, 0x1

    .line 2414
    :cond_2c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isUsimCard: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2415
    return v0

    .line 2417
    .end local v0    # "r":Z
    .end local v3    # "iccCardType":Ljava/lang/String;
    :cond_4d
    const/4 v0, 0x0

    .line 2418
    .local v0, "prop":Ljava/lang/String;
    const/4 v3, 0x0

    .line 2419
    .local v3, "values":[Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v4

    .line 2420
    .local v4, "subId":I
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v5

    .line 2421
    .local v5, "slotId":I
    const/4 v6, 0x0

    if-ltz v5, :cond_bd

    sget-object v7, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    array-length v7, v7

    if-lt v5, v7, :cond_64

    goto :goto_bd

    .line 2424
    :cond_64
    sget-object v7, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    aget-object v7, v7, v5

    const-string v8, ""

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2425
    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_80

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_80

    .line 2426
    const-string v7, ","

    invoke-virtual {v0, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 2428
    :cond_80
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isUsimCard PhoneId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " cardType = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 2429
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2428
    invoke-static {v2, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2430
    if-nez v3, :cond_ab

    .line 2431
    return v6

    .line 2433
    :cond_ab
    array-length v2, v3

    move v7, v6

    :goto_ad
    if-ge v7, v2, :cond_bc

    aget-object v8, v3, v7

    .line 2434
    .local v8, "s":Ljava/lang/String;
    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b9

    .line 2435
    const/4 v1, 0x1

    return v1

    .line 2433
    .end local v8    # "s":Ljava/lang/String;
    :cond_b9
    add-int/lit8 v7, v7, 0x1

    goto :goto_ad

    .line 2438
    :cond_bc
    return v6

    .line 2422
    :cond_bd
    :goto_bd
    return v6
.end method

.method private blacklist isUtError(Lcom/android/internal/telephony/CommandException$Error;)Z
    .registers 3
    .param p1, "error"    # Lcom/android/internal/telephony/CommandException$Error;

    .line 2478
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_25:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_1f

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_3:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_1f

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_4:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_1f

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_6:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_1f

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_24:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_1f

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_23:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_1f

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_22:Lcom/android/internal/telephony/CommandException$Error;

    if-ne p1, v0, :cond_1d

    goto :goto_1f

    .line 2487
    :cond_1d
    const/4 v0, 0x0

    return v0

    .line 2485
    :cond_1f
    :goto_1f
    const/4 v0, 0x1

    return v0
.end method

.method private blacklist isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z
    .registers 3
    .param p1, "error"    # Lcom/android/internal/telephony/CommandException$Error;

    .line 2498
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_25:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_17

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_6:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_17

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_24:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_17

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_23:Lcom/android/internal/telephony/CommandException$Error;

    if-eq p1, v0, :cond_17

    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_22:Lcom/android/internal/telephony/CommandException$Error;

    if-ne p1, v0, :cond_15

    goto :goto_17

    .line 2505
    :cond_15
    const/4 v0, 0x0

    return v0

    .line 2503
    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method

.method private blacklist setCallForwardOptionCdmaCs(IILjava/lang/String;Landroid/os/Message;Ljava/lang/String;)V
    .registers 14
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "additional"    # Ljava/lang/String;

    .line 1871
    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isC2kSupported()Z

    move-result v0

    const/16 v1, 0xff

    .line 1890
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1871
    const/4 v2, 0x0

    if-eqz v0, :cond_57

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdmaSupported:Z

    if-eqz v0, :cond_57

    .line 1872
    invoke-static {p3}, Lcom/android/internal/telephony/GsmCdmaConnection;->formatDialString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1873
    .local v0, "formatNumber":Ljava/lang/String;
    invoke-static {p1, p2, v0}, Lcom/android/internal/telephony/cdma/CdmaMmiCode;->getCallForwardingPrefixAndNumber(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1875
    .local v3, "cfNumber":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setCallForwardOptionCdmaCs: dial for set call forwarding, case:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MtkGsmCdmaPhone"

    invoke-static {v5, v4}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1879
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->subscriptionIdToPhoneAccountHandle(I)Landroid/telecom/PhoneAccountHandle;

    move-result-object v4

    .line 1880
    .local v4, "phoneAccountHandle":Landroid/telecom/PhoneAccountHandle;
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 1881
    .local v5, "extras":Landroid/os/Bundle;
    const-string v6, "android.telecom.extra.PHONE_ACCOUNT_HANDLE"

    invoke-virtual {v5, v6, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1883
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    invoke-static {v6}, Landroid/telecom/TelecomManager;->from(Landroid/content/Context;)Landroid/telecom/TelecomManager;

    move-result-object v6

    .line 1884
    .local v6, "telecomManager":Landroid/telecom/TelecomManager;
    nop

    .line 1885
    const-string v7, "tel"

    invoke-static {v7, v3, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 1884
    invoke-virtual {v6, v7, v5}, Landroid/telecom/TelecomManager;->placeCall(Landroid/net/Uri;Landroid/os/Bundle;)V

    .line 1887
    invoke-static {p4, v1, v2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1888
    .end local v0    # "formatNumber":Ljava/lang/String;
    .end local v3    # "cfNumber":Ljava/lang/String;
    .end local v4    # "phoneAccountHandle":Landroid/telecom/PhoneAccountHandle;
    .end local v5    # "extras":Landroid/os/Bundle;
    .end local v6    # "telecomManager":Landroid/telecom/TelecomManager;
    goto :goto_5f

    .line 1889
    :cond_57
    const-string v0, "setCallForwardingOption: SS over CDMA not supported, can not complete"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 1890
    invoke-static {p4, v1, v2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1893
    :goto_5f
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    .line 1894
    return-void
.end method

.method private blacklist setCallWaitingCdmaCs(ZLandroid/os/Message;Ljava/lang/String;)V
    .registers 11
    .param p1, "enable"    # Z
    .param p2, "onComplete"    # Landroid/os/Message;
    .param p3, "additional"    # Ljava/lang/String;

    .line 2279
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdmaSupported:Z

    const/16 v1, 0xff

    .line 2295
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 2279
    const/4 v2, 0x0

    if-eqz v0, :cond_57

    .line 2280
    invoke-static {p1}, Lcom/android/internal/telephony/cdma/CdmaMmiCode;->getCallWaitingPrefix(Z)Ljava/lang/String;

    move-result-object v0

    .line 2281
    .local v0, "cwPrefix":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setCallWaiting in CDMA : dial for set call waiting prefix= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", case:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MtkGsmCdmaPhone"

    invoke-static {v4, v3}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2284
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->subscriptionIdToPhoneAccountHandle(I)Landroid/telecom/PhoneAccountHandle;

    move-result-object v3

    .line 2285
    .local v3, "phoneAccountHandle":Landroid/telecom/PhoneAccountHandle;
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 2286
    .local v4, "extras":Landroid/os/Bundle;
    const-string v5, "android.telecom.extra.PHONE_ACCOUNT_HANDLE"

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2288
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    invoke-static {v5}, Landroid/telecom/TelecomManager;->from(Landroid/content/Context;)Landroid/telecom/TelecomManager;

    move-result-object v5

    .line 2289
    .local v5, "telecomManager":Landroid/telecom/TelecomManager;
    nop

    .line 2290
    const-string v6, "tel"

    invoke-static {v6, v0, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 2289
    invoke-virtual {v5, v6, v4}, Landroid/telecom/TelecomManager;->placeCall(Landroid/net/Uri;Landroid/os/Bundle;)V

    .line 2292
    invoke-static {p2, v1, v2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 2293
    .end local v0    # "cwPrefix":Ljava/lang/String;
    .end local v3    # "phoneAccountHandle":Landroid/telecom/PhoneAccountHandle;
    .end local v4    # "extras":Landroid/os/Bundle;
    .end local v5    # "telecomManager":Landroid/telecom/TelecomManager;
    goto :goto_5f

    .line 2294
    :cond_57
    const-string v0, "setCallWaiting: SS over CDMA not supported, can not complete"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2295
    invoke-static {p2, v1, v2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 2298
    :goto_5f
    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    .line 2299
    return-void
.end method


# virtual methods
.method public blacklist abortFemtoCellList(Landroid/os/Message;)V
    .registers 4
    .param p1, "response"    # Landroid/os/Message;

    .line 645
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "abortFemtoCellList()"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->abortFemtoCellList(Landroid/os/Message;)V

    .line 647
    return-void
.end method

.method public declared-synchronized blacklist cancelAvailableNetworks(Landroid/os/Message;)V
    .registers 4
    .param p1, "response"    # Landroid/os/Message;

    monitor-enter p0

    .line 624
    :try_start_1
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "cancelAvailableNetworks"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->cancelAvailableNetworks(Landroid/os/Message;)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 626
    monitor-exit p0

    return-void

    .line 623
    .end local p0    # "this":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;
    .end local p1    # "response":Landroid/os/Message;
    :catchall_f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist cleanCallForwardingIndicatorFromSharedPref()V
    .registers 2

    .line 2636
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardingIndicatorInSharedPref(Z)V

    .line 2637
    return-void
.end method

.method protected blacklist correctPhoneTypeForCdma(ZI)Z
    .registers 6
    .param p1, "matchCdma"    # Z
    .param p2, "newVoiceRadioTech"    # I

    .line 472
    const/4 v0, 0x0

    .line 473
    .local v0, "phoneTypeChanged":Z
    if-eqz p1, :cond_1a

    .line 474
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1a

    .line 476
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getUiccProfile()Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object v1

    .line 477
    .local v1, "uiccProfile":Lcom/android/internal/telephony/uicc/UiccProfile;
    if-eqz v1, :cond_19

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->uiccProfileUpdateIfNeeded()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 478
    invoke-virtual {v1, p2}, Lcom/android/internal/telephony/uicc/UiccProfile;->setVoiceRadioTech(I)V

    .line 480
    :cond_19
    const/4 v0, 0x1

    .line 484
    .end local v1    # "uiccProfile":Lcom/android/internal/telephony/uicc/UiccProfile;
    :cond_1a
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeCdmaLte()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCdmaWithoutLteCard()Z

    move-result v1

    if-nez v1, :cond_33

    .line 485
    :cond_26
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeCdma()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCdmaWithoutLteCard()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 486
    :cond_32
    const/4 v0, 0x0

    .line 488
    :cond_33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "correctPhoneTypeForCdma: change:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " newVoiceRadioTech="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mActivePhone="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 489
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 488
    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    return v0
.end method

.method public blacklist disableAllCallForwardingOptions()V
    .registers 7

    .line 2025
    nop

    .line 2026
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 2025
    invoke-static {v0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaMmiCode;->getDisableAllCallForwardingOptionsPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2027
    .local v0, "cfNumber":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disableAllCallForwardingOptions: prefixWithNumber= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2029
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->subscriptionIdToPhoneAccountHandle(I)Landroid/telecom/PhoneAccountHandle;

    move-result-object v1

    .line 2030
    .local v1, "phoneAccountHandle":Landroid/telecom/PhoneAccountHandle;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 2031
    .local v2, "extras":Landroid/os/Bundle;
    const-string v3, "android.telecom.extra.PHONE_ACCOUNT_HANDLE"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2033
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/telecom/TelecomManager;->from(Landroid/content/Context;)Landroid/telecom/TelecomManager;

    move-result-object v3

    .line 2034
    .local v3, "telecomManager":Landroid/telecom/TelecomManager;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tel:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/telecom/TelecomManager;->placeCall(Landroid/net/Uri;Landroid/os/Bundle;)V

    .line 2035
    return-void
.end method

.method public blacklist dumpPendingMmi()V
    .registers 6

    .line 2388
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPendingMMIs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 2389
    .local v0, "size":I
    const-string v1, "MtkGsmCdmaPhone"

    if-nez v0, :cond_10

    .line 2390
    const-string v2, "dumpPendingMmi: none"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2391
    return-void

    .line 2393
    :cond_10
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_11
    if-ge v2, v0, :cond_32

    .line 2394
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dumpPendingMmi: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPendingMMIs:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2393
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 2396
    .end local v2    # "i":I
    :cond_32
    return-void
.end method

.method public blacklist getApcInfo()Lcom/mediatek/internal/telephony/PseudoCellInfo;
    .registers 7

    .line 1371
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_61

    .line 1372
    new-instance v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;-><init>(Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult-IA;)V

    .line 1374
    .local v0, "result":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->lockObj:Ljava/lang/Object;

    monitor-enter v2

    .line 1375
    :try_start_f
    iput-object v1, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->infos:Lcom/mediatek/internal/telephony/PseudoCellInfo;

    .line 1376
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v4, 0x3e9

    invoke-virtual {p0, v4, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->getApcInfo(Landroid/os/Message;)V
    :try_end_1c
    .catchall {:try_start_f .. :try_end_1c} :catchall_5e

    .line 1378
    :try_start_1c
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->lockObj:Ljava/lang/Object;

    const-wide/16 v4, 0x3e8

    invoke-virtual {v3, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_23} :catch_24
    .catchall {:try_start_1c .. :try_end_23} :catchall_5e

    .line 1381
    goto :goto_28

    .line 1379
    :catch_24
    move-exception v3

    .line 1380
    .local v3, "e":Ljava/lang/InterruptedException;
    :try_start_25
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1382
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :goto_28
    monitor-exit v2
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_5e

    .line 1383
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->lockObj:Ljava/lang/Object;

    monitor-enter v3

    .line 1384
    :try_start_2c
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->infos:Lcom/mediatek/internal/telephony/PseudoCellInfo;

    if-eqz v2, :cond_52

    .line 1385
    const-string v1, "MtkGsmCdmaPhone"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getApcInfo return: list.size = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->infos:Lcom/mediatek/internal/telephony/PseudoCellInfo;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/PseudoCellInfo;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1386
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->infos:Lcom/mediatek/internal/telephony/PseudoCellInfo;

    monitor-exit v3

    return-object v1

    .line 1388
    :cond_52
    const-string v2, "MtkGsmCdmaPhone"

    const-string v4, "getApcInfo return null"

    invoke-static {v2, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1390
    monitor-exit v3

    .line 1391
    .end local v0    # "result":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;
    goto :goto_68

    .line 1390
    .restart local v0    # "result":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;
    :catchall_5b
    move-exception v1

    monitor-exit v3
    :try_end_5d
    .catchall {:try_start_2c .. :try_end_5d} :catchall_5b

    throw v1

    .line 1382
    :catchall_5e
    move-exception v1

    :try_start_5f
    monitor-exit v2
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    throw v1

    .line 1392
    .end local v0    # "result":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;
    :cond_61
    const-string v0, "MtkGsmCdmaPhone"

    const-string v2, "getApcInfo: not possible in CDMA"

    invoke-static {v0, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1394
    :goto_68
    return-object v1
.end method

.method public blacklist getAvailableNetworks(Landroid/os/Message;)V
    .registers 4
    .param p1, "response"    # Landroid/os/Message;

    .line 611
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeCdmaLte()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_15

    .line 615
    :cond_d
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "getAvailableNetworks: not possible in CDMA"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1b

    .line 612
    :cond_15
    :goto_15
    nop

    .line 613
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, p1}, Lcom/android/internal/telephony/CommandsInterface;->getAvailableNetworks(Landroid/os/Message;)V

    .line 617
    :goto_1b
    return-void
.end method

.method public blacklist getCFCallbackMessage()Landroid/os/Message;
    .registers 2

    .line 2599
    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getCFTimeSlotCallbackMessage()Landroid/os/Message;
    .registers 2

    .line 2603
    const/16 v0, 0x6d

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getCSRingingCall()Lcom/android/internal/telephony/Call;
    .registers 2

    .line 730
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCT:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    return-object v0
.end method

.method public blacklist getCallBarring(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .registers 5
    .param p1, "facility"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 2316
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallBarring(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;I)V

    .line 2317
    return-void
.end method

.method public blacklist getCallBarring(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;I)V
    .registers 12
    .param p1, "facility"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "onComplete"    # Landroid/os/Message;
    .param p4, "serviceClass"    # I

    .line 2305
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v6

    .line 2306
    .local v6, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v6, :cond_1b

    .line 2307
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "ssQueueHelper enter, getCallBarringInternal"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2308
    nop

    .line 2309
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v5

    .line 2308
    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move v3, p4

    move-object v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->getCallBarring(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Message;I)V

    goto :goto_1e

    .line 2311
    :cond_1b
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallBarringInternal(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;I)V

    .line 2313
    :goto_1e
    return-void
.end method

.method public blacklist getCallBarringInternal(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;I)V
    .registers 8
    .param p1, "facility"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "onComplete"    # Landroid/os/Message;
    .param p4, "serviceClass"    # I

    .line 2321
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_18

    .line 2338
    :cond_d
    const-string v0, "method getFacilityLock is NOT supported in CDMA!"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2339
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-virtual {p0, p3, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V

    goto :goto_66

    .line 2322
    :cond_18
    :goto_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 2325
    .local v0, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCallBarringInternal enter, facility:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", serviceClass:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", password..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2328
    const/16 v1, 0x7d6

    invoke-virtual {p0, v1, p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 2329
    .local v1, "resp":Landroid/os/Message;
    if-eqz v0, :cond_60

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    if-eqz v2, :cond_5c

    .line 2330
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isUtEnabled()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 2331
    :cond_5c
    invoke-virtual {v0, p1, p2, v1, p4}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCallBarring(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;I)V

    .line 2332
    return-void

    .line 2335
    :cond_60
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v2, p1, p2, p4, v1}, Lcom/android/internal/telephony/CommandsInterface;->queryFacilityLock(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Message;)V

    .line 2337
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    .end local v1    # "resp":Landroid/os/Message;
    nop

    .line 2341
    :goto_66
    return-void
.end method

.method public blacklist getCallForwardInTimeSlot(ILandroid/os/Message;)V
    .registers 7
    .param p1, "commandInterfaceCFReason"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 1946
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 1947
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 1950
    .local v0, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCallForwardInTimeSlot enter, CFReason:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1952
    if-eqz v0, :cond_3b

    .line 1953
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eqz v1, :cond_34

    .line 1954
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isUtEnabled()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 1955
    :cond_34
    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v1, p1, p2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallForwardInTimeSlot(ILandroid/os/Message;)V

    .line 1957
    return-void

    .line 1960
    :cond_3b
    if-nez p1, :cond_4e

    .line 1962
    const-string v1, "requesting call forwarding in time slot query."

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1965
    const/16 v1, 0x6d

    invoke-virtual {p0, v1, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1966
    .local v1, "resp":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->queryCallForwardInTimeSlotStatus(IILandroid/os/Message;)V

    .line 1969
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    .end local v1    # "resp":Landroid/os/Message;
    :cond_4e
    goto :goto_59

    .line 1970
    :cond_4f
    const-string v0, "method getCallForwardInTimeSlot is NOT supported in CDMA!"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 1971
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-virtual {p0, p2, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V

    .line 1973
    :goto_59
    return-void
.end method

.method public blacklist getCallForwardingIndicator()Z
    .registers 7

    .line 2790
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_77

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_77

    .line 2791
    const/4 v0, 0x0

    .line 2792
    .local v0, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    .line 2793
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v1, v3, v2}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    .line 2795
    :cond_1b
    const/4 v1, -0x1

    .line 2796
    .local v1, "callForwardingIndicator":I
    const-string v3, "MtkGsmCdmaPhone"

    if-eqz v0, :cond_3a

    .line 2797
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/IccRecords;->getVoiceCallForwardingFlag()I

    move-result v1

    .line 2798
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCallForwardingIndicator: from icc record = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2801
    :cond_3a
    const/4 v4, -0x1

    if-ne v1, v4, :cond_41

    .line 2802
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingIndicatorFromSharedPref()I

    move-result v1

    .line 2804
    :cond_41
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCallForwardingIndicator: iccForwardingFlag="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v0, :cond_57

    .line 2805
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/IccRecords;->getVoiceCallForwardingFlag()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_59

    :cond_57
    const-string v5, "null"

    :goto_59
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", sharedPrefFlag="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 2806
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingIndicatorFromSharedPref()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2804
    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2807
    if-ne v1, v2, :cond_75

    goto :goto_76

    :cond_75
    const/4 v2, 0x0

    :goto_76
    return v2

    .line 2809
    .end local v0    # "r":Lcom/android/internal/telephony/uicc/IccRecords;
    .end local v1    # "callForwardingIndicator":I
    :cond_77
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getCallForwardingIndicator()Z

    move-result v0

    return v0
.end method

.method public blacklist getCallForwardingOption(IILandroid/os/Message;)V
    .registers 4
    .param p1, "commandInterfaceCFReason"    # I
    .param p2, "serviceClass"    # I
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 1573
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingOptionForServiceClass(IILandroid/os/Message;)V

    .line 1574
    return-void
.end method

.method public blacklist getCallForwardingOption(ILandroid/os/Message;)V
    .registers 4
    .param p1, "commandInterfaceCFReason"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 1550
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingOptionForServiceClass(IILandroid/os/Message;)V

    .line 1553
    return-void
.end method

.method public blacklist getCallForwardingOptionForServiceClass(IILandroid/os/Message;)V
    .registers 7
    .param p1, "commandInterfaceCFReason"    # I
    .param p2, "serviceClass"    # I
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 1558
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v0

    .line 1559
    .local v0, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v0, :cond_16

    .line 1560
    const-string v1, "MtkGsmCdmaPhone"

    const-string v2, "ssQueueHelper enter, getCallForwardingOptionForServiceClass"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1561
    nop

    .line 1562
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    .line 1561
    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->getCallForwardingOptionForServiceClass(IILandroid/os/Message;I)V

    goto :goto_19

    .line 1564
    :cond_16
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingOptionInternal(IILandroid/os/Message;)V

    .line 1567
    :goto_19
    return-void
.end method

.method public blacklist getCallForwardingOptionInternal(IILandroid/os/Message;)V
    .registers 8
    .param p1, "commandInterfaceCFReason"    # I
    .param p2, "serviceClass"    # I
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 1672
    if-nez p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    invoke-virtual {p0, p3, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->useSsOverImsExt(Landroid/os/Message;Z)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 1677
    invoke-virtual {p0, p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCsRetry(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1678
    const-string v0, "UT error."

    invoke-direct {p0, p3, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingOptionCdmaCs(Landroid/os/Message;Ljava/lang/String;)V

    .line 1679
    return-void

    .line 1683
    :cond_17
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 1686
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCallForwardingOptionForServiceClass enter, CFReason:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", serviceClass:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1694
    if-eqz v0, :cond_5a

    .line 1695
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eqz v1, :cond_53

    .line 1696
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v1

    if-nez v1, :cond_53

    .line 1698
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsUtEnabledOverCdma()Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 1700
    :cond_53
    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v1, p1, p2, p3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallForwardingOptionForServiceClass(IILandroid/os/Message;)V

    .line 1702
    return-void

    .line 1705
    :cond_5a
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isValidCommandInterfaceCFReason(I)Z

    move-result v1

    if-eqz v1, :cond_75

    .line 1707
    const-string v1, "requesting call forwarding query."

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 1711
    if-nez p1, :cond_6e

    .line 1712
    const/16 v1, 0xd

    invoke-virtual {p0, v1, p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .local v1, "resp":Landroid/os/Message;
    goto :goto_6f

    .line 1714
    .end local v1    # "resp":Landroid/os/Message;
    :cond_6e
    move-object v1, p3

    .line 1716
    .restart local v1    # "resp":Landroid/os/Message;
    :goto_6f
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v3, 0x0

    invoke-interface {v2, p1, p2, v3, v1}, Lcom/android/internal/telephony/CommandsInterface;->queryCallForwardStatus(IILjava/lang/String;Landroid/os/Message;)V

    .line 1719
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/Phone;
    .end local v1    # "resp":Landroid/os/Message;
    :cond_75
    goto :goto_7b

    .line 1720
    :cond_76
    const-string v0, "CDMA CS directly."

    invoke-direct {p0, p3, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingOptionCdmaCs(Landroid/os/Message;Ljava/lang/String;)V

    .line 1722
    :goto_7b
    return-void
.end method

.method public blacklist getCallSubAddress(Landroid/os/Message;)V
    .registers 3
    .param p1, "response"    # Landroid/os/Message;

    .line 3065
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->getCallSubAddress(Landroid/os/Message;)V

    .line 3066
    return-void
.end method

.method public blacklist getCallWaiting(Landroid/os/Message;)V
    .registers 5
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 2132
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v0

    .line 2133
    .local v0, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v0, :cond_15

    .line 2134
    const-string v1, "MtkGsmCdmaPhone"

    const-string v2, "ssQueueHelper enter, getCallWaiting"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2135
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->getCallWaiting(Landroid/os/Message;I)V

    goto :goto_18

    .line 2137
    :cond_15
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallWaitingInternal(Landroid/os/Message;)V

    .line 2139
    :goto_18
    return-void
.end method

.method public blacklist getCallWaitingInternal(Landroid/os/Message;)V
    .registers 5
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 2145
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->useSsOverImsExt(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 2150
    sget-object v0, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP09:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsRegisteredOnly()Z

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCardSupportCdma(I)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 2151
    const-string v0, "IMS unregistered."

    invoke-direct {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallWaitingCdmaCs(Landroid/os/Message;Ljava/lang/String;)V

    .line 2152
    return-void

    .line 2156
    :cond_24
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCsRetry(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 2157
    const-string v0, "UT error."

    invoke-direct {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallWaitingCdmaCs(Landroid/os/Message;Ljava/lang/String;)V

    .line 2158
    return-void

    .line 2162
    :cond_30
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 2165
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    const-string v1, "MtkGsmCdmaPhone"

    const-string v2, "getCallWaiting enter"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2167
    if-eqz v0, :cond_55

    .line 2168
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eqz v1, :cond_51

    .line 2169
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v1

    if-nez v1, :cond_51

    .line 2171
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsUtEnabledOverCdma()Z

    move-result v1

    if-eqz v1, :cond_55

    .line 2173
    :cond_51
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/Phone;->getCallWaiting(Landroid/os/Message;)V

    .line 2174
    return-void

    .line 2179
    :cond_55
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v2, 0x0

    invoke-interface {v1, v2, p1}, Lcom/android/internal/telephony/CommandsInterface;->queryCallWaiting(ILandroid/os/Message;)V

    .line 2181
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/Phone;
    goto :goto_61

    .line 2182
    :cond_5c
    const-string v0, "CDMA CS directly"

    invoke-direct {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallWaitingCdmaCs(Landroid/os/Message;Ljava/lang/String;)V

    .line 2184
    :goto_61
    return-void
.end method

.method public blacklist getCdmaSubscriptionActStatus()I
    .registers 2

    .line 2539
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCdmaSSM:Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCdmaSSM:Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;

    check-cast v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSubscriptionSourceManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSubscriptionSourceManager;->getActStatus()I

    move-result v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method public blacklist getDeviceSvn()Ljava/lang/String;
    .registers 2

    .line 2713
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeCdma()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2715
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImeiSv:Ljava/lang/String;

    return-object v0

    .line 2717
    :cond_9
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getDeviceSvn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getDisable2G(Landroid/os/Message;)V
    .registers 4
    .param p1, "result"    # Landroid/os/Message;

    .line 2769
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "getDisable2G"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2770
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->getDisable2G(Landroid/os/Message;)V

    .line 2771
    return-void
.end method

.method public blacklist getEccRadioOnStatus()Z
    .registers 2

    .line 2972
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mEccRadioOnStatus:Z

    return v0
.end method

.method public blacklist getEcholocateMetrics(ILandroid/os/Message;)V
    .registers 5
    .param p1, "index"    # I
    .param p2, "response"    # Landroid/os/Message;

    .line 3074
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "getEcholocateMetrics()"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3075
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->getEcholocateMetrics(ILandroid/os/Message;)V

    .line 3076
    return-void
.end method

.method public blacklist getFemtoCellList(Landroid/os/Message;)V
    .registers 4
    .param p1, "response"    # Landroid/os/Message;

    .line 636
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "getFemtoCellList()"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->getFemtoCellList(Landroid/os/Message;)V

    .line 638
    return-void
.end method

.method public blacklist getFullIccSerialNumber()Ljava/lang/String;
    .registers 7

    .line 2665
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getFullIccSerialNumber()Ljava/lang/String;

    move-result-object v0

    .line 2666
    .local v0, "iccId":Ljava/lang/String;
    if-eqz v0, :cond_7

    .line 2667
    return-object v0

    .line 2671
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v1

    if-nez v1, :cond_27

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    if-eqz v1, :cond_27

    .line 2672
    const/4 v1, 0x0

    .line 2673
    .local v1, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v1

    .line 2674
    if-eqz v1, :cond_22

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/IccRecords;->getFullIccId()Ljava/lang/String;

    move-result-object v2

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    move-object v0, v2

    .line 2675
    if-eqz v0, :cond_27

    .line 2676
    return-object v0

    .line 2681
    .end local v1    # "r":Lcom/android/internal/telephony/uicc/IccRecords;
    :cond_27
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 2684
    .local v1, "identity":J
    :try_start_2b
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v3

    .line 2685
    .local v3, "subId":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v4

    .line 2686
    invoke-virtual {v4, v3}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v4

    .line 2687
    .local v4, "subInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v4, :cond_42

    .line 2688
    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getIccId()Ljava/lang/String;

    move-result-object v5
    :try_end_41
    .catchall {:try_start_2b .. :try_end_41} :catchall_47

    move-object v0, v5

    .line 2690
    :cond_42
    nop

    .line 2692
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2690
    return-object v0

    .line 2692
    .end local v3    # "subId":I
    .end local v4    # "subInfo":Landroid/telephony/SubscriptionInfo;
    :catchall_47
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2693
    throw v3
.end method

.method public blacklist getIWlanRegistrationState(Landroid/os/Message;)V
    .registers 3
    .param p1, "response"    # Landroid/os/Message;

    .line 3079
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->getIWlanRegistrationState(Landroid/os/Message;)V

    .line 3080
    return-void
.end method

.method public blacklist getLine1PhoneNumber()Ljava/lang/String;
    .registers 3

    .line 2877
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 2878
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/uicc/IccRecords;

    .line 2879
    .local v0, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/IccRecords;->getMsisdnNumber()Ljava/lang/String;

    move-result-object v1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    return-object v1

    .line 2881
    .end local v0    # "r":Lcom/android/internal/telephony/uicc/IccRecords;
    :cond_17
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->getMdnNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getLocatedPlmn()Ljava/lang/String;
    .registers 2

    .line 536
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getLocatedPlmn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getMvnoMatchType()Ljava/lang/String;
    .registers 6

    .line 707
    const-string v0, ""

    .line 708
    .local v0, "type":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 709
    :try_start_5
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v2

    if-eqz v2, :cond_38

    .line 710
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_20

    .line 712
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getMvnoMatchType()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 715
    :cond_20
    const-string v2, "MtkGsmCdmaPhone"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMvnoMatchType: Type = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    :cond_38
    monitor-exit v1

    .line 718
    return-object v0

    .line 717
    :catchall_3a
    move-exception v2

    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_5 .. :try_end_3c} :catchall_3a

    throw v2
.end method

.method public blacklist getMvnoPattern(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "type"    # Ljava/lang/String;

    .line 681
    const-string v0, ""

    .line 682
    .local v0, "pattern":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 683
    :try_start_5
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v2

    if-eqz v2, :cond_83

    .line 684
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_83

    .line 685
    const-string v2, "spn"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    .line 687
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getSpNameInEfSpn()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto :goto_83

    .line 689
    :cond_29
    const-string v2, "imsi"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 691
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isOperatorMvnoForImsi()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto :goto_83

    .line 693
    :cond_3f
    const-string v2, "pnn"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 694
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isOperatorMvnoForEfPnn()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto :goto_83

    .line 695
    :cond_55
    const-string v2, "gid"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 696
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/uicc/IccRecords;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/IccRecords;->getGid1()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto :goto_83

    .line 698
    :cond_6b
    const-string v2, "MtkGsmCdmaPhone"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMvnoPattern: Wrong type = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    :cond_83
    :goto_83
    monitor-exit v1

    .line 703
    return-object v0

    .line 702
    :catchall_85
    move-exception v2

    monitor-exit v1
    :try_end_87
    .catchall {:try_start_5 .. :try_end_87} :catchall_85

    throw v2
.end method

.method public blacklist getNrMapStatus()Ljava/lang/String;
    .registers 2

    .line 2965
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/NrMap;->getNrMapStatus()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2966
    :cond_13
    const-string v0, "getNrMapStatus mMtkSST == null && mMtkSST.nm == null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2967
    const-string v0, "n/a"

    return-object v0
.end method

.method public blacklist getOperatorNumeric()Ljava/lang/String;
    .registers 2

    .line 2590
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_e

    .line 2592
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCdmaSSM:Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;->getCdmaSubscriptionSource()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCdmaSubscriptionSource:I

    .line 2595
    :cond_e
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getOutgoingCallerIdDisplay(Landroid/os/Message;)V
    .registers 5
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 2060
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v0

    .line 2061
    .local v0, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v0, :cond_15

    .line 2062
    const-string v1, "MtkGsmCdmaPhone"

    const-string v2, "ssQueueHelper enter, getOutgoingCallerIdDisplay"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2063
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->getOutgoingCallerIdDisplay(Landroid/os/Message;I)V

    goto :goto_18

    .line 2065
    :cond_15
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getOutgoingCallerIdDisplayInternal(Landroid/os/Message;)V

    .line 2067
    :goto_18
    return-void
.end method

.method public blacklist getOutgoingCallerIdDisplayInternal(Landroid/os/Message;)V
    .registers 5
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 2070
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_18

    .line 2086
    :cond_d
    const-string v0, "getOutgoingCallerIdDisplay: not possible in CDMA"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2087
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V

    goto :goto_3d

    .line 2071
    :cond_18
    :goto_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 2074
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    const-string v1, "MtkGsmCdmaPhone"

    const-string v2, "getOutgoingCallerIdDisplay enter"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2076
    const/16 v1, 0x7d4

    invoke-virtual {p0, v1, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 2077
    .local v1, "resp":Landroid/os/Message;
    if-eqz v0, :cond_37

    .line 2078
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    if-nez v2, :cond_37

    .line 2079
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Phone;->getOutgoingCallerIdDisplay(Landroid/os/Message;)V

    .line 2080
    return-void

    .line 2083
    :cond_37
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v2, v1}, Lcom/android/internal/telephony/CommandsInterface;->getCLIR(Landroid/os/Message;)V

    .line 2085
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/Phone;
    .end local v1    # "resp":Landroid/os/Message;
    nop

    .line 2089
    :goto_3d
    return-void
.end method

.method public blacklist getPendingMmiCodes()Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/internal/telephony/MmiCode;",
            ">;"
        }
    .end annotation

    .line 1516
    const-string v0, "getPendingMmiCodes"

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1517
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->dumpPendingMmi()V

    .line 1519
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 1520
    .local v0, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1521
    .local v2, "imsphonePendingMMIs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/MmiCode;>;"
    if-eqz v0, :cond_38

    .line 1522
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getState()I

    move-result v3

    if-nez v3, :cond_38

    .line 1523
    nop

    .line 1524
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPendingMmiCodes()Ljava/util/List;

    move-result-object v3

    .line 1525
    .local v3, "imsMMIs":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_28
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_38

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;

    .line 1526
    .local v5, "mmi":Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1527
    .end local v5    # "mmi":Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;
    goto :goto_28

    .line 1530
    .end local v3    # "imsMMIs":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;>;"
    :cond_38
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPendingMMIs:Ljava/util/ArrayList;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1531
    .local v3, "allPendingMMIs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/MmiCode;>;"
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1532
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "allPendingMMIs.size() = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1533
    const/4 v4, 0x0

    .local v4, "i":I
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    .local v5, "s":I
    :goto_61
    if-ge v4, v5, :cond_80

    .line 1534
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dump allPendingMMIs: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1533
    add-int/lit8 v4, v4, 0x1

    goto :goto_61

    .line 1536
    .end local v4    # "i":I
    .end local v5    # "s":I
    :cond_80
    return-object v3
.end method

.method public blacklist getPol(Landroid/os/Message;)V
    .registers 3
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 1497
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->getCurrentPOLList(Landroid/os/Message;)V

    .line 1498
    return-void
.end method

.method public blacklist getPolCapability(Landroid/os/Message;)V
    .registers 3
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 1486
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->getPOLCapability(Landroid/os/Message;)V

    .line 1487
    return-void
.end method

.method public blacklist getRoamingEnable(Landroid/os/Message;)V
    .registers 4
    .param p1, "response"    # Landroid/os/Message;

    .line 2571
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "get roaming enable"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2572
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->getRoamingEnable(ILandroid/os/Message;)V

    .line 2573
    return-void
.end method

.method public blacklist getSelfActivationInstance()Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;
    .registers 2

    .line 385
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSelfActInstance:Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    return-object v0
.end method

.method public blacklist getState()Lcom/android/internal/telephony/PhoneConstants$State;
    .registers 3

    .line 2859
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v0

    .line 2863
    .local v0, "state":Lcom/android/internal/telephony/PhoneConstants$State;
    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-ne v0, v1, :cond_15

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCT:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    .line 2864
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->getHandoverConnectionSize()I

    move-result v1

    if-lez v1, :cond_15

    .line 2865
    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->OFFHOOK:Lcom/android/internal/telephony/PhoneConstants$State;

    return-object v1

    .line 2869
    :cond_15
    return-object v0
.end method

.method public blacklist getSubscriberId()Ljava/lang/String;
    .registers 4

    .line 2928
    const/4 v0, 0x0

    .line 2929
    .local v0, "subscriberId":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    .line 2930
    .local v1, "dnc":Lcom/android/internal/telephony/data/DataNetworkController;
    if-eqz v1, :cond_11

    .line 2931
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataProfileManager()Lcom/android/internal/telephony/data/DataProfileManager;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->getImsi()Ljava/lang/String;

    move-result-object v0

    .line 2933
    :cond_11
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 2934
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    .line 2936
    :cond_1b
    return-object v0
.end method

.method public blacklist getSuggestedPlmnList(IIILandroid/os/Message;)V
    .registers 6
    .param p1, "rat"    # I
    .param p2, "num"    # I
    .param p3, "timer"    # I
    .param p4, "onCompleted"    # Landroid/os/Message;

    .line 2945
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkRIL;->getSuggestedPlmnList(IIILandroid/os/Message;)V

    .line 2946
    return-void
.end method

.method public blacklist getTimeSlot()[J
    .registers 15

    .line 1921
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.vendor.radio.cfu.timeslot."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1922
    .local v0, "timeSlotKey":Ljava/lang/String;
    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1923
    .local v2, "timeSlotString":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1924
    .local v3, "timeSlot":[J
    if-eqz v2, :cond_6b

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b

    .line 1925
    const-string v1, ","

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1926
    .local v1, "timeArray":[Ljava/lang/String;
    array-length v4, v1

    const/4 v5, 0x2

    if-ne v4, v5, :cond_6b

    .line 1927
    new-array v3, v5, [J

    .line 1928
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_31
    if-ge v4, v5, :cond_6b

    .line 1929
    aget-object v6, v1, v4

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    aput-wide v6, v3, v4

    .line 1930
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v6

    .line 1931
    .local v6, "calenar":Ljava/util/Calendar;
    aget-wide v7, v3, v4

    invoke-virtual {v6, v7, v8}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1932
    const/16 v7, 0xb

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->get(I)I

    move-result v8

    .line 1933
    .local v8, "hour":I
    const/16 v9, 0xc

    invoke-virtual {v6, v9}, Ljava/util/Calendar;->get(I)I

    move-result v10

    .line 1934
    .local v10, "min":I
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v11

    invoke-static {v11}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v11

    .line 1935
    .local v11, "calenar2":Ljava/util/Calendar;
    invoke-virtual {v11, v7, v8}, Ljava/util/Calendar;->set(II)V

    .line 1936
    invoke-virtual {v11, v9, v10}, Ljava/util/Calendar;->set(II)V

    .line 1937
    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    aput-wide v12, v3, v4

    .line 1928
    .end local v6    # "calenar":Ljava/util/Calendar;
    .end local v8    # "hour":I
    .end local v10    # "min":I
    .end local v11    # "calenar2":Ljava/util/Calendar;
    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    .line 1941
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

    const-string v4, "MtkGsmCdmaPhone"

    invoke-static {v4, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1942
    return-object v3
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 12
    .param p1, "msg"    # Landroid/os/Message;

    .line 771
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_a2a

    .line 1352
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_a28

    .line 1219
    :sswitch_d
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "EVENT_GET_CALL_BARRING_COMPLETE"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1220
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1222
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_cf

    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_cf

    .line 1223
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 1224
    .local v1, "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    .line 1225
    .local v2, "err":Lcom/android/internal/telephony/CommandException$Error;
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_GET_CALL_BARRING_COMPLETE: cmdException error:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1227
    if-eqz v1, :cond_cf

    .line 1228
    sget-object v3, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP01:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v3

    if-nez v3, :cond_ad

    sget-object v3, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP09:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v3

    if-eqz v3, :cond_55

    goto :goto_ad

    .line 1236
    :cond_55
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_cf

    .line 1237
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_cf

    .line 1238
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_cf

    .line 1240
    nop

    .line 1241
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v3

    .line 1242
    .local v3, "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v4, 0x0

    .line 1243
    .local v4, "errorMsg":Ljava/lang/String;
    if-eqz v3, :cond_cf

    .line 1244
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v4

    .line 1245
    if-eqz v4, :cond_cf

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_cf

    .line 1246
    const-string v5, "MtkGsmCdmaPhone"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Create OEM error = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", msg ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1247
    new-instance v5, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v5, v2, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_cf

    .line 1229
    .end local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v4    # "errorMsg":Ljava/lang/String;
    :cond_ad
    :goto_ad
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtError(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_c8

    .line 1230
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return REQUEST_NOT_SUPPORTED"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1231
    new-instance v3, Lcom/android/internal/telephony/CommandException;

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v3, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    iput-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_cf

    .line 1234
    :cond_c8
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return Original Error"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1255
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_cf
    :goto_cf
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    .line 1256
    .local v1, "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_a28

    .line 1257
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1258
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 1175
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "onComplete":Landroid/os/Message;
    :sswitch_e1
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "EVENT_SET_CALL_BARRING_COMPLETE"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1176
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1178
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_19a

    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_19a

    .line 1179
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 1180
    .local v1, "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    .line 1181
    .restart local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_SET_CALL_BARRING_COMPLETE: cmdException error:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    if-eqz v1, :cond_19a

    .line 1184
    sget-object v3, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP01:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v3

    if-eqz v3, :cond_143

    .line 1185
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtError(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_13b

    .line 1186
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return REQUEST_NOT_SUPPORTED"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    new-instance v3, Lcom/android/internal/telephony/CommandException;

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v3, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    iput-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_19a

    .line 1190
    :cond_13b
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return Original Error"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19a

    .line 1192
    :cond_143
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_19a

    .line 1193
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_19a

    .line 1194
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19a

    .line 1196
    nop

    .line 1197
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v3

    .line 1198
    .restart local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v4, 0x0

    .line 1199
    .restart local v4    # "errorMsg":Ljava/lang/String;
    if-eqz v3, :cond_19a

    .line 1200
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v4

    .line 1201
    if-eqz v4, :cond_19a

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_19a

    .line 1202
    const-string v5, "MtkGsmCdmaPhone"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Create OEM error = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", msg ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1203
    new-instance v5, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v5, v2, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 1211
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    .end local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v4    # "errorMsg":Ljava/lang/String;
    :cond_19a
    :goto_19a
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    .line 1212
    .local v1, "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_a28

    .line 1213
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1214
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 1131
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "onComplete":Landroid/os/Message;
    :sswitch_1ac
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "EVENT_GET_CLIR_COMPLETE"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1132
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1134
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_26e

    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_26e

    .line 1135
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 1136
    .local v1, "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    .line 1137
    .restart local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_GET_CLIR_COMPLETE: cmdException error:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1139
    if-eqz v1, :cond_26e

    .line 1140
    sget-object v3, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP01:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v3

    if-nez v3, :cond_24c

    sget-object v3, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP02:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v3

    if-eqz v3, :cond_1f4

    goto :goto_24c

    .line 1148
    :cond_1f4
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_26e

    .line 1149
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_26e

    .line 1150
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_26e

    .line 1152
    nop

    .line 1153
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v3

    .line 1154
    .restart local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v4, 0x0

    .line 1155
    .restart local v4    # "errorMsg":Ljava/lang/String;
    if-eqz v3, :cond_26e

    .line 1156
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v4

    .line 1157
    if-eqz v4, :cond_26e

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_26e

    .line 1158
    const-string v5, "MtkGsmCdmaPhone"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Create OEM error = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", msg ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1159
    new-instance v5, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v5, v2, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_26e

    .line 1141
    .end local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v4    # "errorMsg":Ljava/lang/String;
    :cond_24c
    :goto_24c
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtError(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_267

    .line 1142
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return REQUEST_NOT_SUPPORTED"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1143
    new-instance v3, Lcom/android/internal/telephony/CommandException;

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v3, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    iput-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_26e

    .line 1146
    :cond_267
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return Original Error"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1167
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_26e
    :goto_26e
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    .line 1168
    .local v1, "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_a28

    .line 1169
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1170
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 773
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "onComplete":Landroid/os/Message;
    :sswitch_280
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 774
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    if-eqz v0, :cond_a28

    .line 775
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [B

    .line 776
    .local v2, "response":[B
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mOemIndRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v3, :cond_29f

    if-eqz v2, :cond_29f

    .line 777
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mOemIndRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v4, Landroid/os/AsyncResult;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v4, v1, v5, v1}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 778
    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 780
    .end local v2    # "response":[B
    :cond_29f
    goto/16 :goto_a28

    .line 1319
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_2a1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallbackLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_2aa

    .line 1320
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallbackLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1322
    :cond_2aa
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "EVENT_SET_SS_PROPERTY done"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1323
    goto/16 :goto_a28

    .line 826
    :sswitch_2b3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 827
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;

    .line 831
    .local v1, "noti":Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;
    iget v3, v1, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->code:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_33a

    .line 835
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[COLP]noti.number = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->number:Ljava/lang/String;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->pii(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getForegroundCall()Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v3

    sget-object v4, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-eq v3, v4, :cond_331

    .line 837
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getForegroundCall()Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v3

    .line 838
    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    .line 839
    .local v2, "cn":Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;
    if-eqz v2, :cond_331

    .line 840
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getAddress()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_331

    .line 841
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getAddress()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->number:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_331

    .line 842
    iget-object v3, v1, Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;->number:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->setRedirectingAddress(Ljava/lang/String;)V

    .line 843
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[COLP]Redirecting address = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 844
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getRedirectingAddress()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->pii(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 843
    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    .end local v2    # "cn":Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;
    :cond_331
    const-string v2, "MtkGsmCdmaPhone"

    const-string v3, "Ignore COLP, don\'t notify SuppMessageManager to update number."

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    goto/16 :goto_a28

    .line 856
    :cond_33a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallRelatedSuppSvcRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v2

    if-nez v2, :cond_344

    .line 857
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedCrssn:Landroid/os/AsyncResult;

    .line 859
    :cond_344
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallRelatedSuppSvcRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2, v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 860
    goto/16 :goto_a28

    .line 805
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "noti":Lcom/mediatek/internal/telephony/gsm/MtkSuppCrssNotification;
    :sswitch_34b
    const-string v0, "Event EVENT_SSN_EX Received"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 806
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_a28

    .line 807
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 808
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;

    .line 810
    .local v2, "not":Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;
    iget v4, v2, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->notificationType:I

    if-ne v4, v3, :cond_39b

    .line 811
    iget v3, v2, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->code:I

    if-eqz v3, :cond_386

    iget v3, v2, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->code:I

    const/16 v4, 0xb

    if-lt v3, v4, :cond_36d

    goto :goto_386

    .line 819
    :cond_36d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected SSN_EX code:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, v2, Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;->code:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    goto :goto_39b

    .line 813
    :cond_386
    :goto_386
    new-instance v3, Landroid/os/AsyncResult;

    invoke-direct {v3, v1, v2, v1}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    move-object v0, v3

    .line 814
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsnRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-nez v1, :cond_396

    .line 815
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedSsn:Landroid/os/AsyncResult;

    .line 817
    :cond_396
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsnRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 822
    .end local v2    # "not":Lcom/mediatek/internal/telephony/gsm/MtkSuppServiceNotification;
    :cond_39b
    :goto_39b
    goto/16 :goto_a28

    .line 784
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_39d
    const-string v0, "MtkGsmCdmaPhone"

    const-string v2, "handle EVENT_GET_APC_INFO"

    invoke-static {v0, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 786
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;

    .line 787
    .local v2, "result":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;
    if-nez v2, :cond_3b6

    .line 788
    const-string v1, "MtkGsmCdmaPhone"

    const-string v3, "EVENT_GET_APC_INFO: result return null"

    invoke-static {v1, v3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    return-void

    .line 791
    :cond_3b6
    iget-object v3, v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->lockObj:Ljava/lang/Object;

    monitor-enter v3

    .line 792
    :try_start_3b9
    iget-object v4, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v4, :cond_3da

    .line 793
    const-string v4, "MtkGsmCdmaPhone"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_GET_APC_INFO: error ret null, e="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    iput-object v1, v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->infos:Lcom/mediatek/internal/telephony/PseudoCellInfo;

    goto :goto_3e5

    .line 796
    :cond_3da
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    .line 797
    .local v1, "msgs":[I
    new-instance v4, Lcom/mediatek/internal/telephony/PseudoCellInfo;

    invoke-direct {v4, v1}, Lcom/mediatek/internal/telephony/PseudoCellInfo;-><init>([I)V

    iput-object v4, v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->infos:Lcom/mediatek/internal/telephony/PseudoCellInfo;

    .line 799
    .end local v1    # "msgs":[I
    :goto_3e5
    iget-object v1, v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;->lockObj:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 800
    monitor-exit v3

    .line 801
    goto/16 :goto_a28

    .line 800
    :catchall_3ed
    move-exception v1

    monitor-exit v3
    :try_end_3ef
    .catchall {:try_start_3b9 .. :try_end_3ef} :catchall_3ed

    throw v1

    .line 1047
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "result":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$PseudoCellInfoResult;
    :sswitch_3f0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1048
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Message;

    .line 1049
    .local v2, "onComplete":Landroid/os/Message;
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_SET_CALL_WAITING_DONE: ar.exception="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1051
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v3, :cond_485

    .line 1052
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 1053
    .local v1, "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    .line 1054
    .local v3, "err":Lcom/android/internal/telephony/CommandException$Error;
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v4

    if-eqz v4, :cond_475

    .line 1055
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_475

    .line 1056
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_475

    .line 1058
    nop

    .line 1059
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v4

    .line 1060
    .local v4, "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v5, 0x0

    .line 1061
    .local v5, "errorMsg":Ljava/lang/String;
    if-eqz v4, :cond_475

    .line 1062
    invoke-virtual {v4, v3}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v5

    .line 1063
    if-eqz v5, :cond_475

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_475

    .line 1064
    const-string v6, "MtkGsmCdmaPhone"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Create OEM error = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", msg ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    new-instance v6, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v6, v3, v5}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 1071
    .end local v4    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v5    # "errorMsg":Ljava/lang/String;
    :cond_475
    if-eqz v2, :cond_483

    .line 1072
    iget-object v4, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v2, v4, v5}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1073
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 1074
    goto/16 :goto_a28

    .line 1076
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v3    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_483
    goto/16 :goto_a28

    .line 1077
    :cond_485
    if-eqz v2, :cond_a28

    .line 1078
    invoke-static {v2, v1, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1079
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 988
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "onComplete":Landroid/os/Message;
    :sswitch_48f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 989
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    const-string v4, "MtkGsmCdmaPhone"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[EVENT_GET_CALL_WAITING_]ar.exception = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    iget-object v4, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Landroid/os/Message;

    .line 992
    .local v4, "onComplete":Landroid/os/Message;
    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v5, :cond_521

    .line 993
    iget-object v5, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v5, [I

    .line 998
    .local v5, "cwArray":[I
    :try_start_4b9
    const-string v6, "MtkGsmCdmaPhone"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EVENT_GET_CALL_WAITING_DONE cwArray[0]:cwArray[1] = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v8, v5, v2

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v8, v5, v3

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1001
    aget v6, v5, v2

    if-ne v6, v3, :cond_4e9

    aget v6, v5, v3

    and-int/2addr v6, v3

    if-ne v6, v3, :cond_4e9

    move v2, v3

    .line 1004
    .local v2, "csEnable":Z
    :cond_4e9
    if-eqz v4, :cond_4f5

    .line 1005
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    invoke-static {v4, v3, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1006
    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V
    :try_end_4f3
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4b9 .. :try_end_4f3} :catch_4f6

    .line 1007
    goto/16 :goto_a28

    .line 1017
    .end local v2    # "csEnable":Z
    :cond_4f5
    goto :goto_51f

    .line 1009
    :catch_4f6
    move-exception v2

    .line 1010
    .local v2, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EVENT_GET_CALL_WAITING_DONE: improper result: err ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1011
    invoke-virtual {v2}, Ljava/lang/ArrayIndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1010
    invoke-static {v3, v6}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1012
    if-eqz v4, :cond_51f

    .line 1013
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    invoke-static {v4, v3, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1014
    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 1015
    goto/16 :goto_a28

    .line 1018
    .end local v2    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    .end local v5    # "cwArray":[I
    :cond_51f
    :goto_51f
    goto/16 :goto_a28

    .line 1019
    :cond_521
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 1020
    .restart local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    .line 1021
    .local v2, "err":Lcom/android/internal/telephony/CommandException$Error;
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_580

    .line 1022
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_580

    .line 1023
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_580

    .line 1025
    nop

    .line 1026
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v3

    .line 1027
    .local v3, "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v5, 0x0

    .line 1028
    .local v5, "errorMsg":Ljava/lang/String;
    if-eqz v3, :cond_580

    .line 1029
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v5

    .line 1030
    if-eqz v5, :cond_580

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_580

    .line 1031
    const-string v6, "MtkGsmCdmaPhone"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Create OEM error = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", msg ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1032
    new-instance v6, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v6, v2, v5}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 1038
    .end local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v5    # "errorMsg":Ljava/lang/String;
    :cond_580
    if-eqz v4, :cond_58e

    .line 1039
    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v4, v3, v5}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1040
    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 1041
    goto/16 :goto_a28

    .line 1044
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_58e
    goto/16 :goto_a28

    .line 1307
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v4    # "onComplete":Landroid/os/Message;
    :sswitch_590
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1308
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/RadioCapability;

    .line 1309
    .local v1, "rc_unsol":Lcom/android/internal/telephony/RadioCapability;
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v3, :cond_5a4

    .line 1310
    const-string v2, "MtkGsmCdmaPhone"

    const-string v3, "RIL_UNSOL_RADIO_CAPABILITY fail, don\'t change capability"

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a7

    .line 1312
    :cond_5a4
    invoke-virtual {p0, v1, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->radioCapabilityUpdated(Lcom/android/internal/telephony/RadioCapability;Z)V

    .line 1314
    :goto_5a7
    const-string v2, "MtkGsmCdmaPhone"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_UNSOL_RADIO_CAPABILITY_CHANGED: rc: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1315
    goto/16 :goto_a28

    .line 974
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "rc_unsol":Lcom/android/internal/telephony/RadioCapability;
    :sswitch_5c1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 975
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/uicc/IccRecords;

    .line 976
    .local v1, "records":Lcom/android/internal/telephony/uicc/IccRecords;
    iget-object v4, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;

    .line 977
    .local v4, "cfuEx":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;
    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v5, :cond_5e6

    if-eqz v1, :cond_5e6

    .line 978
    iget v5, p1, Landroid/os/Message;->arg1:I

    if-ne v5, v3, :cond_5dc

    move v2, v3

    :cond_5dc
    iget-object v5, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;->mSetCfNumber:Ljava/lang/String;

    invoke-virtual {v1, v3, v2, v5}, Lcom/android/internal/telephony/uicc/IccRecords;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 979
    iget-object v2, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;->mSetTimeSlot:[J

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->saveTimeSlot([J)V

    .line 981
    :cond_5e6
    iget-object v2, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;->mOnComplete:Landroid/os/Message;

    if-eqz v2, :cond_a28

    .line 982
    iget-object v2, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;->mOnComplete:Landroid/os/Message;

    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v2, v3, v5}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 983
    iget-object v2, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;->mOnComplete:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 935
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "records":Lcom/android/internal/telephony/uicc/IccRecords;
    .end local v4    # "cfuEx":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;
    :sswitch_5fa
    const-string v0, "MtkGsmCdmaPhone"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mPhoneId = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", subId = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 937
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    const-string v1, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[EVENT_GET_CALL_FORWARD_TIME_SLOT_DONE]ar.exception = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 939
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_64b

    .line 940
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [Lcom/mediatek/internal/telephony/MtkCallForwardInfo;

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->handleCfuInTimeSlotQueryResult([Lcom/mediatek/internal/telephony/MtkCallForwardInfo;)V

    .line 942
    :cond_64b
    const-string v1, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[EVENT_GET_CALL_FORWARD_TIME_SLOT_DONE]msg.arg1 = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 944
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_6d5

    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_6d5

    .line 945
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 946
    .local v1, "cmdException":Lcom/android/internal/telephony/CommandException;
    const-string v4, "MtkGsmCdmaPhone"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[EVENT_GET_CALL_FORWARD_TIME_SLOT_DONE] cmdException error:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 947
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 946
    invoke-static {v4, v5}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    iget v4, p1, Landroid/os/Message;->arg1:I

    if-ne v4, v3, :cond_6bb

    if-eqz v1, :cond_6bb

    .line 950
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v3, v4, :cond_6bb

    .line 952
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    if-eqz v3, :cond_6bb

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v3, v3, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    if-eqz v3, :cond_6bb

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    iget-object v3, v3, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 953
    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getState()I

    move-result v3

    if-nez v3, :cond_6bb

    .line 954
    nop

    .line 955
    const/16 v3, 0xd

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 954
    invoke-virtual {p0, v2, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingOption(ILandroid/os/Message;)V

    .line 959
    :cond_6bb
    if-eqz v1, :cond_6d5

    .line 960
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_2:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v2, v3, :cond_6d5

    .line 961
    const-string v2, "MtkGsmCdmaPhone"

    const-string v3, "return REQUEST_NOT_SUPPORTED"

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 962
    new-instance v2, Lcom/android/internal/telephony/CommandException;

    sget-object v3, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v2, v3}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    iput-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 966
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    :cond_6d5
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    .line 967
    .local v1, "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_a28

    .line 968
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 969
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 1341
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "onComplete":Landroid/os/Message;
    :sswitch_6e7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1342
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    const-string v1, "MtkGsmCdmaPhone"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_ICC_CHANGED, phone id = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1344
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", result = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1342
    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1345
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    if-nez v1, :cond_72b

    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v1, :cond_a28

    .line 1346
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v1, v2, :cond_a28

    .line 1347
    :cond_72b
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_a28

    .line 1290
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_730
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_764

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_756

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 1291
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-nez v0, :cond_756

    const-string v0, "OP12"

    const-string v1, "persist.vendor.operator.optr"

    const-string v2, ""

    .line 1292
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_764

    .line 1293
    :cond_756
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isInEcm()Z

    move-result v0

    .line 1294
    .local v0, "inEcm":Z
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleMessage(Landroid/os/Message;)V

    .line 1295
    if-nez v0, :cond_762

    .line 1296
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyEmergencyCallRegistrants(Z)V

    .line 1298
    .end local v0    # "inEcm":Z
    :cond_762
    goto/16 :goto_a28

    .line 1300
    :cond_764
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleMessage(Landroid/os/Message;)V

    .line 1302
    goto/16 :goto_a28

    .line 1085
    :sswitch_769
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "EVENT_SET_CLIR_COMPLETE"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1086
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1087
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_77d

    .line 1088
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->saveClirSetting(I)V

    .line 1091
    :cond_77d
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_833

    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_833

    .line 1092
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 1093
    .local v1, "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    .line 1094
    .restart local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_SET_CLIR_COMPLETE: cmdException error:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1096
    if-eqz v1, :cond_833

    .line 1097
    sget-object v3, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP01:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v3

    if-nez v3, :cond_7b9

    sget-object v3, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP02:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v3

    if-eqz v3, :cond_7d4

    .line 1098
    :cond_7b9
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtError(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_7d4

    .line 1099
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return REQUEST_NOT_SUPPORTED"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    new-instance v3, Lcom/android/internal/telephony/CommandException;

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v3, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    iput-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_833

    .line 1102
    :cond_7d4
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_82c

    .line 1103
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_833

    .line 1104
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_833

    .line 1106
    nop

    .line 1107
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v3

    .line 1108
    .restart local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v4, 0x0

    .line 1109
    .local v4, "errorMsg":Ljava/lang/String;
    if-eqz v3, :cond_82b

    .line 1110
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v4

    .line 1111
    if-eqz v4, :cond_82b

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_82b

    .line 1112
    const-string v5, "MtkGsmCdmaPhone"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Create OEM error = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", msg ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    new-instance v5, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v5, v2, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 1116
    .end local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v4    # "errorMsg":Ljava/lang/String;
    :cond_82b
    goto :goto_833

    .line 1118
    :cond_82c
    const-string v3, "MtkGsmCdmaPhone"

    const-string v4, "return Original Error"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1123
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_833
    :goto_833
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    .line 1124
    .local v1, "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_a28

    .line 1125
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1126
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 1267
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "onComplete":Landroid/os/Message;
    :sswitch_845
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleMessage(Landroid/os/Message;)V

    .line 1268
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_a28

    .line 1269
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1271
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    const-string v4, "persist.vendor.radio.disable_auto_return_rplmn"

    invoke-static {v4, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_85c

    .line 1272
    move v4, v3

    goto :goto_85d

    :cond_85c
    move v4, v2

    .line 1273
    .local v4, "disable_auto_return_rplmn":Z
    :goto_85d
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x11102af

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v5

    xor-int/2addr v5, v3

    .line 1275
    .local v5, "restoreSelection":Z
    if-nez v0, :cond_86e

    goto :goto_874

    .line 1276
    :cond_86e
    iget-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v6, :cond_873

    goto :goto_874

    :cond_873
    move v2, v3

    :goto_874
    nop

    .line 1277
    .local v2, "exception":Z
    const-string v3, "MtkGsmCdmaPhone"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EVENT_SET_NETWORK_MANUAL_COMPLETE, restoreSelection="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", disable_auto_return_rplmn="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", exception="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1280
    if-nez v5, :cond_8af

    if-eqz v2, :cond_8af

    if-nez v4, :cond_8af

    .line 1282
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->clearSavedNetworkSelection()V

    .line 1283
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v3, v1}, Lcom/android/internal/telephony/CommandsInterface;->setNetworkSelectionModeAutomatic(Landroid/os/Message;)V

    .line 1285
    .end local v2    # "exception":Z
    .end local v4    # "disable_auto_return_rplmn":Z
    .end local v5    # "restoreSelection":Z
    :cond_8af
    goto/16 :goto_a28

    .line 865
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_8b1
    const-string v0, "MtkGsmCdmaPhone"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mPhoneId= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 867
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_8e9

    .line 868
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [Lcom/android/internal/telephony/CallForwardInfo;

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->handleCfuQueryResult([Lcom/android/internal/telephony/CallForwardInfo;)V

    goto :goto_948

    .line 870
    :cond_8e9
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 871
    .local v1, "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    .line 872
    .local v2, "err":Lcom/android/internal/telephony/CommandException$Error;
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v3

    if-eqz v3, :cond_948

    .line 873
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_948

    .line 874
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_948

    .line 876
    nop

    .line 877
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v3

    .line 878
    .restart local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v4, 0x0

    .line 879
    .local v4, "errorMsg":Ljava/lang/String;
    if-eqz v3, :cond_948

    .line 880
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v4

    .line 881
    if-eqz v4, :cond_948

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_948

    .line 882
    const-string v5, "MtkGsmCdmaPhone"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Create OEM error = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", msg ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 883
    new-instance v5, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v5, v2, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 889
    .end local v1    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v2    # "err":Lcom/android/internal/telephony/CommandException$Error;
    .end local v3    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v4    # "errorMsg":Ljava/lang/String;
    :cond_948
    :goto_948
    iget-object v1, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    .line 890
    .local v1, "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_a28

    .line 891
    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 892
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_a28

    .line 898
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "onComplete":Landroid/os/Message;
    :sswitch_95a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 899
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/uicc/IccRecords;

    .line 900
    .local v1, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    iget-object v4, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;

    .line 901
    .local v4, "cfu":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;
    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v5, :cond_980

    if-eqz v1, :cond_980

    .line 902
    iget v5, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;->mServiceClass:I

    and-int/2addr v5, v3

    if-eqz v5, :cond_9e3

    .line 903
    iget v5, p1, Landroid/os/Message;->arg1:I

    if-ne v5, v3, :cond_97a

    move v2, v3

    :cond_97a
    iget-object v5, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;->mSetCfNumber:Ljava/lang/String;

    invoke-virtual {p0, v3, v2, v5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    goto :goto_9e3

    .line 906
    :cond_980
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_9e3

    .line 907
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v2, Lcom/android/internal/telephony/CommandException;

    .line 908
    .local v2, "cmdException":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v2}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    .line 909
    .local v3, "err":Lcom/android/internal/telephony/CommandException$Error;
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtErrorHasMsg(Lcom/android/internal/telephony/CommandException$Error;)Z

    move-result v5

    if-eqz v5, :cond_9e3

    .line 910
    invoke-virtual {v2}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_9e3

    .line 911
    invoke-virtual {v2}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9e3

    .line 913
    nop

    .line 914
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v5

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v5

    .line 915
    .local v5, "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v6, 0x0

    .line 916
    .local v6, "errorMsg":Ljava/lang/String;
    if-eqz v5, :cond_9e3

    .line 917
    invoke-virtual {v5, v3}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v6

    .line 918
    if-eqz v6, :cond_9e3

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_9e3

    .line 919
    const-string v7, "MtkGsmCdmaPhone"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Create OEM error = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", msg ="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    new-instance v7, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v7, v3, v6}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;Ljava/lang/String;)V

    iput-object v7, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 927
    .end local v2    # "cmdException":Lcom/android/internal/telephony/CommandException;
    .end local v3    # "err":Lcom/android/internal/telephony/CommandException$Error;
    .end local v5    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v6    # "errorMsg":Ljava/lang/String;
    :cond_9e3
    :goto_9e3
    iget-object v2, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;->mOnComplete:Landroid/os/Message;

    if-eqz v2, :cond_a28

    .line 928
    iget-object v2, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;->mOnComplete:Landroid/os/Message;

    iget-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v2, v3, v5}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 929
    iget-object v2, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;->mOnComplete:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_a28

    .line 1328
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "r":Lcom/android/internal/telephony/uicc/IccRecords;
    .end local v4    # "cfu":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;
    :sswitch_9f6
    const-string v0, "(unknown msg)"

    .line 1329
    .local v0, "msgStr":Ljava/lang/String;
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x8

    if-ne v1, v3, :cond_a01

    .line 1330
    const-string v0, "EVENT_RADIO_OFF_OR_NOT_AVAILABLE"

    goto :goto_a09

    .line 1331
    :cond_a01
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x2d

    if-ne v1, v3, :cond_a09

    .line 1332
    const-string v0, "EVENT_MODEM_RESET"

    .line 1334
    :cond_a09
    :goto_a09
    const-string v1, "MtkGsmCdmaPhone"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "received."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1335
    invoke-virtual {p0, v2, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setEccRadioOnStatus(ZZ)V

    .line 1336
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleMessage(Landroid/os/Message;)V

    .line 1337
    nop

    .line 1355
    .end local v0    # "msgStr":Ljava/lang/String;
    :cond_a28
    :goto_a28
    return-void

    nop

    :sswitch_data_a2a
    .sparse-switch
        0x8 -> :sswitch_9f6
        0xc -> :sswitch_95a
        0xd -> :sswitch_8b1
        0x10 -> :sswitch_845
        0x12 -> :sswitch_769
        0x19 -> :sswitch_730
        0x1e -> :sswitch_6e7
        0x2d -> :sswitch_9f6
        0x6d -> :sswitch_5fa
        0x6e -> :sswitch_5c1
        0x6f -> :sswitch_590
        0x12d -> :sswitch_48f
        0x12e -> :sswitch_3f0
        0x3e9 -> :sswitch_39d
        0x3ea -> :sswitch_34b
        0x3eb -> :sswitch_2b3
        0x3ec -> :sswitch_2a1
        0x3ed -> :sswitch_280
        0x7d4 -> :sswitch_1ac
        0x7d5 -> :sswitch_e1
        0x7d6 -> :sswitch_d
    .end sparse-switch
.end method

.method public blacklist hangupAll()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 723
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCT:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hangupAll()V

    .line 724
    return-void
.end method

.method protected blacklist initOnce(Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 5
    .param p1, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 398
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->initOnce(Lcom/android/internal/telephony/CommandsInterface;)V

    .line 401
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v1, 0x6f

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->registerForRadioCapabilityChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 404
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    if-nez v0, :cond_14

    .line 405
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 407
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x3ea

    invoke-virtual {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->setOnSuppServiceNotificationEx(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 408
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x3eb

    invoke-virtual {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->setOnCallRelatedSuppSvc(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 409
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x3ed

    invoke-virtual {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->setOnUnsolOemHookRaw(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 410
    return-void
.end method

.method protected blacklist initRatSpecific(I)V
    .registers 4
    .param p1, "precisePhoneType"    # I

    .line 2699
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->initRatSpecific(I)V

    .line 2700
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2702
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getInEcmMode()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIsPhoneInEcmState:Z

    .line 2703
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIsPhoneInEcmState:Z

    if-eqz v0, :cond_19

    .line 2705
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/internal/telephony/CommandsInterface;->exitEmergencyCallbackMode(Landroid/os/Message;)V

    .line 2708
    :cond_19
    return-void
.end method

.method public blacklist invokeOemRilRequestRaw([BLandroid/os/Message;)V
    .registers 4
    .param p1, "data"    # [B
    .param p2, "response"    # Landroid/os/Message;

    .line 2735
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->invokeOemRilRequestRaw([BLandroid/os/Message;)V

    .line 2736
    return-void
.end method

.method public blacklist invokeOemRilRequestStrings([Ljava/lang/String;Landroid/os/Message;)V
    .registers 4
    .param p1, "strings"    # [Ljava/lang/String;
    .param p2, "response"    # Landroid/os/Message;

    .line 2828
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->invokeOemRilRequestStrings([Ljava/lang/String;Landroid/os/Message;)V

    .line 2829
    return-void
.end method

.method public blacklist isAllowCallWhenOos()Z
    .registers 5

    .line 3083
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    .line 3084
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 3085
    .local v0, "configManager":Landroid/telephony/CarrierConfigManager;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    const-string v2, "mtk_allow_call_when_oos_bool"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 3087
    .local v1, "isAllowCallWhenOos":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isAllowCallWhenOos-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MtkGsmCdmaPhone"

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3088
    return v1
.end method

.method public blacklist isDataSuspended()Z
    .registers 3

    .line 390
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    move-result-object v0

    .line 391
    .local v0, "dataHelper":Lcom/mediatek/internal/telephony/data/MtkDataHelper;
    if-eqz v0, :cond_11

    .line 392
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDataAllowedForConcurrent(I)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1

    .line 394
    :cond_11
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isDataSuspended()Z

    move-result v1

    return v1
.end method

.method public blacklist isEccSelectedPhone()Z
    .registers 2

    .line 2976
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIsEccSelectedPhone:Z

    return v0
.end method

.method public blacklist isGsmSsPrefer()Z
    .registers 3

    .line 2578
    const-string v0, "persist.vendor.mtk_ct_volte_support"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP09:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    .line 2579
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v0

    if-nez v0, :cond_19

    :cond_11
    sget-object v0, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP117:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2580
    :cond_19
    const/4 v0, 0x1

    return v0

    .line 2582
    :cond_1b
    return v1
.end method

.method public blacklist isIMSRegistered()Z
    .registers 3

    .line 2527
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v0

    .line 2528
    .local v0, "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    if-eqz v0, :cond_f

    .line 2529
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getIMSRegistered()Z

    move-result v1

    return v1

    .line 2531
    :cond_f
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist isImsRegisteredOnly()Z
    .registers 3

    .line 1657
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 1658
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-nez v0, :cond_12

    .line 1659
    const/4 v0, 0x1

    return v0

    .line 1661
    :cond_12
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "isImsRegisteredOnly, false"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1662
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isImsUseEnabled()Z
    .registers 8

    .line 2614
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-static {v0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    .line 2615
    .local v0, "imsManager":Lcom/android/ims/ImsManager;
    nop

    .line 2616
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v1

    .line 2617
    .local v1, "isEnhanced4gLteModeSettingEnabledByUser":Z
    const/4 v2, 0x1

    .line 2618
    .local v2, "isWfcEnabledByUser":Z
    const/4 v3, 0x1

    .line 2621
    .local v3, "isNonTtyOrTtyOnVolteEnabled":Z
    if-nez v1, :cond_19

    .line 2622
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isWfcEnabledByUser()Z

    move-result v2

    .line 2623
    invoke-virtual {v0}, Lcom/android/ims/ImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v3

    .line 2625
    :cond_19
    if-nez v1, :cond_22

    if-eqz v2, :cond_20

    if-eqz v3, :cond_20

    goto :goto_22

    :cond_20
    const/4 v4, 0x0

    goto :goto_23

    :cond_22
    :goto_22
    const/4 v4, 0x1

    .line 2627
    .local v4, "imsUseEnabled":Z
    :goto_23
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isImsUseEnabled() VolteEnableByUser: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", WfcEnableByUser: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isNonTtyOrTtyOnVolteEnabled: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "MtkGsmCdmaPhone"

    invoke-static {v6, v5}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2631
    return v4
.end method

.method protected blacklist isImsUtEnabledOverCdma()Z
    .registers 2

    .line 1541
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1542
    const/4 v0, 0x1

    return v0

    .line 1545
    :cond_8
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isImsUtEnabledOverCdma()Z

    move-result v0

    return v0
.end method

.method blacklist isInCSCall()Z
    .registers 5

    .line 734
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getForegroundCall()Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    .line 735
    .local v0, "foregroundCallState":Lcom/android/internal/telephony/Call$State;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getBackgroundCall()Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    .line 736
    .local v1, "backgroundCallState":Lcom/android/internal/telephony/Call$State;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCSRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v2

    .line 738
    .local v2, "ringingCallState":Lcom/android/internal/telephony/Call$State;
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call$State;->isAlive()Z

    move-result v3

    if-nez v3, :cond_2d

    .line 739
    invoke-virtual {v1}, Lcom/android/internal/telephony/Call$State;->isAlive()Z

    move-result v3

    if-nez v3, :cond_2d

    .line 740
    invoke-virtual {v2}, Lcom/android/internal/telephony/Call$State;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 v3, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v3, 0x1

    .line 738
    :goto_2e
    return v3
.end method

.method public blacklist isNotSupportUtToCS()Z
    .registers 4

    .line 2460
    const/4 v0, 0x0

    .line 2461
    .local v0, "r":Z
    const-string v1, "persist.vendor.mtk_ct_volte_support"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_18

    sget-object v1, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP09:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    .line 2462
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUsimCard()Z

    move-result v1

    if-nez v1, :cond_20

    :cond_18
    sget-object v1, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP117:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 2463
    :cond_20
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getRoaming()Z

    move-result v1

    if-nez v1, :cond_2b

    .line 2464
    const/4 v0, 0x1

    .line 2466
    :cond_2b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isNotSupportUtToCS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2467
    return v0
.end method

.method public blacklist isNrMapEnabled()Z
    .registers 2

    .line 2959
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/NrMap;->isNrMapEnabled()Z

    move-result v0

    return v0

    .line 2960
    :cond_13
    const-string v0, "isNrMapEnabled mMtkSST == null && mMtkSST.nm == null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2961
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isSupportCFUTimeSlot()Z
    .registers 4

    .line 2510
    const/4 v0, 0x0

    .line 2511
    .local v0, "r":Z
    sget-object v1, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP01:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 2512
    const/4 v0, 0x1

    .line 2514
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSupportCFUTimeSlot: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2515
    return v0
.end method

.method public blacklist iwlanSetRegisterCellularQualityReport(II[ILandroid/os/Message;)V
    .registers 6
    .param p1, "qualityRegister"    # I
    .param p2, "type"    # I
    .param p3, "values"    # [I
    .param p4, "result"    # Landroid/os/Message;

    .line 2941
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkRIL;->iwlanSetRegisterCellularQualityReport(II[ILandroid/os/Message;)V

    .line 2942
    return-void
.end method

.method public blacklist manuallySetNrMap(I)V
    .registers 3
    .param p1, "i"    # I

    .line 2954
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/NrMap;->manuallySetNrMap(I)V

    goto :goto_17

    .line 2955
    :cond_12
    const-string v0, "manuallySetNrMap mMtkSST == null && mMtkSST.nm == null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2956
    :goto_17
    return-void
.end method

.method protected blacklist needResetPhbIntMgr()Z
    .registers 2

    .line 2659
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist notifyImsPhoneHandoverStateChanged(Lcom/android/internal/telephony/Connection;)V
    .registers 3
    .param p1, "cn"    # Lcom/android/internal/telephony/Connection;

    .line 3058
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_9

    .line 3059
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/Phone;->notifyHandoverStateChanged(Lcom/android/internal/telephony/Connection;)V

    .line 3061
    :cond_9
    return-void
.end method

.method public blacklist notifyMtkFakeServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 3
    .param p1, "ss"    # Landroid/telephony/ServiceState;

    .line 2899
    if-nez p1, :cond_6

    .line 2900
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->enableFakeSS:Z

    goto :goto_10

    .line 2902
    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->enableFakeSS:Z

    .line 2903
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNotifier:Lcom/android/internal/telephony/PhoneNotifier;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;

    invoke-virtual {v0, p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;->notifyMtkServiceState(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;)V

    .line 2905
    :goto_10
    return-void
.end method

.method public blacklist notifyMtkServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 3
    .param p1, "ss"    # Landroid/telephony/ServiceState;

    .line 2911
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNotifier:Lcom/android/internal/telephony/PhoneNotifier;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;

    invoke-virtual {v0, p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;->notifyMtkServiceState(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;)V

    .line 2915
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 2916
    .local v0, "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    if-eqz v0, :cond_12

    .line 2917
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->notifyMtkServiceStateChanged(Landroid/telephony/ServiceState;)V

    .line 2920
    :cond_12
    return-void
.end method

.method public blacklist notifyMtkSignalStrength(Landroid/telephony/SignalStrength;)V
    .registers 3
    .param p1, "ss"    # Landroid/telephony/SignalStrength;

    .line 2923
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNotifier:Lcom/android/internal/telephony/PhoneNotifier;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;

    invoke-virtual {v0, p0, p1}, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;->notifyMtkSignalStrength(Lcom/android/internal/telephony/Phone;Landroid/telephony/SignalStrength;)V

    .line 2924
    return-void
.end method

.method public blacklist notifyServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 4
    .param p1, "ss"    # Landroid/telephony/ServiceState;

    .line 2887
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSST:Lcom/android/internal/telephony/ServiceStateTracker;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 2888
    .local v0, "mtkSST":Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->enableFakeSS:Z

    if-nez v1, :cond_10

    iget-boolean v1, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->once_pollState_done:Z

    if-eqz v1, :cond_10

    .line 2889
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyServiceStateChanged(Landroid/telephony/ServiceState;)V

    goto :goto_15

    .line 2891
    :cond_10
    const-string v1, "notifyServiceStateChanged, skip"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 2893
    :goto_15
    return-void
.end method

.method protected blacklist onCheckEmergencyCall(Z)V
    .registers 2
    .param p1, "isEmergency"    # Z

    .line 3109
    invoke-static {p1}, Lcom/mediatek/internal/telephony/imsphone/MtkLocalPhoneNumberUtils;->setIsEmergencyNumber(Z)V

    .line 3111
    return-void
.end method

.method protected blacklist onCheckIfForceHandleInCallMmiByCS()Z
    .registers 2

    .line 3095
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isInCSCall()Z

    move-result v0

    return v0
.end method

.method protected blacklist onCheckIfIgnoreServiceState()Z
    .registers 5

    .line 3172
    const-string v0, "vendor.gsm.gcf.testmode"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_c

    .line 3173
    return v3

    .line 3175
    :cond_c
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isAllowCallWhenOos()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 3176
    return v3

    .line 3178
    :cond_13
    return v1
.end method

.method protected blacklist onCheckIfIgnoreWifiOnlyModeCheck()Z
    .registers 5

    .line 3184
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v0

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    const-string v3, "wfc_ims_mode"

    invoke-static {v0, v3, v1, v2}, Landroid/telephony/SubscriptionManager;->getIntegerSubscriptionProperty(ILjava/lang/String;ILandroid/content/Context;)I

    move-result v0

    .line 3187
    .local v0, "setting":I
    if-nez v0, :cond_11

    .line 3188
    const/4 v1, 0x0

    return v1

    .line 3190
    :cond_11
    const/4 v1, 0x1

    return v1
.end method

.method protected blacklist onGetCarrierConfig(Landroid/telephony/CarrierConfigManager;)Landroid/os/PersistableBundle;
    .registers 3
    .param p1, "configManager"    # Landroid/telephony/CarrierConfigManager;

    .line 3124
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCarrierConfig:Landroid/os/PersistableBundle;

    if-nez v0, :cond_9

    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->onGetCarrierConfig(Landroid/telephony/CarrierConfigManager;)Landroid/os/PersistableBundle;

    move-result-object v0

    goto :goto_b

    .line 3125
    :cond_9
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 3124
    :goto_b
    return-object v0
.end method

.method protected blacklist onHandleInCallMmi0(Ljava/lang/String;)Z
    .registers 3
    .param p1, "dialString"    # Ljava/lang/String;

    .line 3103
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->handleUdubIncallSupplementaryService(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected blacklist onPendingMmiAdded(Ljava/lang/String;Lcom/android/internal/telephony/gsm/GsmMmiCode;)V
    .registers 5
    .param p1, "dialString"    # Ljava/lang/String;
    .param p2, "mmi"    # Lcom/android/internal/telephony/gsm/GsmMmiCode;

    .line 3199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dialInternal: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->encryptString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mmi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3201
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->dumpPendingMmi()V

    .line 3202
    return-void
.end method

.method protected blacklist onPreHandleSsnEvent(Lcom/android/internal/telephony/gsm/SuppServiceNotification;)Z
    .registers 4
    .param p1, "noti"    # Lcom/android/internal/telephony/gsm/SuppServiceNotification;

    .line 3207
    iget v0, p1, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->notificationType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 3208
    iget v0, p1, Lcom/android/internal/telephony/gsm/SuppServiceNotification;->code:I

    if-nez v0, :cond_f

    .line 3209
    const-string v0, "skip AOSP event for MT forwarded call notification"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 3210
    return v1

    .line 3213
    :cond_f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsnRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-nez v0, :cond_1f

    .line 3214
    new-instance v0, Landroid/os/AsyncResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, v1}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedSsn:Landroid/os/AsyncResult;

    .line 3216
    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist onSetUseImsForCall(Z)Z
    .registers 6
    .param p1, "useImsForCall"    # Z

    .line 3142
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isInCSCall()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 3143
    const/4 v0, 0x0

    return v0

    .line 3146
    :cond_8
    if-nez p1, :cond_54

    .line 3149
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    .line 3150
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 3151
    .local v0, "configManager":Landroid/telephony/CarrierConfigManager;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    const-string v2, "mtk_use_ims_first_for_call_bool"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 3153
    .local v1, "useImsFirstForCall":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "useImsFirstForCall = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 3154
    const/4 v2, 0x1

    if-eqz v1, :cond_42

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsUseEnabled()Z

    move-result v3

    if-eqz v3, :cond_42

    .line 3155
    return v2

    .line 3160
    :cond_42
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->shouldProcessSelfActivation()Z

    move-result v3

    if-nez v3, :cond_4e

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->useImsForPCOChanged()Z

    move-result v3

    if-eqz v3, :cond_54

    .line 3161
    :cond_4e
    const-string v3, "always use ImsPhone for self activation"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 3162
    return v2

    .line 3167
    .end local v0    # "configManager":Landroid/telephony/CarrierConfigManager;
    .end local v1    # "useImsFirstForCall":Z
    :cond_54
    return p1
.end method

.method protected blacklist onSetUseImsForUt(Z)Z
    .registers 3
    .param p1, "useImsForUt"    # Z

    .line 3132
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isInCSCall()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 3133
    const/4 v0, 0x0

    return v0

    .line 3135
    :cond_8
    return p1
.end method

.method protected blacklist onUpdateIccAvailability()V
    .registers 6

    .line 426
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaPhone;->onUpdateIccAvailability()V

    .line 428
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getUiccCardApplication()Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v0

    .line 429
    .local v0, "newUiccApplication":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplication:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 432
    .local v1, "app":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    const/4 v2, 0x0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v3

    goto :goto_18

    :cond_17
    move-object v3, v2

    .line 433
    .local v3, "newIccRecord":Lcom/android/internal/telephony/uicc/IccRecords;
    :goto_18
    if-ne v1, v0, :cond_7d

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v3, :cond_7d

    .line 436
    if-eqz v1, :cond_43

    .line 438
    const-string v4, "Removing stale icc objects."

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 440
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_39

    .line 441
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->unregisterForIccRecordEvents()V

    .line 442
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccPhoneBookIntManager:Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    invoke-virtual {v4, v2}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;->updateIccRecords(Lcom/android/internal/telephony/uicc/IccRecords;)V

    .line 444
    :cond_39
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 445
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplication:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 447
    :cond_43
    if-eqz v0, :cond_7d

    .line 449
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "New Uicc application found. type = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 451
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplication:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 452
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 453
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->registerForIccRecordEvents()V

    .line 454
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccPhoneBookIntManager:Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIccRecords:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/uicc/IccRecords;

    invoke-virtual {v2, v4}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;->updateIccRecords(Lcom/android/internal/telephony/uicc/IccRecords;)V

    .line 460
    :cond_7d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isPhoneTypeCdmaLte:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeCdmaLte()Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", phoneId: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " isCdmaWithoutLteCard: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 461
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCdmaWithoutLteCard()Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " mNewVoiceTech: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNewVoiceTech:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 460
    const-string v4, "MtkGsmCdmaPhone"

    invoke-static {v4, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    iget v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNewVoiceTech:I

    const/4 v4, -0x1

    if-eq v2, v4, :cond_e3

    .line 463
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeCdmaLte()Z

    move-result v2

    if-eqz v2, :cond_d2

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCdmaWithoutLteCard()Z

    move-result v2

    if-nez v2, :cond_de

    .line 464
    :cond_d2
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeCdma()Z

    move-result v2

    if-eqz v2, :cond_e3

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCdmaWithoutLteCard()Z

    move-result v2

    if-nez v2, :cond_e3

    .line 465
    :cond_de
    iget v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNewVoiceTech:I

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->updatePhoneObject(I)V

    .line 468
    :cond_e3
    return-void
.end method

.method protected blacklist phoneObjectUpdater(I)V
    .registers 2
    .param p1, "newVoiceRadioTech"    # I

    .line 2740
    iput p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mNewVoiceTech:I

    .line 2741
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->phoneObjectUpdater(I)V

    .line 2742
    return-void
.end method

.method public blacklist queryFemtoCellSystemSelectionMode(Landroid/os/Message;)V
    .registers 4
    .param p1, "response"    # Landroid/os/Message;

    .line 664
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "queryFemtoCellSystemSelectionMode()"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->queryFemtoCellSystemSelectionMode(Landroid/os/Message;)V

    .line 666
    return-void
.end method

.method public blacklist queryPhbStorageInfo(ILandroid/os/Message;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "response"    # Landroid/os/Message;

    .line 1458
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->queryPhbStorageInfo(ILandroid/os/Message;)V

    .line 1459
    return-void
.end method

.method protected blacklist reapplyUiccAppsEnablementIfNeeded(I)V
    .registers 10
    .param p1, "retries"    # I

    .line 3005
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->reapplyUiccAppsEnablementIfNeeded(I)V

    .line 3007
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlotForPhone(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v0

    .line 3009
    .local v0, "slot":Lcom/android/internal/telephony/uicc/UiccSlot;
    if-eqz v0, :cond_87

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccSlot;->getCardState()Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;->CARDSTATE_PRESENT:Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    if-ne v1, v2, :cond_87

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplicationsEnabled:Ljava/lang/Boolean;

    if-nez v1, :cond_1a

    goto :goto_87

    .line 3021
    :cond_1a
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccSlot;->getUiccCard()Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v1

    .line 3022
    .local v1, "uiccCard":Lcom/android/internal/telephony/uicc/UiccCard;
    if-nez v1, :cond_26

    .line 3023
    const-string v2, "reapplyUiccAppsEnablementIfNeeded(), uiccCard is null"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 3024
    return-void

    .line 3027
    :cond_26
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/uicc/UiccCard;->getUiccPortForPhone(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v2

    .line 3028
    .local v2, "uiccPort":Lcom/android/internal/telephony/uicc/UiccPort;
    if-nez v2, :cond_36

    .line 3029
    const-string v3, "reapplyUiccAppsEnablementIfNeeded(), uiccPort is null"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 3030
    return-void

    .line 3033
    :cond_36
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccPort;->getIccId()Ljava/lang/String;

    move-result-object v3

    .line 3034
    .local v3, "iccId":Ljava/lang/String;
    if-nez v3, :cond_42

    .line 3035
    const-string v4, "reapplyUiccAppsEnablementIfNeeded(), iccid is null"

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 3036
    return-void

    .line 3039
    :cond_42
    invoke-static {}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getInstance()Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    move-result-object v4

    .line 3040
    invoke-static {v3}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3039
    invoke-virtual {v4, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubInfoForIccId(Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object v4

    .line 3042
    .local v4, "info":Landroid/telephony/SubscriptionInfo;
    if-nez v4, :cond_52

    const/4 v5, 0x1

    goto :goto_56

    :cond_52
    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->areUiccApplicationsEnabled()Z

    move-result v5

    .line 3043
    .local v5, "expectedValue":Z
    :goto_56
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "reapplyUiccAppsEnablementIfNeeded(), expectedValue ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ,mUiccApplicationsEnabled ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplicationsEnabled:Ljava/lang/Boolean;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ,iccId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 3045
    invoke-static {v3}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3043
    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 3046
    return-void

    .line 3011
    .end local v1    # "uiccCard":Lcom/android/internal/telephony/uicc/UiccCard;
    .end local v2    # "uiccPort":Lcom/android/internal/telephony/uicc/UiccPort;
    .end local v3    # "iccId":Ljava/lang/String;
    .end local v4    # "info":Landroid/telephony/SubscriptionInfo;
    .end local v5    # "expectedValue":Z
    :cond_87
    :goto_87
    if-nez v0, :cond_a2

    .line 3012
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reapplyUiccAppsEnablementIfNeeded(), slot is null ,mUiccApplicationsEnabled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplicationsEnabled:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    goto :goto_c8

    .line 3015
    :cond_a2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reapplyUiccAppsEnablementIfNeeded(), CardState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccSlot;->getCardState()Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ,mUiccApplicationsEnabled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplicationsEnabled:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 3018
    :goto_c8
    return-void
.end method

.method public blacklist registerForCipherIndication(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 5
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 753
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 754
    return-void
.end method

.method public blacklist registerForCrssSuppServiceNotification(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 6
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 1400
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallRelatedSuppSvcRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1401
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedCrssn:Landroid/os/AsyncResult;

    if-eqz v0, :cond_13

    .line 1402
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallRelatedSuppSvcRegistrants:Lcom/android/internal/telephony/RegistrantList;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedCrssn:Landroid/os/AsyncResult;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1403
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedCrssn:Landroid/os/AsyncResult;

    .line 1405
    :cond_13
    return-void
.end method

.method public blacklist registerForNetworkInfo(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 5
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 1468
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForNetworkInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1469
    return-void
.end method

.method public blacklist registerForOemIndication(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 5
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 3050
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mOemIndRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->addUnique(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 3051
    return-void
.end method

.method public blacklist registerForSuppServiceNotification(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 6
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 1416
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/GsmCdmaPhone;->registerForSuppServiceNotification(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1419
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedSsn:Landroid/os/AsyncResult;

    if-eqz v0, :cond_11

    .line 1420
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsnRegistrants:Lcom/android/internal/telephony/RegistrantList;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedSsn:Landroid/os/AsyncResult;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 1421
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedSsn:Landroid/os/AsyncResult;

    .line 1424
    :cond_11
    return-void
.end method

.method public blacklist resetAllPhoneEccRadioOnStatus()V
    .registers 7

    .line 2994
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_1a

    aget-object v4, v0, v3

    .line 2995
    .local v4, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v4, :cond_17

    instance-of v5, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    if-eqz v5, :cond_17

    .line 2996
    move-object v5, v4

    check-cast v5, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v5, v2, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setEccRadioOnStatus(ZZ)V

    .line 2994
    .end local v4    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 2999
    :cond_1a
    return-void
.end method

.method public blacklist saveTimeSlot([J)V
    .registers 7
    .param p1, "timeSlot"    # [J

    .line 1911
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.vendor.radio.cfu.timeslot."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1912
    .local v0, "timeSlotKey":Ljava/lang/String;
    const-string v1, ""

    .line 1913
    .local v1, "timeSlotString":Ljava/lang/String;
    if-eqz p1, :cond_42

    array-length v2, p1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_42

    .line 1914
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

    .line 1916
    :cond_42
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1917
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "timeSlotString = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MtkGsmCdmaPhone"

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1918
    return-void
.end method

.method public blacklist selectFemtoCell(Lcom/mediatek/internal/telephony/FemtoCellInfo;Landroid/os/Message;)V
    .registers 5
    .param p1, "femtocell"    # Lcom/mediatek/internal/telephony/FemtoCellInfo;
    .param p2, "response"    # Landroid/os/Message;

    .line 655
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "selectFemtoCell(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->selectFemtoCell(Lcom/mediatek/internal/telephony/FemtoCellInfo;Landroid/os/Message;)V

    .line 657
    return-void
.end method

.method public blacklist selectNetworkManually(Lcom/android/internal/telephony/OperatorInfo;ZLandroid/os/Message;)V
    .registers 4
    .param p1, "network"    # Lcom/android/internal/telephony/OperatorInfo;
    .param p2, "persistSelection"    # Z
    .param p3, "response"    # Landroid/os/Message;

    .line 542
    nop

    .line 570
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/GsmCdmaPhone;->selectNetworkManually(Lcom/android/internal/telephony/OperatorInfo;ZLandroid/os/Message;)V

    .line 578
    return-void
.end method

.method blacklist sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V
    .registers 5
    .param p1, "onComplete"    # Landroid/os/Message;
    .param p2, "error"    # Lcom/android/internal/telephony/CommandException$Error;

    .line 2519
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendErrorResponse"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2520
    if-eqz p1, :cond_26

    .line 2521
    new-instance v0, Lcom/android/internal/telephony/CommandException;

    invoke-direct {v0, p2}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 2522
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 2524
    :cond_26
    return-void
.end method

.method public blacklist sendSimLockCommand(Ljava/lang/String;Landroid/os/Message;)V
    .registers 7
    .param p1, "cmd"    # Ljava/lang/String;
    .param p2, "resp"    # Landroid/os/Message;

    .line 3264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkGsmCdmaPhone sendSimLockCommand: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 3265
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 3266
    return-void

    .line 3269
    :cond_1d
    :try_start_1d
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 3270
    .local v0, "raw":[B
    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [B

    .line 3271
    .local v1, "data":[B
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3272
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    aput-byte v3, v1, v2

    .line 3273
    invoke-virtual {p0, v1, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->invokeOemRilRequestRaw([BLandroid/os/Message;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_33} :catch_34

    .line 3276
    .end local v0    # "raw":[B
    .end local v1    # "data":[B
    goto :goto_38

    .line 3274
    :catch_34
    move-exception v0

    .line 3275
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 3277
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_38
    return-void
.end method

.method public blacklist setApcMode(IZI)V
    .registers 6
    .param p1, "apcMode"    # I
    .param p2, "reportOn"    # Z
    .param p3, "reportInterval"    # I

    .line 1358
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1359
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setApcMode(IZILandroid/os/Message;)V

    goto :goto_14

    .line 1361
    :cond_d
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "setApcMode: not possible in CDMA"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1363
    :goto_14
    return-void
.end method

.method public blacklist setCallBarring(Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;)V
    .registers 11
    .param p1, "facility"    # Ljava/lang/String;
    .param p2, "lockState"    # Z
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;

    .line 2358
    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallBarring(Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;I)V

    .line 2360
    return-void
.end method

.method public blacklist setCallBarring(Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;I)V
    .registers 14
    .param p1, "facility"    # Ljava/lang/String;
    .param p2, "lockState"    # Z
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "serviceClass"    # I

    .line 2346
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v7

    .line 2347
    .local v7, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v7, :cond_1c

    .line 2348
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "ssQueueHelper enter, setCallBarring"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2349
    nop

    .line 2350
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v6

    .line 2349
    move-object v0, v7

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p5

    move-object v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->setCallBarring(Ljava/lang/String;ZLjava/lang/String;ILandroid/os/Message;I)V

    goto :goto_1f

    .line 2352
    :cond_1c
    invoke-virtual/range {p0 .. p5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallBarringInternal(Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;I)V

    .line 2354
    :goto_1f
    return-void
.end method

.method public blacklist setCallBarringInternal(Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;I)V
    .registers 15
    .param p1, "facility"    # Ljava/lang/String;
    .param p2, "lockState"    # Z
    .param p3, "password"    # Ljava/lang/String;
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "serviceClass"    # I

    .line 2364
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_18

    .line 2382
    :cond_d
    const-string v0, "method setFacilityLock is NOT supported in CDMA!"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2383
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-virtual {p0, p4, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V

    goto :goto_75

    .line 2365
    :cond_18
    :goto_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 2368
    .local v0, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCallBarring enter, facility:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", serviceClass:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", password..., lockState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2372
    const/16 v1, 0x7d5

    invoke-virtual {p0, v1, p4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 2373
    .local v8, "resp":Landroid/os/Message;
    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eqz v1, :cond_60

    .line 2374
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isUtEnabled()Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 2375
    :cond_60
    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, v8

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setCallBarring(Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;I)V

    .line 2376
    return-void

    .line 2379
    :cond_6a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p5

    move-object v7, v8

    invoke-interface/range {v2 .. v7}, Lcom/android/internal/telephony/CommandsInterface;->setFacilityLock(Ljava/lang/String;ZLjava/lang/String;ILandroid/os/Message;)V

    .line 2381
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    .end local v8    # "resp":Landroid/os/Message;
    nop

    .line 2385
    :goto_75
    return-void
.end method

.method public blacklist setCallForwardInTimeSlot(IILjava/lang/String;I[JLandroid/os/Message;)V
    .registers 25
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "timerSeconds"    # I
    .param p5, "timeSlot"    # [J
    .param p6, "onComplete"    # Landroid/os/Message;

    .line 1981
    move-object/from16 v0, p0

    move/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p6

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v1

    if-eqz v1, :cond_a6

    .line 1982
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    move-object v12, v1

    check-cast v12, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 1985
    .local v12, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCallForwardInTimeSlot enter, CFReason:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", CFAction:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v13, p1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", dialingNumber:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", timerSeconds:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v14, p4

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1989
    if-eqz v12, :cond_72

    .line 1990
    invoke-virtual {v12}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eqz v1, :cond_5f

    .line 1991
    invoke-virtual {v12}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isUtEnabled()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 1992
    :cond_5f
    move-object v1, v12

    check-cast v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setCallForwardInTimeSlot(IILjava/lang/String;I[JLandroid/os/Message;)V

    .line 1995
    return-void

    .line 1998
    :cond_72
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isValidCommandInterfaceCFAction(I)Z

    move-result v1

    if-eqz v1, :cond_a3

    if-nez v9, :cond_a3

    .line 2001
    new-instance v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;

    move-object/from16 v15, p5

    invoke-direct {v1, v10, v15, v11}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;-><init>(Ljava/lang/String;[JLandroid/os/Message;)V

    move-object v8, v1

    .line 2002
    .local v8, "cfuEx":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;
    nop

    .line 2003
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCfEnable(I)Z

    move-result v1

    .line 2002
    const/16 v2, 0x6e

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3, v8}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v16

    .line 2005
    .local v16, "resp":Landroid/os/Message;
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v4, 0x1

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v17, v8

    .end local v8    # "cfuEx":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;
    .local v17, "cfuEx":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;
    move-object/from16 v8, v16

    invoke-virtual/range {v1 .. v8}, Lcom/mediatek/internal/telephony/MtkRIL;->setCallForwardInTimeSlot(IIILjava/lang/String;I[JLandroid/os/Message;)V

    goto :goto_a5

    .line 1998
    .end local v16    # "resp":Landroid/os/Message;
    .end local v17    # "cfuEx":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$CfuEx;
    :cond_a3
    move-object/from16 v15, p5

    .line 2014
    .end local v12    # "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    :goto_a5
    goto :goto_b6

    .line 2015
    :cond_a6
    move/from16 v13, p1

    move/from16 v14, p4

    move-object/from16 v15, p5

    const-string v1, "method setCallForwardInTimeSlot is NOT supported in CDMA!"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2016
    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-virtual {v0, v11, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V

    .line 2018
    :goto_b6
    return-void
.end method

.method public blacklist setCallForwardingOption(IILjava/lang/String;IILandroid/os/Message;)V
    .registers 14
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "serviceClass"    # I
    .param p5, "timerSeconds"    # I
    .param p6, "onComplete"    # Landroid/os/Message;

    .line 1783
    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p5

    move v5, p4

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardingOptionForServiceClass(IILjava/lang/String;IILandroid/os/Message;)V

    .line 1789
    return-void
.end method

.method public blacklist setCallForwardingOption(IILjava/lang/String;ILandroid/os/Message;)V
    .registers 13
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "timerSeconds"    # I
    .param p5, "onComplete"    # Landroid/os/Message;

    .line 1748
    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardingOptionForServiceClass(IILjava/lang/String;IILandroid/os/Message;)V

    .line 1754
    return-void
.end method

.method public blacklist setCallForwardingOptionForServiceClass(IILjava/lang/String;IILandroid/os/Message;)V
    .registers 16
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "timerSeconds"    # I
    .param p5, "serviceClass"    # I
    .param p6, "onComplete"    # Landroid/os/Message;

    .line 1762
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v8

    .line 1763
    .local v8, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v8, :cond_1d

    .line 1764
    const-string v0, "MtkGsmCdmaPhone"

    const-string v1, "ssQueueHelper enter, setCallForwardingOptionForServiceClass"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1765
    nop

    .line 1767
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v7

    .line 1765
    move-object v0, v8

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v7}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->setCallForwardingOptionForServiceClass(IILjava/lang/String;IILandroid/os/Message;I)V

    goto :goto_20

    .line 1769
    :cond_1d
    invoke-virtual/range {p0 .. p6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardingOptionInternal(IILjava/lang/String;IILandroid/os/Message;)V

    .line 1773
    :goto_20
    return-void
.end method

.method public blacklist setCallForwardingOptionInternal(IILjava/lang/String;IILandroid/os/Message;)V
    .registers 16
    .param p1, "commandInterfaceCFAction"    # I
    .param p2, "commandInterfaceCFReason"    # I
    .param p3, "dialingNumber"    # Ljava/lang/String;
    .param p4, "timerSeconds"    # I
    .param p5, "serviceClass"    # I
    .param p6, "onComplete"    # Landroid/os/Message;

    .line 1801
    invoke-virtual {p0, p6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->useSsOverImsExt(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_af

    .line 1806
    invoke-virtual {p0, p6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCsRetry(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1807
    const-string v6, "UE error."

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p6

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardOptionCdmaCs(IILjava/lang/String;Landroid/os/Message;Ljava/lang/String;)V

    .line 1812
    return-void

    .line 1816
    :cond_17
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 1819
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCallForwardingOptionForServiceClass enter, CFAction:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", CFReason:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", dialingNumber:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1822
    invoke-static {p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->pii(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", timerSeconds:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", serviceClass:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1819
    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1824
    if-eqz v0, :cond_82

    .line 1825
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eqz v1, :cond_75

    .line 1826
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v1

    if-nez v1, :cond_75

    .line 1828
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsUtEnabledOverCdma()Z

    move-result v1

    if-eqz v1, :cond_82

    .line 1830
    :cond_75
    move-object v2, v0

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    move v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p5

    move v7, p4

    move-object v8, p6

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->setCallForwardingOption(IILjava/lang/String;IILandroid/os/Message;)V

    .line 1833
    return-void

    .line 1836
    :cond_82
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isValidCommandInterfaceCFAction(I)Z

    move-result v1

    if-eqz v1, :cond_ae

    .line 1837
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isValidCommandInterfaceCFReason(I)Z

    move-result v1

    if-eqz v1, :cond_ae

    .line 1840
    if-nez p2, :cond_a2

    .line 1841
    new-instance v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;

    invoke-direct {v1, p3, p6, p5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;-><init>(Ljava/lang/String;Landroid/os/Message;I)V

    .line 1842
    .local v1, "cfu":Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone$Cfu;
    nop

    .line 1843
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCfEnable(I)Z

    move-result v2

    .line 1842
    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v2, v4, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1844
    .local v1, "resp":Landroid/os/Message;
    goto :goto_a3

    .line 1845
    .end local v1    # "resp":Landroid/os/Message;
    :cond_a2
    move-object v1, p6

    .line 1847
    .restart local v1    # "resp":Landroid/os/Message;
    :goto_a3
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    move v3, p1

    move v4, p2

    move v5, p5

    move-object v6, p3

    move v7, p4

    move-object v8, v1

    invoke-interface/range {v2 .. v8}, Lcom/android/internal/telephony/CommandsInterface;->setCallForward(IIILjava/lang/String;ILandroid/os/Message;)V

    .line 1855
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/Phone;
    .end local v1    # "resp":Landroid/os/Message;
    :cond_ae
    goto :goto_b9

    .line 1857
    :cond_af
    const-string v8, "CDMA CS directly."

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p6

    invoke-direct/range {v3 .. v8}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardOptionCdmaCs(IILjava/lang/String;Landroid/os/Message;Ljava/lang/String;)V

    .line 1863
    :goto_b9
    return-void
.end method

.method public blacklist setCallSubAddress(ZLandroid/os/Message;)V
    .registers 4
    .param p1, "enable"    # Z
    .param p2, "response"    # Landroid/os/Message;

    .line 3069
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->setCallSubAddress(ZLandroid/os/Message;)V

    .line 3070
    return-void
.end method

.method public blacklist setCallWaiting(ZLandroid/os/Message;)V
    .registers 6
    .param p1, "enable"    # Z
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 2207
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v0

    .line 2208
    .local v0, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v0, :cond_15

    .line 2209
    const-string v1, "MtkGsmCdmaPhone"

    const-string v2, "ssQueueHelper, setCallWaiting"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2210
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->setCallWaiting(ZLandroid/os/Message;I)V

    goto :goto_18

    .line 2212
    :cond_15
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallWaitingInternal(ZLandroid/os/Message;)V

    .line 2214
    :goto_18
    return-void
.end method

.method public blacklist setCallWaitingInternal(ZLandroid/os/Message;)V
    .registers 10
    .param p1, "enable"    # Z
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 2218
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallWaitingController:Lcom/android/internal/telephony/CallWaitingController;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1, p2}, Lcom/android/internal/telephony/CallWaitingController;->setCallWaiting(ZILandroid/os/Message;)Z

    move-result v0

    const-string v2, "MtkGsmCdmaPhone"

    if-eqz v0, :cond_11

    .line 2220
    const-string v0, "setCallWaitingInternal - mCallWaitingController"

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2221
    return-void

    .line 2227
    :cond_11
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->useSsOverImsExt(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 2232
    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isC2kSupported()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 2233
    sget-object v0, Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;->OP09:Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isOp(Lcom/mediatek/internal/telephony/MtkOperatorUtils$OPID;)Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsRegisteredOnly()Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCardSupportCdma(I)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 2234
    const-string v0, "IMS unregistered."

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallWaitingCdmaCs(ZLandroid/os/Message;Ljava/lang/String;)V

    .line 2235
    return-void

    .line 2239
    :cond_3b
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCsRetry(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 2240
    const-string v0, "UE error."

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallWaitingCdmaCs(ZLandroid/os/Message;Ljava/lang/String;)V

    .line 2241
    return-void

    .line 2246
    :cond_47
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 2249
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setCallWaiting enter, enable:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2251
    if-eqz v0, :cond_7b

    .line 2252
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getState()I

    move-result v3

    if-eqz v3, :cond_77

    .line 2253
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v3

    if-nez v3, :cond_77

    .line 2255
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsUtEnabledOverCdma()Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 2257
    :cond_77
    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/Phone;->setCallWaiting(ZLandroid/os/Message;)V

    .line 2258
    return-void

    .line 2261
    :cond_7b
    const/4 v3, 0x1

    .line 2262
    .local v3, "serviceClass":I
    nop

    .line 2263
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "carrier_config"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/CarrierConfigManager;

    .line 2264
    .local v4, "configManager":Landroid/telephony/CarrierConfigManager;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v5

    .line 2265
    .local v5, "b":Landroid/os/PersistableBundle;
    if-eqz v5, :cond_99

    .line 2266
    const-string v6, "call_waiting_service_class_int"

    invoke-virtual {v5, v6, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2269
    :cond_99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setCallWaiting serviceClass = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2270
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1, p1, v3, p2}, Lcom/android/internal/telephony/CommandsInterface;->setCallWaiting(ZILandroid/os/Message;)V

    .line 2272
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/Phone;
    .end local v3    # "serviceClass":I
    .end local v4    # "configManager":Landroid/telephony/CarrierConfigManager;
    .end local v5    # "b":Landroid/os/PersistableBundle;
    goto :goto_ba

    .line 2273
    :cond_b5
    const-string v0, "CDMA CS directly."

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallWaitingCdmaCs(ZLandroid/os/Message;Ljava/lang/String;)V

    .line 2275
    :goto_ba
    return-void
.end method

.method public blacklist setCarrierConfigBundle(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "carrierConfig"    # Landroid/os/PersistableBundle;

    .line 3119
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 3120
    return-void
.end method

.method public blacklist setDisable2G(ZLandroid/os/Message;)V
    .registers 5
    .param p1, "mode"    # Z
    .param p2, "result"    # Landroid/os/Message;

    .line 2763
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDisable2G "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2764
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->setDisable2G(ZLandroid/os/Message;)V

    .line 2765
    return-void
.end method

.method public blacklist setEccRadioOnStatus(ZZ)V
    .registers 7
    .param p1, "isEccRadioOn"    # Z
    .param p2, "isSelectedPhoneForEmergencyCall"    # Z

    .line 2980
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mEccRadioOnStatus:Z

    if-eq v0, p1, :cond_41

    .line 2981
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ecc radio on status changed ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2982
    const-string v1, "t"

    const-string v2, "f"

    if-eqz p1, :cond_17

    move-object v3, v1

    goto :goto_18

    :cond_17
    move-object v3, v2

    :goto_18
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2983
    if-eqz p2, :cond_25

    goto :goto_26

    :cond_25
    move-object v1, v2

    :goto_26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2981
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 2984
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mEccRadioOnStatus:Z

    .line 2985
    if-eqz p1, :cond_3e

    .line 2986
    iput-boolean p2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIsEccSelectedPhone:Z

    goto :goto_41

    .line 2988
    :cond_3e
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mIsEccSelectedPhone:Z

    .line 2991
    :cond_41
    :goto_41
    return-void
.end method

.method public blacklist setFemtoCellSystemSelectionMode(ILandroid/os/Message;)V
    .registers 5
    .param p1, "mode"    # I
    .param p2, "response"    # Landroid/os/Message;

    .line 674
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFemtoCellSystemSelectionMode(), mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->setFemtoCellSystemSelectionMode(ILandroid/os/Message;)V

    .line 676
    return-void
.end method

.method public blacklist setImsRegistrationState(Z)V
    .registers 7
    .param p1, "registered"    # Z

    .line 2746
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->setImsRegistrationState(Z)V

    .line 2749
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isImsRegistered()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2750
    const-string v0, "wifi_calling"

    .line 2751
    .local v0, "notificationTag":Ljava/lang/String;
    const/4 v1, 0x1

    .line 2753
    .local v1, "notificationId":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mContext:Landroid/content/Context;

    .line 2754
    const-string v3, "notification"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 2756
    .local v2, "notificationManager":Landroid/app/NotificationManager;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setImsRegistrationState: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MtkGsmCdmaPhone"

    invoke-static {v4, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2757
    const-string v3, "wifi_calling"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    .line 2759
    .end local v0    # "notificationTag":Ljava/lang/String;
    .end local v1    # "notificationId":I
    .end local v2    # "notificationManager":Landroid/app/NotificationManager;
    :cond_3a
    return-void
.end method

.method public blacklist setNetworkSelectionModeSemiAutomatic(Lcom/android/internal/telephony/OperatorInfo;Landroid/os/Message;)V
    .registers 9
    .param p1, "network"    # Lcom/android/internal/telephony/OperatorInfo;
    .param p2, "response"    # Landroid/os/Message;

    .line 590
    new-instance v0, Lcom/android/internal/telephony/Phone$NetworkSelectMessage;

    invoke-direct {v0}, Lcom/android/internal/telephony/Phone$NetworkSelectMessage;-><init>()V

    .line 591
    .local v0, "nsm":Lcom/android/internal/telephony/Phone$NetworkSelectMessage;
    iput-object p2, v0, Lcom/android/internal/telephony/Phone$NetworkSelectMessage;->message:Landroid/os/Message;

    .line 592
    const-string v1, ""

    iput-object v1, v0, Lcom/android/internal/telephony/Phone$NetworkSelectMessage;->operatorNumeric:Ljava/lang/String;

    .line 593
    iput-object v1, v0, Lcom/android/internal/telephony/Phone$NetworkSelectMessage;->operatorAlphaLong:Ljava/lang/String;

    .line 594
    iput-object v1, v0, Lcom/android/internal/telephony/Phone$NetworkSelectMessage;->operatorAlphaShort:Ljava/lang/String;

    .line 595
    const/16 v1, 0x11

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 597
    .local v1, "msg":Landroid/os/Message;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MTK GSMPhone setNetworkSelectionModeSemiAutomatic:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MtkGsmCdmaPhone"

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 598
    const-string v2, "0"

    .line 599
    .local v2, "actype":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_44

    .line 600
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v3

    const-string v4, "3G"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_44

    .line 601
    const-string v2, "2"

    goto :goto_58

    .line 602
    :cond_44
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_58

    .line 603
    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v3

    const-string v4, "4G"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_58

    .line 604
    const-string v2, "7"

    .line 606
    :cond_58
    :goto_58
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {p1}, Lcom/android/internal/telephony/OperatorInfo;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v2, v5, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setNetworkSelectionModeManualWithAct(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Message;)V

    .line 607
    return-void
.end method

.method public blacklist setOutgoingCallerIdDisplay(ILandroid/os/Message;)V
    .registers 6
    .param p1, "commandInterfaceCLIRMode"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 2093
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v0

    .line 2094
    .local v0, "ssQueueHelper":Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    if-eqz v0, :cond_16

    .line 2095
    const-string v1, "MtkGsmCdmaPhone"

    const-string v2, "ssQueueHelper enter, setOutgoingCallerIdDisplay"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2096
    nop

    .line 2097
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    .line 2096
    invoke-virtual {v0, p1, p2, v1}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->setOutgoingCallerIdDisplay(ILandroid/os/Message;I)V

    goto :goto_19

    .line 2099
    :cond_16
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setOutgoingCallerIdDisplayInternal(ILandroid/os/Message;)V

    .line 2101
    :goto_19
    return-void
.end method

.method public blacklist setOutgoingCallerIdDisplayInternal(ILandroid/os/Message;)V
    .registers 6
    .param p1, "commandInterfaceCLIRMode"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 2105
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_18

    .line 2125
    :cond_d
    const-string v0, "setOutgoingCallerIdDisplay: not possible in CDMA"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2126
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-virtual {p0, p2, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V

    goto :goto_4f

    .line 2106
    :cond_18
    :goto_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mImsPhone:Lcom/android/internal/telephony/Phone;

    .line 2109
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setOutgoingCallerIdDisplay enter, CLIRmode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2112
    const/16 v1, 0x12

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p1, v2, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 2114
    .local v1, "resp":Landroid/os/Message;
    if-eqz v0, :cond_49

    .line 2115
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    if-nez v2, :cond_49

    .line 2116
    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/Phone;->setOutgoingCallerIdDisplay(ILandroid/os/Message;)V

    .line 2117
    return-void

    .line 2122
    :cond_49
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v2, p1, v1}, Lcom/android/internal/telephony/CommandsInterface;->setCLIR(ILandroid/os/Message;)V

    .line 2124
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/Phone;
    .end local v1    # "resp":Landroid/os/Message;
    nop

    .line 2128
    :goto_4f
    return-void
.end method

.method public blacklist setPolEntry(Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;Landroid/os/Message;)V
    .registers 7
    .param p1, "networkWithAct"    # Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 1510
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;->getPriority()I

    move-result v1

    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v2

    .line 1511
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/NetworkInfoWithAcT;->getAccessTechnology()I

    move-result v3

    .line 1510
    invoke-virtual {v0, v1, v2, v3, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->setPOLEntry(ILjava/lang/String;ILandroid/os/Message;)V

    .line 1512
    return-void
.end method

.method public blacklist setRoamingEnable([ILandroid/os/Message;)V
    .registers 6
    .param p1, "config"    # [I
    .param p2, "response"    # Landroid/os/Message;

    .line 2555
    const-string v0, "set roaming enable"

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2556
    if-eqz p1, :cond_19

    array-length v0, p1

    const/4 v2, 0x6

    if-eq v0, v2, :cond_e

    goto :goto_19

    .line 2562
    :cond_e
    const/4 v0, 0x0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    aput v1, p1, v0

    .line 2563
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->setRoamingEnable([ILandroid/os/Message;)V

    .line 2564
    return-void

    .line 2557
    :cond_19
    :goto_19
    const-string v0, "set roaming enable, invalid paramter"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2558
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->INVALID_ARGUMENTS:Lcom/android/internal/telephony/CommandException$Error;

    invoke-virtual {p0, p2, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->sendErrorResponse(Landroid/os/Message;Lcom/android/internal/telephony/CommandException$Error;)V

    .line 2559
    return-void
.end method

.method public blacklist setServiceClass(I)V
    .registers 4
    .param p1, "serviceClass"    # I

    .line 2399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setServiceClass: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2400
    const-string v0, "vendor.gsm.radio.ss.sc"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 2401
    return-void
.end method

.method public blacklist setSuppServProperty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 2833
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSuppServProperty, name = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2834
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallbackLatch:Ljava/util/concurrent/CountDownLatch;

    .line 2835
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x3ec

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, p1, p2, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->setSuppServProperty(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 2836
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCallbackDone()Z

    move-result v0

    if-nez v0, :cond_40

    .line 2838
    const-string v0, "waitForCallback: callback is not done!"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2840
    :cond_40
    return-void
.end method

.method public blacklist setVoiceCallForwardingFlag(IZLjava/lang/String;)V
    .registers 7
    .param p1, "line"    # I
    .param p2, "enable"    # Z
    .param p3, "number"    # Ljava/lang/String;

    .line 2775
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/GsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 2776
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_25

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isGsmSsPrefer()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 2777
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    if-eqz v0, :cond_25

    .line 2778
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    .line 2779
    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    .line 2780
    .local v0, "r":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eqz v0, :cond_22

    .line 2781
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/uicc/IccRecords;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 2783
    :cond_22
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyCallForwardingIndicator()V

    .line 2786
    .end local v0    # "r":Lcom/android/internal/telephony/uicc/IccRecords;
    :cond_25
    return-void
.end method

.method public blacklist shouldProcessSelfActivation()Z
    .registers 4

    .line 2641
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSelfActivationInstance()Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;->getSelfActivateState()I

    move-result v0

    .line 2643
    .local v0, "selfActivateState":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shouldProcessSelfActivation() state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2645
    const/4 v1, 0x2

    if-ne v0, v1, :cond_25

    const/4 v1, 0x1

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    :goto_26
    return v1
.end method

.method protected blacklist ssOverGsmPipeIfNeeded(Landroid/os/Message;)Z
    .registers 3
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 3222
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCsRetry(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 3223
    const/4 v0, 0x0

    return v0

    .line 3225
    :cond_8
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist switchNrMap(Z)V
    .registers 3
    .param p1, "sw"    # Z

    .line 2949
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkSST:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->nm:Lcom/mediatek/internal/telephony/NrMap;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/NrMap;->swtichNrMap(Z)V

    goto :goto_17

    .line 2950
    :cond_12
    const-string v0, "switchNrMap mMtkSST == null && mMtkSST.nm == null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->loge(Ljava/lang/String;)V

    .line 2951
    :goto_17
    return-void
.end method

.method protected blacklist switchVoiceRadioTech(I)V
    .registers 4
    .param p1, "newVoiceRadioTech"    # I

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Switching Voice Phone : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " >>> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 496
    invoke-static {p1}, Landroid/telephony/ServiceState;->isGsm(I)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "GSM"

    goto :goto_24

    :cond_22
    const-string v1, "CDMA"

    :goto_24
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 495
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 498
    invoke-static {p1}, Landroid/telephony/ServiceState;->isCdma(I)Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCdmaWithoutLteCard()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 499
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->switchPhoneType(I)V

    .line 500
    return-void

    .line 503
    :cond_40
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->switchVoiceRadioTech(I)V

    .line 504
    return-void
.end method

.method public blacklist triggerModeSwitchByEcc(ILandroid/os/Message;)V
    .registers 4
    .param p1, "mode"    # I
    .param p2, "response"    # Landroid/os/Message;

    .line 527
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->triggerModeSwitchByEcc(ILandroid/os/Message;)V

    .line 528
    return-void
.end method

.method protected blacklist uiccProfileUpdateIfNeeded()Z
    .registers 10

    .line 3230
    const-string v0, "uiccProfileUpdateIfNeeded(), enter"

    const-string v1, "MtkGsmCdmaPhone"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3231
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mPhoneId:I

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlotForPhone(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v0

    .line 3232
    .local v0, "slot":Lcom/android/internal/telephony/uicc/UiccSlot;
    const/4 v2, 0x1

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccSlot;->getCardState()Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    move-result-object v3

    sget-object v4, Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;->CARDSTATE_PRESENT:Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    if-ne v3, v4, :cond_62

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mUiccApplicationsEnabled:Ljava/lang/Boolean;

    if-nez v3, :cond_1f

    goto :goto_62

    .line 3237
    :cond_1f
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccSlot;->getUiccCard()Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v3

    .line 3238
    .local v3, "uiccCard":Lcom/android/internal/telephony/uicc/UiccCard;
    if-nez v3, :cond_26

    .line 3239
    return v2

    .line 3242
    :cond_26
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/uicc/UiccCard;->getUiccPortForPhone(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v4

    .line 3243
    .local v4, "uiccPort":Lcom/android/internal/telephony/uicc/UiccPort;
    if-nez v4, :cond_31

    .line 3244
    return v2

    .line 3247
    :cond_31
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccPort;->getIccId()Ljava/lang/String;

    move-result-object v5

    .line 3248
    .local v5, "iccId":Ljava/lang/String;
    if-nez v5, :cond_38

    .line 3249
    return v2

    .line 3252
    :cond_38
    invoke-static {}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getInstance()Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    move-result-object v6

    .line 3253
    invoke-static {v5}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3252
    invoke-virtual {v6, v7}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubInfoForIccId(Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object v6

    .line 3255
    .local v6, "info":Landroid/telephony/SubscriptionInfo;
    if-nez v6, :cond_47

    goto :goto_4b

    :cond_47
    invoke-virtual {v6}, Landroid/telephony/SubscriptionInfo;->areUiccApplicationsEnabled()Z

    move-result v2

    .line 3256
    .local v2, "expectedValue":Z
    :goto_4b
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "uiccProfileUpdateIfNeeded(), expectedValue is: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3257
    return v2

    .line 3234
    .end local v2    # "expectedValue":Z
    .end local v3    # "uiccCard":Lcom/android/internal/telephony/uicc/UiccCard;
    .end local v4    # "uiccPort":Lcom/android/internal/telephony/uicc/UiccPort;
    .end local v5    # "iccId":Ljava/lang/String;
    .end local v6    # "info":Landroid/telephony/SubscriptionInfo;
    :cond_62
    :goto_62
    return v2
.end method

.method public blacklist unregisterForCipherIndication(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 762
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCipherIndicationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 763
    return-void
.end method

.method public blacklist unregisterForCrssSuppServiceNotification(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 1408
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCallRelatedSuppSvcRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 1409
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedCrssn:Landroid/os/AsyncResult;

    .line 1410
    return-void
.end method

.method public blacklist unregisterForNetworkInfo(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 1476
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForNetworkInfo(Landroid/os/Handler;)V

    .line 1477
    return-void
.end method

.method public blacklist unregisterForOemIndication(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 3054
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mOemIndRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 3055
    return-void
.end method

.method public blacklist unregisterForSuppServiceNotification(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 1428
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->unregisterForSuppServiceNotification(Landroid/os/Handler;)V

    .line 1432
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mCachedSsn:Landroid/os/AsyncResult;

    .line 1434
    return-void
.end method

.method public blacklist useImsForPCOChanged()Z
    .registers 4

    .line 2649
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSelfActivationInstance()Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;

    move-result-object v0

    invoke-interface {v0}, Lcom/mediatek/internal/telephony/selfactivation/ISelfActivation;->getPCO520State()I

    move-result v0

    .line 2651
    .local v0, "pcoState":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pcoState() state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkGsmCdmaPhone"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2653
    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    return v1
.end method

.method public blacklist useSsOverImsExt(Landroid/os/Message;)Z
    .registers 3
    .param p1, "onComplete"    # Landroid/os/Message;

    .line 1591
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->useSsOverImsExt(Landroid/os/Message;Z)Z

    move-result v0

    return v0
.end method

.method public blacklist useSsOverImsExt(Landroid/os/Message;Z)Z
    .registers 13
    .param p1, "onComplete"    # Landroid/os/Message;
    .param p2, "isQueryCfu"    # Z

    .line 1595
    const/4 v0, 0x0

    .line 1596
    .local v0, "ret":Z
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtEnabled()Z

    move-result v1

    .line 1597
    .local v1, "isUtEnabled":Z
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v2

    .line 1598
    .local v2, "isGsmPhone":Z
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isImsUtEnabledOverCdma()Z

    move-result v3

    .line 1599
    .local v3, "isTryImsForCdma":Z
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCsRetry(Landroid/os/Message;)Z

    move-result v4

    .line 1600
    .local v4, "isCsRetry":Z
    const/4 v5, 0x0

    .line 1601
    .local v5, "isCdma4g":Z
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isCardSupportCdma(I)Z

    move-result v6

    .line 1603
    .local v6, "isCdmaCard":Z
    if-nez v1, :cond_20

    if-nez v2, :cond_20

    if-eqz v3, :cond_40

    :cond_20
    if-nez v4, :cond_40

    .line 1605
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v7

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getCdmaCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v7

    .line 1607
    .local v7, "mCdmaCardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    const/4 v0, 0x1

    .line 1608
    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isC2kSupported()Z

    move-result v8

    if-eqz v8, :cond_40

    if-eqz v6, :cond_40

    if-eqz v7, :cond_40

    .line 1609
    invoke-virtual {v7}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->is4GCard()Z

    move-result v5

    .line 1610
    if-nez v5, :cond_40

    .line 1611
    const/4 v0, 0x0

    .line 1620
    .end local v7    # "mCdmaCardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    :cond_40
    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->isC2kSupported()Z

    move-result v7

    const-string v8, "MtkGsmCdmaPhone"

    if-eqz v7, :cond_6d

    if-eqz v6, :cond_6d

    .line 1621
    if-eqz p2, :cond_67

    .line 1622
    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdma:Z

    .line 1623
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "useSsOverImsExt, qeuryCfu, mSsOverCdma = "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v9, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdma:Z

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_70

    .line 1624
    :cond_67
    iget-boolean v7, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdma:Z

    if-eqz v7, :cond_70

    .line 1625
    const/4 v0, 0x0

    goto :goto_70

    .line 1628
    :cond_6d
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdma:Z

    .line 1631
    :cond_70
    :goto_70
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "useSsOverImsExt, ret="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " (isUtEnabled:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isUtEnabled()Z

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ", isGsmPhone:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ", isTryImsForCdma:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ", isCsRetry:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ", isCdmaCard:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ", isCdma4g:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ", mSsOverCdma:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v9, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mSsOverCdma:Z

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ")"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1637
    return v0
.end method
