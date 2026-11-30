.class public Lcom/android/internal/telephony/SmsDispatchersController;
.super Landroid/os/Handler;
.source "SmsDispatchersController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;,
        Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;,
        Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;,
        Lcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;
    }
.end annotation


# static fields
.field protected static final blacklist EVENT_SMS_HANDLER_EXITING_WAITING_STATE:I = 0x11


# instance fields
.field private final blacklist mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field protected blacklist mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

.field protected blacklist mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

.field protected final blacklist mCi:Lcom/android/internal/telephony/CommandsInterface;

.field protected final blacklist mContext:Landroid/content/Context;

.field private blacklist mCurrentWaitElapsedDuration:J

.field private blacklist mCurrentWaitStartTime:J

.field private blacklist mDeliveryPendingMapFor3GPP:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mDeliveryPendingMapFor3GPP2:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mDomainSelectionResolverProxy:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;

.field private blacklist mDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

.field private blacklist mEmergencyDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

.field private blacklist mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

.field protected blacklist mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

.field private blacklist mIms:Z

.field protected blacklist mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

.field private blacklist mImsSmsFormat:Ljava/lang/String;

.field private blacklist mLastInServiceTime:J

.field protected blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mUsageMonitor:Lcom/android/internal/telephony/SmsUsageMonitor;


