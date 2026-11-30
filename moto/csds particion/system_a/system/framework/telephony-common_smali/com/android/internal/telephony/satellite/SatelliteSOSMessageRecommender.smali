.class public Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;
.super Landroid/os/Handler;
.source "SatelliteSOSMessageRecommender.java"


# static fields
.field protected static final blacklist EVENT_SERVICE_STATE_CHANGED:I = 0x2

.field protected static final blacklist EVENT_TIME_OUT:I = 0x3


# instance fields
.field private blacklist mCheckingAccessRestrictionInProgress:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mCountOfTimerStarted:I

.field private blacklist mEmergencyConnection:Landroid/telecom/Connection;

.field private final blacklist mISatelliteProvisionStateCallback:Landroid/telephony/satellite/ISatelliteProvisionStateCallback;

.field private blacklist mImsManager:Lcom/android/ims/ImsManager;

.field private blacklist mImsRegistrationCallbacks:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/telephony/ims/RegistrationManager$RegistrationCallback;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsSatelliteAllowedForCurrentLocation:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final blacklist mIsSatelliteConnectedViaCarrierWithinHysteresisTime:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private blacklist mIsTimerTimedOut:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mOemEnabledTimeoutMillis:J

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mTimeoutMillis:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 130
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/satellite/SatelliteController;Lcom/android/ims/ImsManager;)V

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/satellite/SatelliteController;Lcom/android/ims/ImsManager;)V
    .registers 8
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/satellite/SatelliteController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 147
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p2, 0x0

    .line 102
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    .line 105
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mImsRegistrationCallbacks:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 107
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteAllowedForCurrentLocation:Z

    .line 109
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    const-wide/16 v1, 0x0

    .line 111
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mTimeoutMillis:J

    .line 113
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteConnectedViaCarrierWithinHysteresisTime:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 115
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsTimerTimedOut:Z

    .line 117
    iput v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCountOfTimerStarted:I

    .line 118
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    .line 120
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 148
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_3b

    .line 149
    new-instance p2, Landroid/telephony/PersistentLogger;

    .line 150
    invoke-static {p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 152
    :cond_3b
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mContext:Landroid/content/Context;

    .line 153
    iput-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 154
    iput-object p4, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mImsManager:Lcom/android/ims/ImsManager;

    .line 156
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->getOemEnabledEmergencyCallWaitForConnectionTimeoutMillis(Landroid/content/Context;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mOemEnabledTimeoutMillis:J

    .line 157
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender$1;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender$1;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;)V

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mISatelliteProvisionStateCallback:Landroid/telephony/satellite/ISatelliteProvisionStateCallback;

    return-void
.end method

.method private blacklist cleanUpResources()V
    .registers 3

    .line 400
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 401
    :try_start_3
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->stopTimer()V

    .line 402
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    if-eqz v1, :cond_10

    .line 403
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->unregisterForInterestedStateChangedEvents()V

    goto :goto_10

    :catchall_e
    move-exception p0

    goto :goto_1e

    :cond_10
    :goto_10
    const/4 v1, 0x0

    .line 405
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    const/4 v1, 0x0

    .line 406
    iput v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCountOfTimerStarted:I

    .line 407
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsTimerTimedOut:Z

    .line 408
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    .line 409
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteAllowedForCurrentLocation:Z

    .line 410
    monitor-exit v0

    return-void

    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_e

    throw p0
.end method

.method private blacklist createExtraBundleForEventDisplayEmergencyMessage()Landroid/os/Bundle;
    .registers 7
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 665
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mContext:Landroid/content/Context;

    .line 666
    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->getOemEnabledSatelliteHandoverAppFromOverlayConfig(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v0

    .line 667
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 668
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 669
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->getSatelliteEmergencyHandoverIntentActionFromOverlayConfig(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 671
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteViaCarrierAvailable()Z

    move-result v3

    if-nez v3, :cond_23

    .line 672
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isEmergencyCallToSatelliteHandoverTypeT911Enforced()Z

    move-result v3

    if-eqz v3, :cond_21

    goto :goto_23

    :cond_21
    const/4 v3, 0x1

    goto :goto_30

    .line 673
    :cond_23
    :goto_23
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->getDefaultSmsApp()Landroid/content/ComponentName;

    move-result-object v0

    .line 675
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 676
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    .line 678
    :goto_30
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_DISPLAY_EMERGENCY_MESSAGE: handoverType="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", packageName="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", className="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", action="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 681
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 682
    const-string v5, "android.telephony.extra.EMERGENCY_CALL_TO_SATELLITE_HANDOVER_TYPE"

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 683
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7b

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7b

    .line 684
    const-string v5, "android.telephony.extra.EMERGENCY_CALL_TO_SATELLITE_LAUNCH_INTENT"

    .line 685
    invoke-direct {p0, v3, v1, v0, v2}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->createHandoverAppLaunchPendingIntent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    .line 684
    invoke-virtual {v4, v5, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_7b
    return-object v4
.end method

.method private blacklist createHandoverAppLaunchPendingIntent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 6
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    const/4 v0, 0x2

    if-ne p1, v0, :cond_43

    .line 696
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    if-eqz p1, :cond_10

    .line 697
    invoke-virtual {p1}, Landroid/telecom/Connection;->getAddress()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    goto :goto_12

    .line 696
    :cond_10
    const-string p1, "911"

    .line 699
    :goto_12
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "emergencyNumber="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 701
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "smsto:"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 702
    new-instance p4, Landroid/content/Intent;

    const-string v0, "android.intent.action.SENDTO"

    invoke-direct {p4, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_4e

    .line 704
    :cond_43
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 p4, 0x4000000

    .line 705
    invoke-virtual {p1, p4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-object p4, p1

    .line 707
    :goto_4e
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p1

    const/4 v0, 0x1

    .line 708
    invoke-virtual {p1, v0}, Landroid/app/ActivityOptions;->setPendingIntentCreatorBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    move-result-object p1

    .line 710
    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 711
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p2, p3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p4, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 712
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mContext:Landroid/content/Context;

    const/4 p2, 0x0

    const/high16 p3, 0x44000000    # 512.0f

    invoke-static {p0, p2, p4, p3, p1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;ILandroid/os/Bundle;)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private blacklist evaluateSendingConnectionEventDisplayEmergencyMessage()V
    .registers 5

    .line 281
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 282
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    if-nez v1, :cond_11

    .line 283
    const-string v1, "No emergency call is ongoing..."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->ploge(Ljava/lang/String;)V

    .line 284
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto/16 :goto_c1

    .line 287
    :cond_11
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsTimerTimedOut:Z

    if-eqz v1, :cond_9f

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    if-eqz v1, :cond_1b

    goto/16 :goto_9f

    .line 299
    :cond_1b
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->updateSatelliteViaCarrierAvailability()V

    .line 302
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isCellularAvailable()Z

    move-result v1

    if-nez v1, :cond_54

    .line 303
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteAllowed()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 304
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteViaOemAvailable()Z

    move-result v1

    if-nez v1, :cond_36

    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteViaCarrierAvailable()Z

    move-result v1

    if-eqz v1, :cond_54

    :cond_36
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    .line 305
    invoke-virtual {v1}, Landroid/telecom/Connection;->getState()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->shouldTrackCall(I)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 306
    const-string v1, "handleTimeoutEvent: Sent EVENT_DISPLAY_EMERGENCY_MESSAGE to Dialer"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 307
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->createExtraBundleForEventDisplayEmergencyMessage()Landroid/os/Bundle;

    move-result-object v1

    .line 308
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    const-string v3, "android.telephony.event.DISPLAY_EMERGENCY_MESSAGE"

    invoke-virtual {v2, v3, v1}, Landroid/telecom/Connection;->sendConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v1, 0x1

    goto :goto_55

    :cond_54
    const/4 v1, 0x0

    .line 313
    :goto_55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleTimeoutEvent: isImsRegistered="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isImsRegistered()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", isCellularAvailable="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isCellularAvailable()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", isSatelliteAllowed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteAllowed()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", shouldTrackCall="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    .line 316
    invoke-virtual {v3}, Landroid/telecom/Connection;->getState()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->shouldTrackCall(I)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 313
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 317
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->reportEsosRecommenderDecision(Z)V

    .line 318
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->cleanUpResources()V

    .line 319
    monitor-exit v0

    return-void

    .line 288
    :cond_9f
    :goto_9f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mIsTimerTimedOut="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsTimerTimedOut:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mCheckingAccessRestrictionInProgress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 291
    monitor-exit v0

    return-void

    .line 319
    :goto_c1
    monitor-exit v0
    :try_end_c2
    .catchall {:try_start_3 .. :try_end_c2} :catchall_e

    throw p0
.end method

.method private blacklist getBestCellularServiceState()I
    .registers 9

    .line 505
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v4, v1

    move v3, v2

    :goto_9
    const/4 v5, 0x2

    if-ge v3, v0, :cond_27

    aget-object v6, p0, v3

    .line 506
    invoke-interface {v6}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v6

    if-eqz v6, :cond_24

    .line 508
    invoke-virtual {v6}, Landroid/telephony/ServiceState;->getState()I

    move-result v7

    .line 509
    invoke-virtual {v6}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v6

    if-nez v6, :cond_24

    if-nez v7, :cond_21

    return v2

    :cond_21
    if-ne v7, v5, :cond_24

    move v4, v2

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_27
    if-eqz v4, :cond_2a

    goto :goto_2b

    :cond_2a
    move v1, v5

    :goto_2b
    return v1
.end method

.method private blacklist getEmergencyCallToSatelliteHandoverType()I
    .registers 1

    .line 753
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteViaCarrierAvailable()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x2

    return p0

    :cond_8
    const/4 p0, 0x1

    return p0
.end method

.method private static blacklist getOemEnabledEmergencyCallWaitForConnectionTimeoutMillis(Landroid/content/Context;)J
    .registers 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 575
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e008d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private static blacklist getOemEnabledSatelliteHandoverAppFromOverlayConfig(Landroid/content/Context;)Landroid/util/Pair;
    .registers 5
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 587
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x104028e

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_b
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_b} :catch_c

    goto :goto_22

    :catch_c
    move-exception p0

    .line 590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getOemEnabledSatelliteHandoverAppFromOverlayConfig: ex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->loge(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 592
    :goto_22
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_3d

    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isMockModemAllowed()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 593
    const-string p0, "getOemEnabledSatelliteHandoverAppFromOverlayConfig: Read config_oem_enabled_satellite_sos_handover_app from device config"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logd(Ljava/lang/String;)V

    .line 595
    const-string p0, "telephony"

    const-string v0, "config_oem_enabled_satellite_sos_handover_app"

    invoke-static {p0, v0, v1}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 598
    :cond_3d
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_49

    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 600
    :cond_49
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 601
    array-length v2, v0

    const/4 v3, 0x2

    if-ne v2, v3, :cond_5f

    .line 602
    new-instance p0, Landroid/util/Pair;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-direct {p0, v1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 604
    :cond_5f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getOemEnabledSatelliteHandoverAppFromOverlayConfig: invalid configured app="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->loge(Ljava/lang/String;)V

    .line 607
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private static blacklist getSatelliteEmergencyHandoverIntentActionFromOverlayConfig(Landroid/content/Context;)Ljava/lang/String;
    .registers 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 616
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x10402a9

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_c} :catch_d

    goto :goto_23

    :catch_d
    move-exception p0

    .line 619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSatelliteEmergencyHandoverIntentFilterActionFromOverlayConfig: ex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->loge(Ljava/lang/String;)V

    move-object p0, v0

    .line 622
    :goto_23
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isMockModemAllowed()Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 623
    const-string p0, "getSatelliteEmergencyHandoverIntentActionFromOverlayConfig: Read config_satellite_emergency_handover_intent_action from device config"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logd(Ljava/lang/String;)V

    .line 625
    const-string p0, "telephony"

    const-string v1, "config_satellite_emergency_handover_intent_action"

    invoke-static {p0, v1, v0}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_3c
    return-object p0
.end method

.method private blacklist handleCmdSendEventDisplayEmergencyMessageForcefully(Landroid/telecom/Connection;)V
    .registers 4
    .param p1    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 736
    const-string v0, "Sent EVENT_DISPLAY_EMERGENCY_MESSAGE to Dialer forcefully."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 737
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    .line 738
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->createExtraBundleForEventDisplayEmergencyMessage()Landroid/os/Bundle;

    move-result-object v0

    .line 739
    const-string v1, "android.telephony.event.DISPLAY_EMERGENCY_MESSAGE"

    invoke-virtual {p1, v1, v0}, Landroid/telecom/Connection;->sendConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 740
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    return-void
.end method

.method private blacklist handleEmergencyCallConnectionStateChangedEvent(Landroid/util/Pair;)V
    .registers 5
    .param p1    # Landroid/util/Pair;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 352
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->setLastEmergencyCallTime()V

    .line 353
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    if-nez v0, :cond_a

    return-void

    .line 358
    :cond_a
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 359
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 360
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    invoke-virtual {v1}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4c

    .line 361
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleEmergencyCallConnectionStateChangedEvent: unexpected state changed event , mEmergencyConnection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", callId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", state="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->ploge(Ljava/lang/String;)V

    .line 369
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->cleanUpResources()V

    return-void

    .line 373
    :cond_4c
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->shouldTrackCall(I)Z

    move-result v0

    if-nez v0, :cond_5a

    const/4 p1, 0x0

    .line 374
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->reportEsosRecommenderDecision(Z)V

    .line 375
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->cleanUpResources()V

    goto :goto_68

    :cond_5a
    const/4 v0, 0x3

    if-ne p1, v0, :cond_68

    .line 379
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 380
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaOem()Z

    move-result p1

    if-eqz p1, :cond_68

    .line 381
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->requestIsSatelliteAllowedForCurrentLocation()V

    :cond_68
    :goto_68
    return-void
.end method

.method private blacklist handleEmergencyCallStartedEvent(Landroid/telecom/Connection;)V
    .registers 3
    .param p1    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 248
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->setLastEmergencyCallTime()V

    .line 250
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->sendEventDisplayEmergencyMessageForcefully(Landroid/telecom/Connection;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    .line 254
    :cond_c
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->selectEmergencyCallWaitForConnectionTimeoutDuration()V

    .line 255
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    if-nez v0, :cond_16

    .line 256
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->registerForInterestedStateChangedEvents()V

    .line 258
    :cond_16
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    .line 259
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleStateChangedEventForHysteresisTimer()V

    .line 261
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter p1

    const/4 v0, 0x0

    .line 262
    :try_start_1f
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    .line 263
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteAllowedForCurrentLocation:Z

    .line 264
    monitor-exit p1

    return-void

    :catchall_25
    move-exception p0

    monitor-exit p1
    :try_end_27
    .catchall {:try_start_1f .. :try_end_27} :catchall_25

    throw p0
.end method

.method private blacklist handleSatelliteAccessRestrictionCheckingResult(Z)V
    .registers 3

    .line 556
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 557
    :try_start_3
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteAllowedForCurrentLocation:Z

    const/4 p1, 0x0

    .line 558
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    .line 559
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->evaluateSendingConnectionEventDisplayEmergencyMessage()V

    .line 560
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private blacklist handleSatelliteProvisionStateChangedEvent(Z)V
    .registers 2

    if-nez p1, :cond_5

    .line 269
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->cleanUpResources()V

    :cond_5
    return-void
.end method

.method private declared-synchronized blacklist handleStateChangedEventForHysteresisTimer()V
    .registers 2

    monitor-enter p0

    .line 529
    :try_start_1
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isCellularAvailable()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mEmergencyConnection:Landroid/telecom/Connection;

    if-eqz v0, :cond_11

    .line 530
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->startTimer()V

    goto :goto_19

    :catchall_f
    move-exception v0

    goto :goto_1b

    .line 532
    :cond_11
    const-string v0, "handleStateChangedEventForHysteresisTimer stopTimer"

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logv(Ljava/lang/String;)V

    .line 533
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->stopTimer()V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_f

    .line 535
    :goto_19
    monitor-exit p0

    return-void

    :goto_1b
    monitor-exit p0

    throw v0
.end method

.method private blacklist handleTimeoutEvent()V
    .registers 3

    .line 274
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 275
    :try_start_4
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsTimerTimedOut:Z

    .line 276
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->evaluateSendingConnectionEventDisplayEmergencyMessage()V

    .line 277
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private blacklist isCellularAvailable()Z
    .registers 9

    .line 454
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_34

    aget-object v4, v0, v3

    .line 455
    invoke-interface {v4}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v5

    if-eqz v5, :cond_31

    .line 457
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getState()I

    move-result v6

    if-eqz v6, :cond_20

    const/4 v7, 0x2

    if-eq v6, v7, :cond_20

    .line 459
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->isEmergencyOnly()Z

    move-result v6

    if-eqz v6, :cond_31

    .line 460
    :cond_20
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v4

    invoke-direct {p0, v4, v5}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatellitePlmn(ILandroid/telephony/ServiceState;)Z

    move-result v4

    if-nez v4, :cond_31

    .line 461
    const-string p0, "isCellularAvailable true"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logv(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 466
    :cond_34
    const-string p0, "isCellularAvailable false"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logv(Ljava/lang/String;)V

    return v2
.end method

.method private blacklist isEmergencyCallToSatelliteHandoverTypeT911Enforced()Z
    .registers 2

    .line 717
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getEnforcedEmergencyCallToSatelliteHandoverType()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private blacklist isImsRegistered()Z
    .registers 5

    .line 522
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-ge v2, v0, :cond_16

    aget-object v3, p0, v2

    .line 523
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->isImsRegistered()Z

    move-result v3

    if-eqz v3, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_16
    return v1
.end method

.method private static blacklist isMockModemAllowed()Z
    .registers 2

    .line 797
    const-string v0, "persist.radio.allow_mock_modem"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "ro.boot.radio.allow_mock_modem"

    .line 798
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_11
    const/4 v1, 0x1

    :cond_12
    return v1
.end method

.method private blacklist isMultiSim()Z
    .registers 3

    .line 744
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_13

    .line 746
    const-string v0, "isMultiSim: telephonyManager is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 749
    :cond_13
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->isMultiSimEnabled()Z

    move-result p0

    return p0
.end method

.method private blacklist isSatelliteAllowed()Z
    .registers 3

    .line 323
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 324
    :try_start_3
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteViaCarrierAvailable()Z

    move-result v1

    if-eqz v1, :cond_e

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_c
    move-exception p0

    goto :goto_12

    .line 325
    :cond_e
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteAllowedForCurrentLocation:Z

    monitor-exit v0

    return p0

    .line 326
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_c

    throw p0
.end method

.method private blacklist isSatellitePersistentLoggingEnabled(Landroid/content/Context;)Z
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 828
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 832
    :cond_8
    :try_start_8
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x1110159

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_13} :catch_14

    return p0

    :catch_14
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist isSatellitePlmn(ILandroid/telephony/ServiceState;)Z
    .registers 9
    .param p2    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 471
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 472
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatellitePlmnsForCarrier(I)Ljava/util/List;

    move-result-object p0

    .line 473
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_13

    .line 474
    const-string p0, "isSatellitePlmn: satellitePlmnList is empty"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logv(Ljava/lang/String;)V

    return v0

    :cond_13
    const/4 p1, 0x1

    .line 479
    invoke-virtual {p2, p1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfoListForTransportType(I)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/NetworkRegistrationInfo;

    .line 481
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getRegisteredPlmn()Ljava/lang/String;

    move-result-object v2

    .line 482
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/CellIdentity;->getMccString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellIdentity;->getMncString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 484
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 485
    invoke-static {v4, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_67

    .line 486
    invoke-static {v4, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4f

    .line 487
    :cond_67
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "isSatellitePlmn: return true, satellitePlmn:"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " registeredPlmn:"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " mccmnc:"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logv(Ljava/lang/String;)V

    return p1

    .line 494
    :cond_8c
    const-string p0, "isSatellitePlmn: return false"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logv(Ljava/lang/String;)V

    return v0
.end method

.method private blacklist isSatelliteSupported()Z
    .registers 3

    .line 802
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEmergencyMessagingSupportedViaCarrier()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 803
    :cond_a
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaOem()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteViaOemProvisioned()Z

    move-result p0

    if-eqz p0, :cond_19

    return v1

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist isSatelliteViaCarrierAvailable()Z
    .registers 1

    .line 347
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteConnectedViaCarrierWithinHysteresisTime:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method private blacklist isSatelliteViaOemProvisioned()Z
    .registers 1

    .line 810
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteViaOemProvisioned()Ljava/lang/Boolean;

    move-result-object p0

    if-eqz p0, :cond_10

    .line 811
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 819
    const-string v0, "SatelliteSOSMessageRecommender"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 823
    const-string v0, "SatelliteSOSMessageRecommender"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 815
    const-string v0, "SatelliteSOSMessageRecommender"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 840
    const-string v0, "SatelliteSOSMessageRecommender"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 842
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist ploge(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 847
    const-string v0, "SatelliteSOSMessageRecommender"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 849
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist registerForInterestedStateChangedEvents()V
    .registers 7

    .line 414
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    const v1, 0x7fffffff

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mISatelliteProvisionStateCallback:Landroid/telephony/satellite/ISatelliteProvisionStateCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForSatelliteProvisionStateChanged(ILandroid/telephony/satellite/ISatelliteProvisionStateCallback;)I

    .line 416
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_1c

    aget-object v3, v0, v2

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 417
    invoke-virtual {v3, p0, v4, v5}, Lcom/android/internal/telephony/Phone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_1c
    return-void
.end method

.method private blacklist reportEsosRecommenderDecision(Z)V
    .registers 4

    .line 387
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    invoke-direct {v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;-><init>()V

    .line 389
    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->setDisplaySosMessageSent(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    move-result-object p1

    iget v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCountOfTimerStarted:I

    .line 390
    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->setCountOfTimerStarted(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    move-result-object p1

    .line 391
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isImsRegistered()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->setImsRegistered(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    move-result-object p1

    .line 392
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->getBestCellularServiceState()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->setCellularServiceState(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    move-result-object p1

    .line 393
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isMultiSim()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->setIsMultiSim(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    move-result-object p1

    .line 394
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->getEmergencyCallToSatelliteHandoverType()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->setRecommendingHandoverType(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    move-result-object p1

    .line 395
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteAllowed()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->setIsSatelliteAllowedInCurrentLocation(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;

    move-result-object p0

    .line 396
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams;

    move-result-object p0

    .line 387
    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteSosMessageRecommender(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams;)V

    return-void
.end method

.method private blacklist requestIsSatelliteAllowedForCurrentLocation()V
    .registers 3

    .line 761
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 762
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    if-eqz v1, :cond_10

    .line 763
    const-string v1, "requestIsSatelliteCommunicationAllowedForCurrentLocation was already sent"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 764
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_1d

    :cond_10
    const/4 v1, 0x1

    .line 766
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCheckingAccessRestrictionInProgress:Z

    .line 767
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    .line 769
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender$3;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender$3;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;)V

    .line 785
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->requestIsSatelliteCommunicationAllowedForCurrentLocation(Landroid/os/OutcomeReceiver;)V

    return-void

    .line 767
    :goto_1d
    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_e

    throw p0
.end method

.method private blacklist selectEmergencyCallWaitForConnectionTimeoutDuration()V
    .registers 4

    .line 564
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEmergencyMessagingSupportedViaCarrier()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 565
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 566
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getCarrierEmergencyCallWaitForConnectionTimeoutMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mTimeoutMillis:J

    goto :goto_15

    .line 568
    :cond_11
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mOemEnabledTimeoutMillis:J

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mTimeoutMillis:J

    .line 570
    :goto_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mTimeoutMillis = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mTimeoutMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist sendEventDisplayEmergencyMessageForcefully(Landroid/telecom/Connection;)Z
    .registers 6
    .param p1    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 722
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getEnforcedEmergencyCallToSatelliteHandoverType()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_b

    const/4 p0, 0x0

    return p0

    .line 727
    :cond_b
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getDelayInSendingEventDisplayEmergencyMessage()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x6

    .line 729
    invoke-virtual {p0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    .line 728
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    const/4 p0, 0x1

    return p0
.end method

.method private blacklist shouldTrackCall(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x4

    if-eq p1, p0, :cond_8

    const/4 p0, 0x6

    if-eq p1, p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private blacklist startTimer()V
    .registers 5

    .line 538
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x3

    .line 539
    :try_start_4
    invoke-virtual {p0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 540
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    goto :goto_38

    .line 542
    :cond_e
    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mTimeoutMillis:J

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 543
    iget v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCountOfTimerStarted:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCountOfTimerStarted:I

    const/4 v1, 0x0

    .line 544
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsTimerTimedOut:Z

    .line 545
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startTimer mCountOfTimerStarted="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mCountOfTimerStarted:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logd(Ljava/lang/String;)V

    .line 546
    monitor-exit v0

    return-void

    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_4 .. :try_end_39} :catchall_c

    throw p0
.end method

.method private blacklist stopTimer()V
    .registers 3

    .line 550
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x3

    .line 551
    :try_start_4
    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 552
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_9

    throw p0
.end method

.method private blacklist unregisterForInterestedStateChangedEvents()V
    .registers 5

    .line 434
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    const v1, 0x7fffffff

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mISatelliteProvisionStateCallback:Landroid/telephony/satellite/ISatelliteProvisionStateCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->unregisterForSatelliteProvisionStateChanged(ILandroid/telephony/satellite/ISatelliteProvisionStateCallback;)V

    .line 436
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_1a

    aget-object v3, v0, v2

    .line 437
    invoke-virtual {v3, p0}, Lcom/android/internal/telephony/Phone;->unregisterForServiceStateChanged(Landroid/os/Handler;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_1a
    return-void
.end method

.method private blacklist updateSatelliteViaCarrierAvailability()V
    .registers 2

    .line 330
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteConnectedViaCarrierWithinHysteresisTime:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_13

    .line 331
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteConnectedViaCarrierWithinHysteresisTime:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 332
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteConnectedViaCarrierWithinHysteresisTime()Z

    move-result p0

    .line 331
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_13
    return-void
.end method


# virtual methods
.method protected blacklist getDefaultSmsApp()Landroid/content/ComponentName;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 244
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/internal/telephony/SmsApplication;->getDefaultSendToApplication(Landroid/content/Context;Z)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 168
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_54

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: unexpected message code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    goto :goto_53

    .line 188
    :pswitch_1c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleSatelliteAccessRestrictionCheckingResult(Z)V

    goto :goto_53

    .line 185
    :pswitch_28
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/telecom/Connection;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleCmdSendEventDisplayEmergencyMessageForcefully(Landroid/telecom/Connection;)V

    goto :goto_53

    .line 179
    :pswitch_30
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleEmergencyCallConnectionStateChangedEvent(Landroid/util/Pair;)V

    goto :goto_53

    .line 176
    :pswitch_38
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleSatelliteProvisionStateChangedEvent(Z)V

    goto :goto_53

    .line 173
    :pswitch_44
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleTimeoutEvent()V

    goto :goto_53

    .line 182
    :pswitch_48
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleStateChangedEventForHysteresisTimer()V

    goto :goto_53

    .line 170
    :pswitch_4c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/telecom/Connection;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->handleEmergencyCallStartedEvent(Landroid/telecom/Connection;)V

    :goto_53
    return-void

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4c
        :pswitch_48
        :pswitch_44
        :pswitch_38
        :pswitch_30
        :pswitch_28
        :pswitch_1c
    .end packed-switch
.end method

.method public blacklist isSatelliteViaOemAvailable()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 342
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteViaOemProvisioned()Ljava/lang/Boolean;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 343
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method public blacklist onEmergencyCallConnectionStateChanged(Ljava/lang/String;I)V
    .registers 5

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    .line 234
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteSupported()Z

    move-result v0

    if-nez v0, :cond_28

    .line 235
    const-string p1, "onEmergencyCallConnectionStateChanged: satellite is not supported"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    return-void

    .line 238
    :cond_28
    new-instance v0, Landroid/util/Pair;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x5

    .line 239
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist onEmergencyCallStarted(Landroid/telecom/Connection;)V
    .registers 5
    .param p1    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 203
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->isSatelliteSupported()Z

    move-result v0

    if-nez v0, :cond_c

    .line 204
    const-string p1, "onEmergencyCallStarted: satellite is not supported"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->plogd(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x1

    .line 208
    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 209
    const-string p0, "onEmergencyCallStarted: Ignoring due to ongoing event:"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->logd(Ljava/lang/String;)V

    return-void

    .line 219
    :cond_19
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mIsSatelliteConnectedViaCarrierWithinHysteresisTime:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 220
    invoke-virtual {v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteConnectedViaCarrierWithinHysteresisTime()Z

    move-result v2

    .line 219
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 221
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected blacklist requestIsSatelliteCommunicationAllowedForCurrentLocation(Landroid/os/OutcomeReceiver;)V
    .registers 4
    .param p1    # Landroid/os/OutcomeReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/telephony/satellite/SatelliteManager$SatelliteException;",
            ">;)V"
        }
    .end annotation

    .line 791
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/satellite/SatelliteManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/satellite/SatelliteManager;

    .line 792
    new-instance v1, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSOSMessageRecommender;)V

    invoke-virtual {v0, v1, p1}, Landroid/telephony/satellite/SatelliteManager;->requestIsCommunicationAllowedForCurrentLocation(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    return-void
.end method