# direct methods
.method public static synthetic blacklist $r8$lambda$9IZlH3lMqlk8Dga9zlxh4j1pmL4(Lcom/android/internal/telephony/SmsDispatchersController;Ljava/lang/String;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/SmsDispatchersController;->lambda$handleSendSmsUsingDomainSelection$2(Ljava/lang/String;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9Xc15fBiK8GQEMfmDqc6iRhZfJQ(Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->lambda$requestDomainSelection$0(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$DtttI0kwf4PvR9nDPk9Gc_7yIK8(Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->lambda$requestDomainSelection$1(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$rgEYpP7iDWqwKeOuykQAvVPrVwg(Ljava/lang/String;Landroid/telephony/emergency/EmergencyNumber;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->lambda$isTestEmergencyNumber$3(Ljava/lang/String;Landroid/telephony/emergency/EmergencyNumber;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mlogd(Lcom/android/internal/telephony/SmsDispatchersController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 10
    .param p5    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 378
    invoke-direct {p0, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v0, -0x1

    .line 123
    iput-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mLastInServiceTime:J

    const-wide/16 v2, 0x0

    .line 125
    iput-wide v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitElapsedDuration:J

    .line 127
    iput-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitStartTime:J

    const/4 v0, 0x0

    .line 153
    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mIms:Z

    .line 154
    const-string v0, "unknown"

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsFormat:Ljava/lang/String;

    .line 157
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP:Ljava/util/HashMap;

    .line 160
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP2:Ljava/util/HashMap;

    .line 192
    new-instance v0, Lcom/android/internal/telephony/SmsDispatchersController$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/SmsDispatchersController$1;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;)V

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDomainSelectionResolverProxy:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;

    .line 435
    new-instance v0, Lcom/android/internal/telephony/SmsDispatchersController$2;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/SmsDispatchersController$2;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;)V

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 380
    const-string v1, "SmsDispatchersController"

    const-string v2, "SmsDispatchersController created"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    .line 383
    iput-object p3, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mUsageMonitor:Lcom/android/internal/telephony/SmsUsageMonitor;

    .line 384
    iget-object p3, p1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iput-object p3, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 385
    iput-object p5, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 386
    iput-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 393
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object p5

    const-class v2, Lcom/android/internal/telephony/TelephonyComponentFactory;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p5, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object p5

    .line 395
    invoke-virtual {p5, p1, p0}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeImsSmsDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)Lcom/android/internal/telephony/ImsSmsDispatcher;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    .line 397
    invoke-virtual {p5, p1, p0}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeCdmaSMSDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    .line 399
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v2

    const-class v3, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v2

    .line 400
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, p2, p1, p4}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeGsmInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    .line 403
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    check-cast v3, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;

    invoke-static {v2, p2, p1, v3, p4}, Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;->makeInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;Landroid/os/Looper;)Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    .line 407
    iget-object p2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    .line 408
    invoke-virtual {p5, p1, p0, p2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeGsmSMSDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;)Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    .line 409
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p4, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    iget-object v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    invoke-virtual {p5, p2, p4, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeSmsBroadcastUndelivered(Landroid/content/Context;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;)V

    .line 412
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/InboundSmsHandler;->registerNewMessageNotificationActionHandler(Landroid/content/Context;)V

    const/16 p1, 0xb

    const/4 p2, 0x0

    .line 414
    invoke-interface {p3, p0, p1, p2}, Lcom/android/internal/telephony/CommandsInterface;->registerForOn(Landroid/os/Handler;ILjava/lang/Object;)V

    const/16 p1, 0xc

    .line 415
    invoke-interface {p3, p0, p1, p2}, Lcom/android/internal/telephony/CommandsInterface;->registerForImsNetworkStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 417
    const-string p1, "user"

    invoke-virtual {v1, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 418
    invoke-virtual {p1}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p1

    if-eqz p1, :cond_c5

    .line 423
    iget-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    const/16 p3, 0xe

    invoke-virtual {p1, p0, p3, p2}, Lcom/android/internal/telephony/Phone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 424
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->resetPartialSegmentWaitTimer()V

    goto :goto_d2

    .line 429
    :cond_c5
    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    .line 430
    const-string p1, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 431
    invoke-virtual {v1, v0, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_d2
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 11
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 372
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/SmsDispatchersController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-void
.end method

.method private static blacklist asArrayList(Ljava/lang/Object;)Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Ljava/util/ArrayList<",
            "TT;>;"
        }
    .end annotation

    .line 1490
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1491
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private blacklist finishDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    .line 1283
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->getConnection()Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    move-result-object v1

    goto :goto_9

    :cond_8
    move-object v1, v0

    :goto_9
    if-eqz v1, :cond_e

    .line 1289
    invoke-virtual {v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->finishSelection()V

    :cond_e
    if-eqz p1, :cond_48

    .line 1293
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->getPendingRequests()Ljava/util/List;

    move-result-object v1

    .line 1295
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "finishDomainSelection: pendingRequests="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->logd(Ljava/lang/String;)V

    .line 1297
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    .line 1298
    iget-object v2, v2, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->triggerSentIntentForFailure(Ljava/util/List;)V

    goto :goto_30

    .line 1301
    :cond_42
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->clearAllRequests()V

    .line 1302
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->setConnection(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)V

    :cond_48
    return-void
.end method

.method private blacklist handleDomainSelectionTerminatedAbnormally(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleDomainSelectionTerminatedAbnormally: pendingRequests="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1314
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->getPendingRequests()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1313
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsDispatchersController;->logd(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1315
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/SmsDispatchersController;->sendAllPendingRequests(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;I)V

    const/4 p0, 0x0

    .line 1316
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->setConnection(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)V

    return-void
.end method

.method private blacklist handleInService(J)V
    .registers 8

    .line 613
    iget-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitStartTime:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    iput-wide p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitStartTime:J

    .line 617
    :cond_a
    iget-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitStartTime:J

    .line 618
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v1, 0xf

    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/32 v1, 0x5265c00

    iget-wide v3, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitElapsedDuration:J

    sub-long/2addr v1, v3

    .line 617
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 622
    iput-wide p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mLastInServiceTime:J

    return-void
.end method

.method private blacklist handleOutOfService(J)V
    .registers 3

    const-wide/16 p1, -0x1

    .line 632
    iput-wide p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mLastInServiceTime:J

    return-void
.end method

.method private blacklist handlePartialSegmentTimerExpiry(J)V
    .registers 5

    .line 636
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    invoke-virtual {v0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WaitingState"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    .line 637
    invoke-virtual {v0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/IState;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_2c

    .line 649
    :cond_23
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/android/internal/telephony/SmsBroadcastUndelivered;->scanRawTable(Landroid/content/Context;J)V

    .line 654
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->resetPartialSegmentWaitTimer()V

    return-void

    .line 638
    :cond_2c
    :goto_2c
    const-string p1, "handlePartialSegmentTimerExpiry: ignoring timer expiry as InboundSmsHandler is in WaitingState"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->logd(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist handleSendSmsUsingDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V
    .registers 8
    .param p1    # Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1142
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->isEmergency()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1143
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    if-nez v0, :cond_10

    .line 1144
    invoke-static {}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getInstance()Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    .line 1147
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    iget-object v1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-wide v2, p2, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    .line 1148
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p2, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    .line 1149
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/SmsDispatchersController;->isTestEmergencyNumber(Ljava/lang/String;)Z

    move-result v3

    .line 1147
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->startEmergencySms(Lcom/android/internal/telephony/Phone;Ljava/lang/String;Z)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    .line 1150
    new-instance v1, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;Ljava/lang/String;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->thenAccept(Ljava/util/function/Consumer;)Ljava/util/concurrent/CompletableFuture;

    goto :goto_30

    .line 1159
    :cond_2d
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/SmsDispatchersController;->requestDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V

    :goto_30
    return-void
.end method

.method private blacklist handleSmsReceivedViaIms(Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1245
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    if-eqz v0, :cond_1b

    .line 1246
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_1b

    .line 1247
    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 1248
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->onEmergencySmsReceived()V

    :cond_1b
    return-void
.end method

.method private blacklist handleSmsSentCompletedUsingDomainSelection(Ljava/lang/String;JZZZ)V
    .registers 9
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1194
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    if-eqz v0, :cond_22

    .line 1195
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 1196
    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_22

    .line 1197
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyStateTracker:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    if-eqz p5, :cond_1e

    const/4 p2, 0x2

    goto :goto_1f

    :cond_1e
    const/4 p2, 0x1

    :goto_1f
    invoke-virtual {p0, p1, p4, p2, p6}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->endSms(Ljava/lang/String;ZIZ)V

    :cond_22
    return-void
.end method

.method private blacklist isCdmaMo(I)Z
    .registers 3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_f

    .line 1019
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result p0

    if-ne v0, p0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0

    .line 1022
    :cond_f
    iget-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {p1}, Lcom/android/internal/telephony/ImsSmsDispatcher;->getFormat()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaFormat(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private blacklist isInService()Z
    .registers 1

    .line 684
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    if-eqz p0, :cond_10

    .line 685
    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getState()I

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private blacklist isSmsDomainSelectionEnabled()Z
    .registers 2

    .line 1005
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->smsDomainSelectionEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDomainSelectionResolverProxy:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;

    .line 1006
    invoke-interface {p0}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;->isDomainSelectionSupported()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private blacklist isTestEmergencyNumber(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 1265
    :try_start_1
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 1266
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getEmergencyNumberList()Ljava/util/Map;

    move-result-object p0

    .line 1267
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/NetworkScanRequestTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/internal/telephony/NetworkScanRequestTracker$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0
    :try_end_29
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_29} :catch_2a
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_29} :catch_2a

    return p0

    :catch_2a
    return v0
.end method

.method private synthetic blacklist lambda$handleSendSmsUsingDomainSelection$2(Ljava/lang/String;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V
    .registers 8

    .line 1151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startEmergencySms("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "): messageId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p2, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/android/internal/telephony/SmsDispatchersController;->logi(Ljava/lang/String;)V

    .line 1156
    invoke-direct {p0, p3, p2, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->requestDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$isTestEmergencyNumber$3(Ljava/lang/String;Landroid/telephony/emergency/EmergencyNumber;)Z
    .registers 3

    const/16 v0, 0x20

    .line 1268
    invoke-virtual {p1, v0}, Landroid/telephony/emergency/EmergencyNumber;->isFromSources(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1269
    invoke-virtual {p1}, Landroid/telephony/emergency/EmergencyNumber;->getNumber()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private synthetic blacklist lambda$requestDomainSelection$0(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V
    .registers 3

    .line 1072
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->sendAllPendingRequests(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;I)V

    .line 1073
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->finishDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    return-void
.end method

.method private synthetic blacklist lambda$requestDomainSelection$1(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Ljava/lang/Integer;)V
    .registers 3

    .line 1084
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->sendAllPendingRequests(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;I)V

    .line 1085
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->finishDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    return-void
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 2

    .line 2122
    const-string p0, "SmsDispatchersController"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4

    .line 2126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SmsDispatchersController ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist reevaluateTimerStatus()V
    .registers 7

    .line 578
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v2, 0xf

    .line 581
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 585
    iget-wide v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mLastInServiceTime:J

    const-wide/16 v4, -0x1

    cmp-long v4, v2, v4

    if-eqz v4, :cond_18

    .line 586
    iget-wide v4, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitElapsedDuration:J

    sub-long v2, v0, v2

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitElapsedDuration:J

    .line 594
    :cond_18
    iget-wide v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitElapsedDuration:J

    const-wide/32 v4, 0x5265c00

    cmp-long v2, v2, v4

    if-lez v2, :cond_27

    .line 596
    iget-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitStartTime:J

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->handlePartialSegmentTimerExpiry(J)V

    goto :goto_34

    .line 598
    :cond_27
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isInService()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 599
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->handleInService(J)V

    goto :goto_34

    .line 601
    :cond_31
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->handleOutOfService(J)V

    :goto_34
    return-void
.end method

.method private blacklist requestDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1056
    new-instance v0, Landroid/telephony/DomainSelectionService$SelectionAttributes$Builder;

    iget-object v1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1057
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1058
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Landroid/telephony/DomainSelectionService$SelectionAttributes$Builder;-><init>(III)V

    .line 1059
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->isEmergency()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/DomainSelectionService$SelectionAttributes$Builder;->setEmergency(Z)Landroid/telephony/DomainSelectionService$SelectionAttributes$Builder;

    move-result-object v0

    .line 1060
    invoke-virtual {v0}, Landroid/telephony/DomainSelectionService$SelectionAttributes$Builder;->build()Landroid/telephony/DomainSelectionService$SelectionAttributes;

    move-result-object v0

    .line 1062
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->isEmergency()Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 1064
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->getConnection()Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/domainselection/EmergencySmsDomainSelectionConnection;

    .line 1066
    invoke-virtual {v1, v0, p1}, Lcom/android/internal/telephony/domainselection/SmsDomainSelectionConnection;->requestDomainSelection(Landroid/telephony/DomainSelectionService$SelectionAttributes;Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionCallback;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    .line 1067
    new-instance v1, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    new-instance p1, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;)V

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/CompletableFuture;->thenAcceptAsync(Ljava/util/function/Consumer;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    goto :goto_53

    .line 1077
    :cond_3c
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->getConnection()Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/domainselection/SmsDomainSelectionConnection;

    .line 1078
    invoke-virtual {v1, v0, p1}, Lcom/android/internal/telephony/domainselection/SmsDomainSelectionConnection;->requestDomainSelection(Landroid/telephony/DomainSelectionService$SelectionAttributes;Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionCallback;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    .line 1079
    new-instance v1, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    new-instance p1, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/SmsDispatchersController$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;)V

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/CompletableFuture;->thenAcceptAsync(Ljava/util/function/Consumer;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    :goto_53
    return-void
.end method

.method private blacklist requestDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V
    .registers 8
    .param p1    # Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1101
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->isDomainSelectionRequested()Z

    move-result v0

    .line 1104
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->addRequest(Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;)V

    .line 1106
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->getConnection()Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    move-result-object p2

    if-nez p2, :cond_38

    .line 1107
    iget-object p2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDomainSelectionResolverProxy:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;

    iget-object v1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v2, 0x2

    .line 1109
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->isEmergency()Z

    move-result v3

    .line 1108
    invoke-interface {p2, v1, v2, v3}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;->getDomainSelectionConnection(Lcom/android/internal/telephony/Phone;IZ)Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    move-result-object p2

    if-nez p2, :cond_35

    .line 1111
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "requestDomainSelection: fallback for "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->logd(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 1114
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->sendAllPendingRequests(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;I)V

    return-void

    .line 1117
    :cond_35
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->setConnection(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)V

    :cond_38
    if-nez v0, :cond_3d

    .line 1125
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->requestDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    :cond_3d
    return-void
.end method

.method private blacklist resetPartialSegmentWaitTimer()V
    .registers 5

    .line 658
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v2, 0xf

    .line 660
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 661
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isInService()Z

    move-result v3

    if-eqz v3, :cond_22

    .line 666
    iput-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitStartTime:J

    .line 667
    iput-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mLastInServiceTime:J

    .line 669
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/32 v1, 0x5265c00

    .line 668
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_28

    :cond_22
    const-wide/16 v0, -0x1

    .line 676
    iput-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitStartTime:J

    .line 677
    iput-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mLastInServiceTime:J

    :goto_28
    const-wide/16 v0, 0x0

    .line 680
    iput-wide v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCurrentWaitElapsedDuration:J

    return-void
.end method

.method private blacklist sendAllPendingRequests(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;I)V
    .registers 11
    .param p1    # Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1330
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->getPendingRequests()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez p2, :cond_31

    .line 1342
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sendAllPendingRequests: fallback - imsAvailable="

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    .line 1343
    invoke-virtual {v4}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v4

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1342
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->logd(Ljava/lang/String;)V

    .line 1347
    iget-object p2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {p2}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result p2

    if-eqz p2, :cond_2e

    move v4, v1

    move p2, v2

    goto :goto_32

    :cond_2e
    move p2, v1

    move v4, p2

    goto :goto_32

    :cond_31
    move v4, v3

    .line 1354
    :goto_32
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_75

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    .line 1355
    iget v6, v5, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->type:I

    if-eq v6, v1, :cond_71

    if-eq v6, v2, :cond_5e

    const/4 v7, 0x3

    if-eq v6, v7, :cond_5a

    const/4 v7, 0x4

    if-eq v6, v7, :cond_4f

    goto :goto_36

    .line 1373
    :cond_4f
    iget-object v5, v5, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->tracker:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    if-ne p2, v2, :cond_55

    move v6, v1

    goto :goto_56

    :cond_55
    move v6, v3

    :goto_56
    invoke-virtual {p0, v5, v6}, Lcom/android/internal/telephony/SmsDispatchersController;->sendRetrySms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Z)V

    goto :goto_36

    .line 1370
    :cond_5a
    invoke-direct {p0, p2, v5}, Lcom/android/internal/telephony/SmsDispatchersController;->sendMultipartText(ILcom/android/internal/telephony/SmsDispatchersController$PendingRequest;)V

    goto :goto_36

    :cond_5e
    if-eqz v4, :cond_6d

    if-eq p2, v2, :cond_6d

    .line 1362
    iget-object v6, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    iget-object v7, v5, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    .line 1364
    invoke-virtual {v6, v7}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isEmergencySmsSupport(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6d

    move p2, v2

    .line 1367
    :cond_6d
    invoke-direct {p0, p2, v5}, Lcom/android/internal/telephony/SmsDispatchersController;->sendText(ILcom/android/internal/telephony/SmsDispatchersController$PendingRequest;)V

    goto :goto_36

    .line 1357
    :cond_71
    invoke-direct {p0, p2, v5}, Lcom/android/internal/telephony/SmsDispatchersController;->sendData(ILcom/android/internal/telephony/SmsDispatchersController$PendingRequest;)V

    goto :goto_36

    .line 1381
    :cond_75
    invoke-virtual {p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;->clearAllRequests()V

    return-void
.end method

.method private blacklist sendData(ILcom/android/internal/telephony/SmsDispatchersController$PendingRequest;)V
    .registers 25
    .param p2    # Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x2

    const/4 v3, 0x0

    move/from16 v4, p1

    if-ne v4, v2, :cond_2e

    .line 1395
    iget-object v4, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v7, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget v8, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destPort:I

    iget-object v9, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->data:[B

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    .line 1396
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/app/PendingIntent;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    .line 1397
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/app/PendingIntent;

    iget-boolean v12, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->isForVvm:Z

    .line 1395
    invoke-virtual/range {v4 .. v12}, Lcom/android/internal/telephony/SMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    goto :goto_85

    .line 1398
    :cond_2e
    invoke-direct/range {p0 .. p1}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaMo(I)Z

    move-result v2

    if-eqz v2, :cond_58

    .line 1399
    iget-object v4, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v7, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget v8, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destPort:I

    iget-object v9, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->data:[B

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    .line 1400
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/app/PendingIntent;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    .line 1401
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/app/PendingIntent;

    iget-boolean v12, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->isForVvm:Z

    .line 1399
    invoke-virtual/range {v4 .. v12}, Lcom/android/internal/telephony/SMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    goto :goto_85

    .line 1403
    :cond_58
    iget-object v13, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    iget-object v14, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-object v15, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget v2, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destPort:I

    iget-object v4, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->data:[B

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    .line 1404
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v19, v5

    check-cast v19, Landroid/app/PendingIntent;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    .line 1405
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Landroid/app/PendingIntent;

    iget-boolean v1, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->isForVvm:Z

    move-object/from16 v16, v0

    move/from16 v17, v2

    move-object/from16 v18, v4

    move/from16 v21, v1

    .line 1403
    invoke-virtual/range {v13 .. v21}, Lcom/android/internal/telephony/SMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    :goto_85
    return-void
.end method

.method private blacklist sendMultipartText(ILcom/android/internal/telephony/SmsDispatchersController$PendingRequest;)V
    .registers 32
    .param p2    # Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x2

    move/from16 v3, p1

    if-ne v3, v2, :cond_27

    .line 1453
    iget-object v3, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    iget-object v4, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->texts:Ljava/util/ArrayList;

    iget-object v7, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    iget-object v8, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    iget-object v9, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageUri:Landroid/net/Uri;

    iget-object v10, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-boolean v11, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->persistMessage:Z

    iget v12, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->priority:I

    iget v14, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->validityPeriod:I

    iget-wide v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    const/4 v13, 0x0

    move-wide v15, v0

    invoke-virtual/range {v3 .. v16}, Lcom/android/internal/telephony/SMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    goto :goto_81

    .line 1458
    :cond_27
    invoke-direct/range {p0 .. p1}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaMo(I)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 1459
    iget-object v3, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    iget-object v4, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->texts:Ljava/util/ArrayList;

    iget-object v7, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    iget-object v8, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    iget-object v9, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageUri:Landroid/net/Uri;

    iget-object v10, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-boolean v11, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->persistMessage:Z

    iget v12, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->priority:I

    iget-boolean v13, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->expectMore:Z

    iget v14, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->validityPeriod:I

    iget-wide v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    move-wide v15, v0

    invoke-virtual/range {v3 .. v16}, Lcom/android/internal/telephony/SMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    goto :goto_81

    .line 1464
    :cond_4c
    iget-object v15, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v2, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget-object v3, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->texts:Ljava/util/ArrayList;

    iget-object v4, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    iget-object v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageUri:Landroid/net/Uri;

    iget-object v7, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-boolean v8, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->persistMessage:Z

    iget v9, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->priority:I

    iget-boolean v10, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->expectMore:Z

    iget v11, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->validityPeriod:I

    iget-wide v12, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    move-object/from16 v16, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move/from16 v24, v9

    move/from16 v25, v10

    move/from16 v26, v11

    move-wide/from16 v27, v12

    invoke-virtual/range {v15 .. v28}, Lcom/android/internal/telephony/SMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    :goto_81
    return-void
.end method

.method private blacklist sendSmsUsingDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1176
    invoke-static {}, Lcom/android/internal/telephony/SomeArgs;->obtain()Lcom/android/internal/telephony/SomeArgs;

    move-result-object v0

    .line 1177
    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    .line 1178
    iput-object p2, v0, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    .line 1179
    iput-object p3, v0, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    const/16 p1, 0x12

    .line 1180
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private blacklist sendText(ILcom/android/internal/telephony/SmsDispatchersController$PendingRequest;)V
    .registers 35
    .param p2    # Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x2

    const/4 v3, 0x0

    move/from16 v4, p1

    if-ne v4, v2, :cond_47

    .line 1420
    iget-object v4, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->texts:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    .line 1421
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/app/PendingIntent;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/app/PendingIntent;

    iget-object v10, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageUri:Landroid/net/Uri;

    iget-object v11, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-boolean v12, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->persistMessage:Z

    iget v13, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->priority:I

    iget v15, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->validityPeriod:I

    iget-boolean v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->isForVvm:Z

    iget-wide v2, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    iget-boolean v1, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->skipShortCodeCheck:Z

    const/4 v14, 0x0

    move/from16 v16, v0

    move-wide/from16 v17, v2

    move/from16 v19, v1

    .line 1420
    invoke-virtual/range {v4 .. v19}, Lcom/android/internal/telephony/SMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V

    goto/16 :goto_db

    .line 1426
    :cond_47
    invoke-direct/range {p0 .. p1}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaMo(I)Z

    move-result v2

    if-eqz v2, :cond_8a

    .line 1427
    iget-object v4, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->texts:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    .line 1428
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/app/PendingIntent;

    iget-object v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/app/PendingIntent;

    iget-object v10, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageUri:Landroid/net/Uri;

    iget-object v11, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-boolean v12, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->persistMessage:Z

    iget v13, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->priority:I

    iget-boolean v14, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->expectMore:Z

    iget v15, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->validityPeriod:I

    iget-boolean v0, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->isForVvm:Z

    iget-wide v2, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    iget-boolean v1, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->skipShortCodeCheck:Z

    move/from16 v16, v0

    move-wide/from16 v17, v2

    move/from16 v19, v1

    .line 1427
    invoke-virtual/range {v4 .. v19}, Lcom/android/internal/telephony/SMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V

    goto :goto_db

    .line 1433
    :cond_8a
    iget-object v0, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    iget-object v2, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    iget-object v4, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->texts:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v19, v5

    check-cast v19, Ljava/lang/String;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    .line 1434
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v20, v5

    check-cast v20, Landroid/app/PendingIntent;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Landroid/app/PendingIntent;

    iget-object v3, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageUri:Landroid/net/Uri;

    iget-object v5, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    iget-boolean v6, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->persistMessage:Z

    iget v7, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->priority:I

    iget-boolean v8, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->expectMore:Z

    iget v9, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->validityPeriod:I

    iget-boolean v10, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->isForVvm:Z

    iget-wide v11, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    iget-boolean v1, v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->skipShortCodeCheck:Z

    move-object/from16 v16, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v22, v3

    move-object/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v26, v8

    move/from16 v27, v9

    move/from16 v28, v10

    move-wide/from16 v29, v11

    move/from16 v31, v1

    .line 1433
    invoke-virtual/range {v16 .. v31}, Lcom/android/internal/telephony/SMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V

    :goto_db
    return-void
.end method

.method private blacklist setImsSmsFormat(I)V
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_10

    const/4 v0, 0x2

    if-eq p1, v0, :cond_b

    .line 697
    const-string p1, "unknown"

    iput-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsFormat:Ljava/lang/String;

    goto :goto_14

    .line 694
    :cond_b
    const-string p1, "3gpp2"

    iput-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsFormat:Ljava/lang/String;

    goto :goto_14

    .line 691
    :cond_10
    const-string p1, "3gpp"

    iput-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsFormat:Ljava/lang/String;

    :goto_14
    return-void
.end method

.method private blacklist triggerDeliveryIntent(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;[B)Z
    .registers 6

    .line 2089
    iget-object p1, p1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDeliveryIntent:Landroid/app/PendingIntent;

    .line 2090
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2091
    const-string v1, "pdu"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 2092
    const-string p3, "format"

    invoke-virtual {v0, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2094
    :try_start_11
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    const/4 p2, -0x1

    invoke-virtual {p1, p0, p2, v0}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_17
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_11 .. :try_end_17} :catch_19

    const/4 p0, 0x1

    return p0

    :catch_19
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist triggerSentIntentForFailure(Landroid/app/PendingIntent;)V
    .registers 3
    .param p1    # Landroid/app/PendingIntent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 1474
    :try_start_1
    invoke-virtual {p1, v0}, Landroid/app/PendingIntent;->send(I)V
    :try_end_4
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_4} :catch_5

    goto :goto_a

    .line 1476
    :catch_5
    const-string p1, "Intent has been canceled!"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->logd(Ljava/lang/String;)V

    :goto_a
    return-void
.end method

.method private blacklist triggerSentIntentForFailure(Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;)V"
        }
    .end annotation

    .line 1481
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    .line 1482
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsDispatchersController;->triggerSentIntentForFailure(Landroid/app/PendingIntent;)V

    goto :goto_4

    :cond_14
    return-void
.end method

.method private blacklist updateImsInfo(Landroid/os/AsyncResult;)V
    .registers 5

    .line 703
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, [I

    const/4 v0, 0x1

    .line 704
    aget v1, p1, v0

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->setImsSmsFormat(I)V

    const/4 v1, 0x0

    .line 705
    aget p1, p1, v1

    if-ne p1, v0, :cond_1a

    const-string p1, "unknown"

    iget-object v2, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsFormat:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a

    goto :goto_1b

    :cond_1a
    move v0, v1

    :goto_1b
    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mIms:Z

    .line 706
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "IMS registration state: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mIms:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " format: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsFormat:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SmsDispatchersController"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public blacklist dispose()V
    .registers 2

    .line 446
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForOn(Landroid/os/Handler;)V

    .line 447
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForImsNetworkStateChanged(Landroid/os/Handler;)V

    .line 448
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/Phone;->unregisterForServiceStateChanged(Landroid/os/Handler;)V

    .line 449
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SMSDispatcher;->dispose()V

    .line 450
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SMSDispatcher;->dispose()V

    .line 451
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    invoke-virtual {v0}, Lcom/android/internal/telephony/InboundSmsHandler;->dispose()V

    .line 452
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    invoke-virtual {v0}, Lcom/android/internal/telephony/InboundSmsHandler;->dispose()V

    .line 454
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsDispatchersController;->finishDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    .line 455
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsDispatchersController;->finishDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    return-void
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 2114
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/InboundSmsHandler;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2115
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/InboundSmsHandler;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2116
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/SMSDispatcher;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2117
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/SMSDispatcher;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2118
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/SMSDispatcher;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist getDomainSelectionConnectionHolder(Z)Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    if-eqz p1, :cond_10

    .line 1036
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    if-nez v0, :cond_d

    .line 1037
    new-instance v0, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;Z)V

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    .line 1039
    :cond_d
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mEmergencyDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    return-object p0

    .line 1041
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    if-nez v0, :cond_1b

    .line 1042
    new-instance v0, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;-><init>(Lcom/android/internal/telephony/SmsDispatchersController;Z)V

    iput-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    .line 1044
    :cond_1b
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDscHolder:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    return-object p0
.end method

.method public blacklist getImsSmsFormat()Ljava/lang/String;
    .registers 2

    .line 964
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {p0}, Lcom/android/internal/telephony/ImsSmsDispatcher;->getFormat()Ljava/lang/String;

    move-result-object p0

    goto :goto_11

    :cond_f
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsFormat:Ljava/lang/String;

    :goto_11
    return-object p0
.end method

.method public blacklist getInboundSmsHandler(Z)Lcom/android/internal/telephony/InboundSmsHandler;
    .registers 2

    if-eqz p1, :cond_5

    .line 2105
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    return-object p0

    .line 2106
    :cond_5
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    return-object p0
.end method

.method public blacklist getPremiumSmsPermission(Ljava/lang/String;)I
    .registers 2

    .line 1996
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mUsageMonitor:Lcom/android/internal/telephony/SmsUsageMonitor;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SmsUsageMonitor;->getPremiumSmsPermission(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method protected blacklist getSmscAddressFromUSIMWithPhoneIdentity(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 563
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 565
    :try_start_4
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getIccSmsInterfaceManager()Lcom/android/internal/telephony/IccSmsInterfaceManager;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 567
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/IccSmsInterfaceManager;->getSmscAddressFromIccEf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 572
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_14
    move-exception p0

    goto :goto_22

    .line 569
    :cond_16
    :try_start_16
    const-string p0, "SmsDispatchersController"

    const-string p1, "getSmscAddressFromIccEf iccSmsIntMgr is null"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_14

    .line 572
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return-object p0

    :goto_22
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 573
    throw p0
.end method

.method public blacklist getUsageMonitor()Lcom/android/internal/telephony/SmsUsageMonitor;
    .registers 1

    .line 2012
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mUsageMonitor:Lcom/android/internal/telephony/SmsUsageMonitor;

    return-object p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 11

    .line 467
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_ec

    .line 551
    invoke-virtual {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaMo()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 552
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SMSDispatcher;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_ea

    .line 554
    :cond_12
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SMSDispatcher;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_ea

    .line 538
    :pswitch_19
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/SomeArgs;

    .line 539
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    .line 541
    iget-object v1, p1, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    .line 542
    iget-object v2, p1, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 544
    :try_start_29
    invoke-direct {p0, v0, v1, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->requestDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_31

    .line 546
    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    goto/16 :goto_ea

    :catchall_31
    move-exception p0

    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    .line 547
    throw p0

    .line 534
    :pswitch_36
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->handleSmsReceivedViaIms(Ljava/lang/String;)V

    goto/16 :goto_ea

    .line 529
    :pswitch_3f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->handleDomainSelectionTerminatedAbnormally(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;)V

    goto/16 :goto_ea

    .line 514
    :pswitch_48
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/SomeArgs;

    .line 515
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 516
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    .line 517
    iget-object v1, p1, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    .line 518
    iget-object v3, p1, Lcom/android/internal/telephony/SomeArgs;->arg4:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Boolean;

    .line 519
    iget-object v4, p1, Lcom/android/internal/telephony/SomeArgs;->arg5:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    .line 522
    :try_start_61
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    move-object v1, p0

    move-wide v3, v5

    move v5, v0

    move v6, v7

    move v7, v8

    .line 521
    invoke-direct/range {v1 .. v7}, Lcom/android/internal/telephony/SmsDispatchersController;->handleSmsSentCompletedUsingDomainSelection(Ljava/lang/String;JZZZ)V
    :try_end_79
    .catchall {:try_start_61 .. :try_end_79} :catchall_7d

    .line 524
    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    goto :goto_ea

    :catchall_7d
    move-exception p0

    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    .line 525
    throw p0

    .line 501
    :pswitch_82
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/SomeArgs;

    .line 502
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    .line 504
    iget-object v1, p1, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    .line 505
    iget-object v2, p1, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 507
    :try_start_92
    invoke-direct {p0, v0, v1, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->handleSendSmsUsingDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_99

    .line 509
    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    goto :goto_ea

    :catchall_99
    move-exception p0

    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    .line 510
    throw p0

    .line 497
    :pswitch_9e
    iget-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    const/16 v0, 0xe

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v0, v1}, Lcom/android/internal/telephony/Phone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 498
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->resetPartialSegmentWaitTimer()V

    goto :goto_ea

    .line 490
    :pswitch_aa
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->handlePartialSegmentTimerExpiry(J)V

    goto :goto_ea

    .line 486
    :pswitch_b6
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->reevaluateTimerStatus()V

    goto :goto_ea

    .line 474
    :pswitch_ba
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 476
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_c6

    .line 477
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->updateImsInfo(Landroid/os/AsyncResult;)V

    goto :goto_ea

    .line 479
    :cond_c6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "IMS State query failed with exp "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SmsDispatchersController"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ea

    .line 470
    :pswitch_df
    iget-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/internal/telephony/CommandsInterface;->getImsRegistrationState(Landroid/os/Message;)V

    :goto_ea
    return-void

    nop

    :pswitch_data_ec
    .packed-switch 0xb
        :pswitch_df
        :pswitch_df
        :pswitch_ba
        :pswitch_b6
        :pswitch_aa
        :pswitch_9e
        :pswitch_b6
        :pswitch_82
        :pswitch_48
        :pswitch_3f
        :pswitch_36
        :pswitch_19
    .end packed-switch
.end method

.method public blacklist handleSmsStatusReport(Ljava/lang/String;[B)V
    .registers 10

    .line 2025
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaFormat(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x40

    const/4 v2, 0x0

    if-eqz v0, :cond_5f

    .line 2027
    invoke-static {p2}, Lcom/android/internal/telephony/cdma/SmsMessage;->createFromPdu([B)Lcom/android/internal/telephony/cdma/SmsMessage;

    move-result-object v0

    if-eqz v0, :cond_91

    .line 2030
    iget v3, v0, Lcom/android/internal/telephony/cdma/SmsMessage;->mMessageRef:I

    .line 2031
    iget-object v4, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP2:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    if-nez v4, :cond_2f

    .line 2037
    iget-object v4, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    if-eqz v4, :cond_2f

    const/4 v5, 0x1

    goto :goto_30

    :cond_2f
    move v5, v2

    :goto_30
    if-eqz v4, :cond_91

    .line 2045
    invoke-virtual {v0}, Lcom/android/internal/telephony/cdma/SmsMessage;->getStatus()I

    move-result v0

    shr-int/lit8 v0, v0, 0x18

    and-int/lit8 v0, v0, 0x3

    const/4 v6, 0x2

    if-eq v0, v6, :cond_5a

    .line 2048
    iget-object v6, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    if-nez v0, :cond_42

    move v1, v2

    :cond_42
    invoke-virtual {v4, v6, v1}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->updateSentMessageStatus(Landroid/content/Context;I)V

    if-eqz v5, :cond_51

    .line 2055
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5a

    .line 2057
    :cond_51
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP2:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2060
    :cond_5a
    :goto_5a
    invoke-direct {p0, v4, p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->triggerDeliveryIntent(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;[B)Z

    move-result v2

    goto :goto_91

    .line 2065
    :cond_5f
    invoke-static {p2}, Lcom/android/internal/telephony/gsm/SmsMessage;->createFromPdu([B)Lcom/android/internal/telephony/gsm/SmsMessage;

    move-result-object v0

    if-eqz v0, :cond_91

    .line 2067
    iget v3, v0, Lcom/android/internal/telephony/gsm/SmsMessage;->mMessageRef:I

    .line 2068
    iget-object v4, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    if-eqz v4, :cond_91

    .line 2070
    invoke-virtual {v0}, Lcom/android/internal/telephony/gsm/SmsMessage;->getStatus()I

    move-result v0

    if-ge v0, v1, :cond_7f

    const/16 v1, 0x20

    if-ge v0, v1, :cond_8d

    .line 2073
    :cond_7f
    iget-object v1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v1, v0}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->updateSentMessageStatus(Landroid/content/Context;I)V

    .line 2075
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2077
    :cond_8d
    invoke-direct {p0, v4, p1, p2}, Lcom/android/internal/telephony/SmsDispatchersController;->triggerDeliveryIntent(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;[B)Z

    move-result v2

    :cond_91
    :goto_91
    if-nez v2, :cond_9a

    .line 2083
    const-string p0, "SmsDispatchersController"

    const-string p1, "handleSmsStatusReport: can not handle the status report!"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9a
    return-void
.end method

.method public blacklist injectSmsPdu(Landroid/telephony/SmsMessage;Ljava/lang/String;Lcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;ZZI)V
    .registers 14
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 746
    const-string v0, "SmsDispatchersController:injectSmsPdu"

    const-string v1, "SmsDispatchersController"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    if-nez p1, :cond_16

    .line 749
    :try_start_a
    const-string p0, "injectSmsPdu: createFromPdu returned null"

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    invoke-interface {p3, v0}, Lcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;->onSmsInjectedResult(I)V

    return-void

    :catch_13
    move-exception p0

    goto/16 :goto_a3

    :cond_16
    if-nez p4, :cond_29

    .line 755
    invoke-virtual {p1}, Landroid/telephony/SmsMessage;->getMessageClass()Landroid/telephony/SmsMessage$MessageClass;

    move-result-object p4

    sget-object v2, Landroid/telephony/SmsMessage$MessageClass;->CLASS_1:Landroid/telephony/SmsMessage$MessageClass;

    if-eq p4, v2, :cond_29

    .line 756
    const-string p0, "injectSmsPdu: not class 1"

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 757
    invoke-interface {p3, v0}, Lcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;->onSmsInjectedResult(I)V

    return-void

    .line 761
    :cond_29
    new-instance p4, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {p4, p3, p1, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 763
    const-string v2, "3gpp"

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_35} :catch_13

    const/4 v3, 0x7

    const-string v4, ", format="

    const-string v5, "SmsDispatchersController:injectSmsText Sending msg="

    const/4 v6, 0x0

    if-eqz v2, :cond_60

    .line 764
    :try_start_3d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "to mGsmInboundSmsHandler"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    invoke-virtual {p0, v3, p5, p6, p4}, Lcom/android/internal/telephony/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto :goto_ab

    .line 768
    :cond_60
    const-string p6, "3gpp2"

    invoke-virtual {p2, p6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_8b

    .line 769
    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "to mCdmaInboundSmsHandler"

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaInboundSmsHandler:Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    invoke-virtual {p0, v3, p5, v6, p4}, Lcom/android/internal/telephony/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    goto :goto_ab

    .line 775
    :cond_8b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Invalid pdu format: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    invoke-interface {p3, v0}, Lcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;->onSmsInjectedResult(I)V
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_a2} :catch_13

    goto :goto_ab

    .line 779
    :goto_a3
    const-string p1, "injectSmsPdu failed: "

    invoke-static {v1, p1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 780
    invoke-interface {p3, v0}, Lcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;->onSmsInjectedResult(I)V

    :goto_ab
    return-void
.end method

.method public blacklist injectSmsPdu([BLjava/lang/String;ZLcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;)V
    .registers 12
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 724
    invoke-static {p1, p2}, Landroid/telephony/SmsMessage;->createFromPdu([BLjava/lang/String;)Landroid/telephony/SmsMessage;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v3, p4

    move v5, p3

    .line 725
    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/telephony/SmsDispatchersController;->injectSmsPdu(Landroid/telephony/SmsMessage;Ljava/lang/String;Lcom/android/internal/telephony/SmsDispatchersController$SmsInjectionCallback;ZZI)V

    return-void
.end method

.method public blacklist isCdmaFormat(Ljava/lang/String;)Z
    .registers 2

    .line 990
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {p0}, Lcom/android/internal/telephony/SMSDispatcher;->getFormat()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected blacklist isCdmaMo()Z
    .registers 2

    .line 975
    invoke-virtual {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isIms()Z

    move-result v0

    if-nez v0, :cond_13

    .line 977
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result p0

    const/4 v0, 0x2

    if-ne v0, p0, :cond_11

    const/4 p0, 0x1

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return p0

    .line 980
    :cond_13
    invoke-virtual {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->getImsSmsFormat()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaFormat(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist isIms()Z
    .registers 2

    .line 954
    iget-object v0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    goto :goto_c

    :cond_a
    iget-boolean p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mIms:Z

    :goto_c
    return p0
.end method

.method protected blacklist notifySmsReceivedViaImsToEmergencyStateTracker(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1257
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isSmsDomainSelectionEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v0, 0x15

    .line 1259
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_f
    return-void
.end method

.method protected blacklist notifySmsSentFailedToEmergencyStateTracker(Ljava/lang/String;JZ)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1227
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isSmsDomainSelectionEnabled()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1229
    invoke-static {}, Lcom/android/internal/telephony/SomeArgs;->obtain()Lcom/android/internal/telephony/SomeArgs;

    move-result-object v0

    .line 1230
    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    .line 1231
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    .line 1232
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    .line 1233
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg4:Ljava/lang/Object;

    .line 1234
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg5:Ljava/lang/Object;

    const/16 p1, 0x13

    .line 1235
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_29
    return-void
.end method

.method protected blacklist notifySmsSentToEmergencyStateTracker(Ljava/lang/String;JZZ)V
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1210
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isSmsDomainSelectionEnabled()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1212
    invoke-static {}, Lcom/android/internal/telephony/SomeArgs;->obtain()Lcom/android/internal/telephony/SomeArgs;

    move-result-object v0

    .line 1213
    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    .line 1214
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    .line 1215
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    .line 1216
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg4:Ljava/lang/Object;

    .line 1217
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/android/internal/telephony/SomeArgs;->arg5:Ljava/lang/Object;

    const/16 p1, 0x13

    .line 1218
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_2b
    return-void
.end method

.method public blacklist putDeliveryPendingTracker(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V
    .registers 3

    .line 363
    iget-object v0, p1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mFormat:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaFormat(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 364
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP2:Ljava/util/HashMap;

    iget v0, p1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageRef:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f

    .line 366
    :cond_14
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDeliveryPendingMapFor3GPP:Ljava/util/HashMap;

    iget v0, p1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageRef:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1f
    return-void
.end method

.method public blacklist reportSmsMemoryStatus(Landroid/os/Message;)V
    .registers 5

    .line 935
    const-string v0, "reportSmsMemoryStatus: "

    const-string v1, "SmsDispatchersController"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 937
    :try_start_8
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {p0}, Lcom/android/internal/telephony/ImsSmsDispatcher;->onMemoryAvailable()V

    .line 938
    invoke-static {p1, v0, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 939
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_13} :catch_14

    goto :goto_20

    :catch_14
    move-exception p0

    .line 941
    const-string v2, "reportSmsMemoryStatus Failed "

    invoke-static {v1, v2, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 942
    invoke-static {p1, v0, p0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 943
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :goto_20
    return-void
.end method

.method protected blacklist sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 32

    move-object/from16 v0, p0

    .line 1576
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1577
    invoke-virtual/range {p0 .. p1}, Lcom/android/internal/telephony/SmsDispatchersController;->getSmscAddressFromUSIMWithPhoneIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_f

    :cond_d
    move-object/from16 v1, p3

    .line 1580
    :goto_f
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isSmsDomainSelectionEnabled()Z

    move-result v2

    if-eqz v2, :cond_4d

    const/4 v2, 0x0

    .line 1581
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->getDomainSelectionConnectionHolder(Z)Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    move-result-object v12

    new-instance v11, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    move-object v2, v11

    .line 1583
    invoke-static/range {p6 .. p6}, Lcom/android/internal/telephony/SmsDispatchersController;->asArrayList(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v8

    .line 1584
    invoke-static/range {p7 .. p7}, Lcom/android/internal/telephony/SmsDispatchersController;->asArrayList(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v9

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object v7, v1

    move/from16 v10, p8

    move-object v1, v11

    move-object/from16 v11, p5

    move-object/from16 v22, v12

    move/from16 v12, p4

    invoke-direct/range {v2 .. v21}, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;-><init>(ILcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Z[BILjava/util/ArrayList;Landroid/net/Uri;ZIZIJZ)V

    const-string v2, "sendData"

    move-object/from16 v3, v22

    .line 1581
    invoke-direct {v0, v3, v1, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->sendSmsUsingDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V

    return-void

    .line 1590
    :cond_4d
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v2}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 1591
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v5, v1

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/android/internal/telephony/SMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    goto :goto_99

    .line 1593
    :cond_6a
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaMo()Z

    move-result v2

    if-eqz v2, :cond_85

    .line 1594
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v5, v1

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/android/internal/telephony/SMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    goto :goto_99

    .line 1597
    :cond_85
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v5, v1

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/android/internal/telephony/SMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    :goto_99
    return-void
.end method

.method protected blacklist sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V
    .registers 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "ZIZIJ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1952
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    move-object/from16 v1, p7

    .line 1953
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->getSmscAddressFromUSIMWithPhoneIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v7, v2

    goto :goto_14

    :cond_10
    move-object/from16 v1, p7

    move-object/from16 v7, p2

    .line 1956
    :goto_14
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isSmsDomainSelectionEnabled()Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 1957
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    move-object/from16 v6, p1

    .line 1958
    invoke-virtual {v2, v6}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v2

    .line 1959
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->getDomainSelectionConnectionHolder(Z)Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    move-result-object v15

    new-instance v14, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    move-object v2, v14

    const/4 v12, 0x0

    const/16 v21, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v5, p7

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v13, p3

    move-object v1, v14

    move-object/from16 v14, p6

    move-object/from16 v22, v15

    move/from16 v15, p8

    move/from16 v16, p9

    move/from16 v17, p10

    move/from16 v18, p11

    move-wide/from16 v19, p12

    invoke-direct/range {v2 .. v21}, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;-><init>(ILcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Z[BILjava/util/ArrayList;Landroid/net/Uri;ZIZIJZ)V

    const-string v2, "sendMultipartText"

    move-object/from16 v3, v22

    invoke-direct {v0, v3, v1, v2}, Lcom/android/internal/telephony/SmsDispatchersController;->sendSmsUsingDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V

    return-void

    :cond_5a
    move-object/from16 v6, p1

    .line 1968
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v2}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_80

    .line 1969
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    const/4 v12, 0x0

    move-object/from16 v3, p1

    move-object v4, v7

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v13, p11

    move-wide/from16 v14, p12

    invoke-virtual/range {v2 .. v15}, Lcom/android/internal/telephony/SMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    goto :goto_bf

    .line 1973
    :cond_80
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaMo()Z

    move-result v2

    if-eqz v2, :cond_a3

    .line 1974
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object/from16 v3, p1

    move-object v4, v7

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move-wide/from16 v14, p12

    invoke-virtual/range {v2 .. v15}, Lcom/android/internal/telephony/SMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    goto :goto_bf

    .line 1978
    :cond_a3
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object/from16 v3, p1

    move-object v4, v7

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    move-wide/from16 v14, p12

    invoke-virtual/range {v2 .. v15}, Lcom/android/internal/telephony/SMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    :goto_bf
    return-void
.end method

.method public blacklist sendRetrySms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    .line 805
    iget-boolean v1, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mUsesImsServiceForIms:Z

    if-nez v1, :cond_69

    .line 806
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isSmsDomainSelectionEnabled()Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 807
    iget-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 808
    iget-object v2, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v1

    .line 811
    invoke-static {}, Lcom/android/internal/telephony/SomeArgs;->obtain()Lcom/android/internal/telephony/SomeArgs;

    move-result-object v15

    .line 812
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->getDomainSelectionConnectionHolder(Z)Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    move-result-object v1

    iput-object v1, v15, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    .line 813
    new-instance v14, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    move-object v1, v14

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/4 v2, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v21, v14

    move/from16 v14, v16

    move-object/from16 v22, v15

    move/from16 v15, v16

    const/16 v17, 0x0

    move-object/from16 v3, p1

    invoke-direct/range {v1 .. v20}, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;-><init>(ILcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Z[BILjava/util/ArrayList;Landroid/net/Uri;ZIZIJZ)V

    move-object/from16 v2, v21

    move-object/from16 v1, v22

    iput-object v2, v1, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    .line 816
    const-string v2, "sendRetrySms"

    iput-object v2, v1, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    const/16 v2, 0x16

    .line 817
    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    .line 821
    :cond_5f
    iget-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v1}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_69

    const/4 v1, 0x1

    goto :goto_6a

    :cond_69
    const/4 v1, 0x0

    .line 828
    :goto_6a
    invoke-virtual {v0, v3, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->sendRetrySms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Z)V

    return-void
.end method

.method public blacklist sendRetrySms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Z)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 838
    iget-object v2, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mFormat:Ljava/lang/String;

    if-eqz p2, :cond_f

    .line 843
    iget-object v3, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v3}, Lcom/android/internal/telephony/ImsSmsDispatcher;->getFormat()Ljava/lang/String;

    move-result-object v3

    goto :goto_25

    .line 844
    :cond_f
    iget-object v3, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v4, v3, :cond_1f

    .line 845
    iget-object v3, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {v3}, Lcom/android/internal/telephony/SMSDispatcher;->getFormat()Ljava/lang/String;

    move-result-object v3

    goto :goto_25

    .line 846
    :cond_1f
    iget-object v3, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    invoke-virtual {v3}, Lcom/android/internal/telephony/SMSDispatcher;->getFormat()Ljava/lang/String;

    move-result-object v3

    .line 848
    :goto_25
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "old format("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") ==> new format ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SmsDispatchersController"

    invoke-static {v5, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 849
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a8

    .line 851
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->getData()Ljava/util/HashMap;

    move-result-object v2

    .line 855
    const-string v4, "scAddr"

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, -0x1

    const/16 v8, 0x1e

    const/4 v9, 0x1

    if-eqz v6, :cond_194

    const-string v6, "destAddr"

    invoke-virtual {v2, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_194

    .line 856
    const-string v10, "text"

    invoke-virtual {v2, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "destPort"

    const-string v13, "data"

    if-nez v11, :cond_80

    .line 857
    invoke-virtual {v2, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_194

    invoke-virtual {v2, v12}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_80

    goto/16 :goto_194

    .line 865
    :cond_80
    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 866
    invoke-virtual {v2, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v15, v6

    check-cast v15, Ljava/lang/String;

    if-nez v15, :cond_a3

    .line 868
    const-string v2, "sendRetrySms failed due to null destAddr"

    invoke-static {v5, v2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v8, v7}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->onFailed(Landroid/content/Context;II)V

    .line 870
    iget-object v2, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    iget-wide v3, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageId:J

    xor-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->notifySmsSentFailedToEmergencyStateTracker(Ljava/lang/String;JZ)V

    return-void

    .line 877
    :cond_a3
    invoke-virtual {v2, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const/4 v14, 0x0

    if-eqz v6, :cond_103

    .line 878
    invoke-virtual {v2, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 879
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "sms failed was text with length: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v6, :cond_be

    move-object v13, v14

    goto :goto_c6

    .line 880
    :cond_be
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    :goto_c6
    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 879
    invoke-static {v5, v10}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 882
    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaFormat(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_e4

    .line 883
    iget-object v10, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDeliveryIntent:Landroid/app/PendingIntent;

    if-eqz v10, :cond_dc

    move v11, v9

    goto :goto_dd

    :cond_dc
    const/4 v11, 0x0

    :goto_dd
    invoke-static {v4, v15, v6, v11, v14}, Lcom/android/internal/telephony/cdma/SmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/android/internal/telephony/SmsHeader;)Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;

    move-result-object v6

    :goto_e1
    move-object v14, v6

    goto/16 :goto_161

    .line 886
    :cond_e4
    iget-object v10, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDeliveryIntent:Landroid/app/PendingIntent;

    if-eqz v10, :cond_eb

    move/from16 v17, v9

    goto :goto_ed

    :cond_eb
    const/16 v17, 0x0

    :goto_ed
    const/16 v22, -0x1

    iget v10, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageRef:I

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object v14, v4

    move-object/from16 v16, v6

    move/from16 v23, v10

    invoke-static/range {v14 .. v23}, Lcom/android/internal/telephony/gsm/SmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v6

    goto :goto_e1

    .line 890
    :cond_103
    invoke-virtual {v2, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_161

    .line 891
    invoke-virtual {v2, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 892
    invoke-virtual {v2, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    .line 893
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "sms failed was data with length: "

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v6, :cond_122

    goto :goto_127

    .line 894
    :cond_122
    array-length v11, v6

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    :goto_127
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 893
    invoke-static {v5, v11}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaFormat(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_147

    .line 898
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v11, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDeliveryIntent:Landroid/app/PendingIntent;

    if-eqz v11, :cond_141

    move v11, v9

    goto :goto_142

    :cond_141
    const/4 v11, 0x0

    .line 897
    :goto_142
    invoke-static {v4, v15, v10, v6, v11}, Lcom/android/internal/telephony/cdma/SmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;I[BZ)Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;

    move-result-object v14

    goto :goto_161

    .line 902
    :cond_147
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v11, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDeliveryIntent:Landroid/app/PendingIntent;

    if-eqz v11, :cond_152

    move/from16 v18, v9

    goto :goto_154

    :cond_152
    const/16 v18, 0x0

    :goto_154
    iget v11, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageRef:I

    move-object v14, v4

    move/from16 v16, v10

    move-object/from16 v17, v6

    move/from16 v19, v11

    .line 901
    invoke-static/range {v14 .. v19}, Lcom/android/internal/telephony/gsm/SmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;I[BZI)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v14

    :cond_161
    :goto_161
    if-nez v14, :cond_183

    .line 910
    invoke-virtual {v2, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v4, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 908
    const-string v3, "sendRetrySms failed to encode message.scAddr: %s, destPort: %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v8, v7}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->onFailed(Landroid/content/Context;II)V

    .line 912
    iget-object v2, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    iget-wide v3, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageId:J

    xor-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->notifySmsSentFailedToEmergencyStateTracker(Ljava/lang/String;JZ)V

    return-void

    .line 917
    :cond_183
    const-string v4, "smsc"

    iget-object v5, v14, Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;->encodedScAddress:[B

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 918
    const-string v4, "pdu"

    iget-object v5, v14, Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;->encodedMessage:[B

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 919
    iput-object v3, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mFormat:Ljava/lang/String;

    goto :goto_1a8

    .line 859
    :cond_194
    :goto_194
    const-string v2, "sendRetrySms failed to re-encode per missing fields!"

    invoke-static {v5, v2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 860
    iget-object v2, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v8, v7}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->onFailed(Landroid/content/Context;II)V

    .line 861
    iget-object v2, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    iget-wide v3, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageId:J

    xor-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->notifySmsSentFailedToEmergencyStateTracker(Ljava/lang/String;JZ)V

    return-void

    :cond_1a8
    :goto_1a8
    if-eqz p2, :cond_1ad

    .line 924
    iget-object v0, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    goto :goto_1b8

    .line 925
    :cond_1ad
    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaFormat(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b6

    iget-object v0, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    goto :goto_1b8

    :cond_1b6
    iget-object v0, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    .line 927
    :goto_1b8
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/SMSDispatcher;->sendSms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    return-void
.end method

.method public blacklist sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJ)V
    .registers 31

    const/4 v15, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move-wide/from16 v13, p13

    .line 1703
    invoke-virtual/range {v0 .. v15}, Lcom/android/internal/telephony/SmsDispatchersController;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V

    return-void
.end method

.method public blacklist sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V
    .registers 39

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    .line 1809
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    move-object/from16 v9, p7

    if-eqz v1, :cond_12

    .line 1810
    invoke-virtual {v0, v9}, Lcom/android/internal/telephony/SmsDispatchersController;->getSmscAddressFromUSIMWithPhoneIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    goto :goto_14

    :cond_12
    move-object/from16 v6, p2

    .line 1813
    :goto_14
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isSmsDomainSelectionEnabled()Z

    move-result v1

    if-eqz v1, :cond_64

    .line 1814
    iget-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mContext:Landroid/content/Context;

    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 1815
    invoke-virtual {v1, v5}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v1

    .line 1816
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->getDomainSelectionConnectionHolder(Z)Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;

    move-result-object v15

    new-instance v14, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;

    move-object v1, v14

    .line 1818
    invoke-static/range {p4 .. p4}, Lcom/android/internal/telephony/SmsDispatchersController;->asArrayList(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v7

    .line 1819
    invoke-static/range {p5 .. p5}, Lcom/android/internal/telephony/SmsDispatchersController;->asArrayList(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v8

    const/4 v11, 0x0

    invoke-static/range {p3 .. p3}, Lcom/android/internal/telephony/SmsDispatchersController;->asArrayList(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v12

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v10, 0x0

    move-object/from16 v4, p7

    move-object/from16 v5, p1

    move/from16 v9, p12

    move-object/from16 v13, p6

    move-object/from16 v21, v14

    move/from16 v14, p8

    move-object/from16 v22, v15

    move/from16 v15, p9

    move/from16 v16, p10

    move/from16 v17, p11

    move-wide/from16 v18, p13

    move/from16 v20, p15

    invoke-direct/range {v1 .. v20}, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;-><init>(ILcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Z[BILjava/util/ArrayList;Landroid/net/Uri;ZIZIJZ)V

    const-string v1, "sendText"

    move-object/from16 v3, v21

    move-object/from16 v2, v22

    .line 1816
    invoke-direct {v0, v2, v3, v1}, Lcom/android/internal/telephony/SmsDispatchersController;->sendSmsUsingDomainSelection(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionConnectionHolder;Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;Ljava/lang/String;)V

    return-void

    .line 1826
    :cond_64
    iget-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v1}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_bd

    iget-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    invoke-virtual {v1, v5}, Lcom/android/internal/telephony/ImsSmsDispatcher;->isEmergencySmsSupport(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_75

    goto :goto_bd

    .line 1831
    :cond_75
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/SmsDispatchersController;->isCdmaMo()Z

    move-result v1

    if-eqz v1, :cond_9c

    .line 1832
    iget-object v0, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mCdmaDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object/from16 v1, p1

    move-object v2, v6

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move-wide/from16 v13, p13

    move/from16 v15, p15

    invoke-virtual/range {v0 .. v15}, Lcom/android/internal/telephony/SMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V

    goto :goto_dc

    .line 1836
    :cond_9c
    iget-object v0, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmDispatcher:Lcom/android/internal/telephony/SMSDispatcher;

    move-object/from16 v1, p1

    move-object v2, v6

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move-wide/from16 v13, p13

    move/from16 v15, p15

    invoke-virtual/range {v0 .. v15}, Lcom/android/internal/telephony/SMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V

    goto :goto_dc

    .line 1827
    :cond_bd
    :goto_bd
    iget-object v0, v0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move-object v2, v6

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v11, p11

    move/from16 v12, p12

    move-wide/from16 v13, p13

    move/from16 v15, p15

    invoke-virtual/range {v0 .. v15}, Lcom/android/internal/telephony/SMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJZ)V

    :goto_dc
    return-void
.end method

.method public blacklist setDomainSelectionResolverProxy(Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 996
    iput-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mDomainSelectionResolverProxy:Lcom/android/internal/telephony/SmsDispatchersController$DomainSelectionResolverProxy;

    return-void
.end method

.method public blacklist setImsManager(Lcom/android/ims/ImsManager;)Z
    .registers 2

    .line 790
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    if-eqz p0, :cond_9

    .line 791
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->setImsManager(Lcom/android/ims/ImsManager;)Z

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist setImsSmsDispatcher(Lcom/android/internal/telephony/ImsSmsDispatcher;)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 730
    iput-object p1, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mImsSmsDispatcher:Lcom/android/internal/telephony/ImsSmsDispatcher;

    return-void
.end method

.method public blacklist setPremiumSmsPermission(Ljava/lang/String;I)V
    .registers 3

    .line 2008
    iget-object p0, p0, Lcom/android/internal/telephony/SmsDispatchersController;->mUsageMonitor:Lcom/android/internal/telephony/SmsUsageMonitor;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/SmsUsageMonitor;->setPremiumSmsPermission(Ljava/lang/String;I)V

    return-void
.end method
