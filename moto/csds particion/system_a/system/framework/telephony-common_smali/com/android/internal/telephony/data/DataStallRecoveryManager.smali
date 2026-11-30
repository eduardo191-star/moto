.class public Lcom/android/internal/telephony/data/DataStallRecoveryManager;
.super Landroid/os/Handler;
.source "DataStallRecoveryManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;
    }
.end annotation


# static fields
.field private static final blacklist CONTENT_URL_DSRM_DURATION_MILLIS:Landroid/net/Uri;

.field private static final blacklist CONTENT_URL_DSRM_ENABLED_ACTIONS:Landroid/net/Uri;

.field public static final blacklist RECOVERY_ACTION_CLEANUP:I = 0x1

.field public static final blacklist RECOVERY_ACTION_GET_DATA_CALL_LIST:I = 0x0

.field public static final blacklist RECOVERY_ACTION_RADIO_RESTART:I = 0x3

.field public static final blacklist RECOVERY_ACTION_RESET_MODEM:I = 0x4


# instance fields
.field private blacklist mActionValidationCount:I

.field private final blacklist mContentObserver:Landroid/database/ContentObserver;

.field private final blacklist mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDataStallRecoveryDelayMillisArray:[J
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataStallRecoveryManagerCallback:Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;

.field public blacklist mDataStallStartMs:J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private blacklist mDataStalled:Z

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIsAirPlaneModeEnableDuringDataStall:Z

.field private blacklist mIsAttemptedAllSteps:Z

.field private blacklist mIsInternetNetworkConnected:Z

.field private blacklist mIsValidNetwork:Z

.field private blacklist mLastAction:I

.field private blacklist mLastActionReported:Z

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mLogTag:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mMobileDataChangedToEnabledDuringDataStall:Z

.field private blacklist mNetworkCheckTimerStarted:Z

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPredictWaitingMillis:J

.field private blacklist mRadioPowerState:I

.field private blacklist mRadioStateChangedDuringDataStall:Z

.field private blacklist mRecoveryAction:I

.field private blacklist mRecoveryTriggered:Z

.field private blacklist mSkipRecoveryActionArray:[Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mStats:Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;

.field private blacklist mTimeElapsedOfCurrentAction:J

.field private blacklist mTimeLastRecoveryStartMs:J

.field private blacklist mValidationCount:I

.field private final blacklist mWwanDataServiceManager:Lcom/android/internal/telephony/data/DataServiceManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmIsInternetNetworkConnected(Lcom/android/internal/telephony/data/DataStallRecoveryManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsInternetNetworkConnected:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsInternetNetworkConnected(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsInternetNetworkConnected:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogl(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monCarrierConfigUpdated(Lcom/android/internal/telephony/data/DataStallRecoveryManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->onCarrierConfigUpdated()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monInternetValidationStatusChanged(Lcom/android/internal/telephony/data/DataStallRecoveryManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->onInternetValidationStatusChanged(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monMobileDataEnabledChanged(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->onMobileDataEnabledChanged(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetCONTENT_URL_DSRM_DURATION_MILLIS()Landroid/net/Uri;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->CONTENT_URL_DSRM_DURATION_MILLIS:Landroid/net/Uri;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetCONTENT_URL_DSRM_ENABLED_ACTIONS()Landroid/net/Uri;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->CONTENT_URL_DSRM_ENABLED_ACTIONS:Landroid/net/Uri;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 234
    const-string v0, "dsrm_enabled_actions"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->CONTENT_URL_DSRM_ENABLED_ACTIONS:Landroid/net/Uri;

    .line 242
    const-string v0, "dsrm_duration_millis"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->CONTENT_URL_DSRM_DURATION_MILLIS:Landroid/net/Uri;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;)V
    .registers 9
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataServiceManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 293
    invoke-direct {p0, p5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 162
    new-instance p5, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x80

    invoke-direct {p5, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    const/4 p5, 0x0

    .line 188
    iput-boolean p5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryTriggered:Z

    .line 204
    iput-boolean p5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mNetworkCheckTimerStarted:Z

    const-wide/16 v0, 0x0

    .line 251
    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    .line 421
    new-instance p5, Lcom/android/internal/telephony/data/DataStallRecoveryManager$4;

    invoke-direct {p5, p0, p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$4;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Landroid/os/Handler;)V

    iput-object p5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mContentObserver:Landroid/database/ContentObserver;

    .line 294
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 295
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DSRM-"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    iput-object p5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLogTag:Ljava/lang/String;

    .line 296
    const-string p5, "DataStallRecoveryManager created."

    invoke-direct {p0, p5}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 297
    iput-object p2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    .line 298
    iput-object p3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mWwanDataServiceManager:Lcom/android/internal/telephony/data/DataServiceManager;

    .line 299
    iput-object p4, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 300
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object p3

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 302
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object p3

    new-instance p5, Lcom/android/internal/telephony/data/DataStallRecoveryManager$1;

    new-instance v0, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager;)V

    invoke-direct {p5, p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$1;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Ljava/util/concurrent/Executor;)V

    .line 303
    invoke-virtual {p3, p5}, Lcom/android/internal/telephony/data/DataSettingsManager;->registerCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    .line 313
    iput-object p6, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryManagerCallback:Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;

    .line 314
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getRadioPowerState()I

    move-result p3

    iput p3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioPowerState:I

    .line 315
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->updateDataStallRecoveryConfigs()V

    .line 317
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->registerAllEvents()V

    .line 319
    new-instance p3, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;

    invoke-direct {p3, p1, p4, p2}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataNetworkController;)V

    iput-object p3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mStats:Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;

    return-void
.end method

.method private blacklist addErrorToDropBox(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1170
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_a
    const/4 v1, 0x0

    if-nez v0, :cond_22

    .line 1172
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addErrorToDropBox failed for null phone context - "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    return v1

    .line 1175
    :cond_22
    const-string v2, "dropbox"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/DropBoxManager;

    if-nez v0, :cond_41

    .line 1178
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addErrorToDropBox failed for null DropBoxManager - "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    return v1

    .line 1181
    :cond_41
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_49

    const-string p2, "EMPTY"

    .line 1182
    :cond_49
    invoke-virtual {v0, p1, p2}, Landroid/os/DropBoxManager;->addText(Ljava/lang/String;Ljava/lang/String;)V

    .line 1183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addErrorToDropBox done - tag: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", errorText: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private blacklist addOntimDataStallToDropBox(Z)V
    .registers 3

    if-eqz p1, :cond_5

    .line 1164
    const-string p1, "recovered from DATA_STALL state."

    goto :goto_7

    .line 1163
    :cond_5
    const-string p1, "start DATA_STALL state."

    .line 1166
    :goto_7
    const-string v0, "ONTIM_DATA_STALL"

    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->addErrorToDropBox(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method private blacklist broadcastDataStallDetected(I)V
    .registers 12

    .line 724
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "broadcastDataStallDetected recoveryAction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 725
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DATA_STALL_DETECTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 726
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 727
    const-string v1, "recoveryAction"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 730
    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    xor-int/lit8 v4, v1, 0x1

    .line 731
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallStartMs:J

    sub-long/2addr v1, v5

    long-to-int v5, v1

    .line 732
    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsValidNetwork:Z

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveredReason(Z)I

    move-result v6

    .line 733
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getDurationOfCurrentRecoveryMs()J

    move-result-wide v1

    long-to-int v9, v1

    .line 734
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->dsrsDiagnosticsEnabled()Z

    move-result v1

    if-eqz v1, :cond_68

    .line 735
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mValidationCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mValidationCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mActionValidationCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mActionValidationCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 740
    :cond_68
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mStats:Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;

    iget v7, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mValidationCount:I

    iget v8, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mActionValidationCount:I

    move v3, p1

    invoke-virtual/range {v2 .. v9}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->getDataStallRecoveryMetricsData(IZIIIII)Landroid/os/Bundle;

    move-result-object p1

    .line 745
    const-string v1, "EXTRA_DSRS_STATS_BUNDLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 747
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method private blacklist cancelNetworkCheckTimer()V
    .registers 2

    .line 795
    const-string v0, "cancelNetworkCheckTimer()"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 796
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mNetworkCheckTimerStarted:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x0

    .line 797
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mNetworkCheckTimerStarted:Z

    const/4 v0, 0x1

    .line 798
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_10
    return-void
.end method

.method private blacklist cleanUpDataNetwork()V
    .registers 2

    .line 758
    const-string v0, "cleanUpDataNetwork: notify clean up data network"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 759
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryManagerCallback:Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;

    .line 760
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;)V

    .line 759
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private blacklist doRecovery()V
    .registers 6

    .line 952
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveryAction()I

    move-result v0

    .line 953
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v1

    .line 955
    invoke-static {}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->getInstance()Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    move-result-object v2

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 956
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3, v1}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->writeSignalStrengthEvent(II)V

    .line 957
    invoke-static {}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->getInstance()Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    move-result-object v2

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3, v0}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->writeDataStallEvent(II)V

    .line 958
    iput v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    const/4 v2, 0x0

    .line 959
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastActionReported:Z

    .line 960
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mNetworkCheckTimerStarted:Z

    .line 961
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeElapsedOfCurrentAction:J

    .line 964
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 965
    new-instance v2, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v3, 0x2fec1106

    invoke-direct {v2, v3}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 966
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v3

    const-string v4, "dataRegState"

    invoke-virtual {v2, v4, v3}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 967
    const-string v3, "signalStrength"

    invoke-virtual {v2, v3, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 968
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    :cond_60
    const/4 v1, 0x1

    if-eqz v0, :cond_ac

    const/4 v2, 0x3

    if-eq v0, v1, :cond_a0

    const/4 v3, 0x4

    if-eq v0, v2, :cond_94

    if-ne v0, v3, :cond_79

    .line 989
    const-string v0, "doRecovery(): modem reset"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    .line 990
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->rebootModem()V

    .line 991
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->resetAction()V

    .line 992
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAttemptedAllSteps:Z

    goto :goto_b7

    .line 995
    :cond_79
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doRecovery: Invalid recoveryAction = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 997
    invoke-static {v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->recoveryActionToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 984
    :cond_94
    const-string v0, "doRecovery(): restarting radio"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    .line 985
    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    .line 986
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->powerOffRadio()V

    goto :goto_b7

    .line 979
    :cond_a0
    const-string v0, "doRecovery(): cleanup all connections"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    .line 980
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->cleanUpDataNetwork()V

    .line 981
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    goto :goto_b7

    .line 974
    :cond_ac
    const-string v0, "doRecovery(): get data call list"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    .line 975
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getDataCallList()V

    .line 976
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    .line 1000
    :goto_b7
    iget v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->startNetworkCheckTimer(I)V

    return-void
.end method

.method private blacklist getDataCallList()V
    .registers 2

    .line 752
    const-string v0, "getDataCallList: request data call list"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 753
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mWwanDataServiceManager:Lcom/android/internal/telephony/data/DataServiceManager;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataServiceManager;->requestDataCallList(Landroid/os/Message;)V

    return-void
.end method

.method private blacklist getDurationOfCurrentRecoveryMs()J
    .registers 5

    .line 715
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeElapsedOfCurrentAction:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private blacklist getElapsedTimeSinceRecoveryMs()J
    .registers 5

    .line 706
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeLastRecoveryStartMs:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private blacklist getRecoveredReason(Z)I
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 937
    :cond_4
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioStateChangedDuringDataStall:Z

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eqz p1, :cond_16

    .line 938
    iget p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    if-gt p1, v1, :cond_f

    const/4 v1, 0x2

    .line 941
    :cond_f
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAirPlaneModeEnableDuringDataStall:Z

    if-eqz p0, :cond_14

    goto :goto_1a

    :cond_14
    move v0, v1

    goto :goto_1a

    .line 944
    :cond_16
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mMobileDataChangedToEnabledDuringDataStall:Z

    if-eqz p0, :cond_14

    :goto_1a
    return v0
.end method

.method private blacklist isRecoveryAlreadyStarted()Z
    .registers 2

    .line 697
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveryAction()I

    move-result v0

    if-nez v0, :cond_d

    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryTriggered:Z

    if-eqz p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p0, 0x1

    :goto_e
    return p0
.end method

.method private blacklist isRecoveryNeeded(Z)Z
    .registers 8

    .line 811
    const-string v0, "enter: isRecoveryNeeded()"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logv(Ljava/lang/String;)V

    .line 814
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsValidNetwork:Z

    const/4 v1, 0x0

    if-nez v0, :cond_16

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->isRecoveryAlreadyStarted()Z

    move-result v0

    if-nez v0, :cond_16

    .line 815
    const-string p1, "skip when network still remains invalid and recovery was not started yet"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return v1

    .line 820
    :cond_16
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAttemptedAllSteps:Z

    if-eqz v0, :cond_20

    .line 821
    const-string p1, "skip retrying continue recovery action"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return v1

    .line 826
    :cond_20
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getElapsedTimeSinceRecoveryMs()J

    move-result-wide v2

    iget v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getDataStallRecoveryDelayMillis(I)J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-gez v0, :cond_36

    if-eqz p1, :cond_36

    .line 828
    const-string p1, "skip back to back data stall recovery"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return v1

    .line 833
    :cond_36
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object p1

    sget-object v0, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    const/4 v2, 0x1

    if-eq p1, v0, :cond_4d

    .line 834
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveryAction()I

    move-result p1

    if-le p1, v2, :cond_4d

    .line 835
    const-string p1, "skip data stall recovery as there is an active call"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return v1

    .line 840
    :cond_4d
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p1

    if-gt p1, v2, :cond_5f

    .line 841
    const-string p1, "skip data stall recovery as in poor signal condition"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return v1

    .line 845
    :cond_5f
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->isInternetDataAllowed(Z)Z

    move-result p1

    if-nez p1, :cond_6d

    .line 846
    const-string p1, "skip data stall recovery as data not allowed."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return v1

    .line 850
    :cond_6d
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsInternetNetworkConnected:Z

    if-nez p1, :cond_77

    .line 851
    const-string p1, "skip data stall recovery as data not connected"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    return v1

    :cond_77
    return v2
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1059
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1077
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1086
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 1087
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method private blacklist onCarrierConfigUpdated()V
    .registers 1

    .line 547
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->updateDataStallRecoveryConfigs()V

    return-void
.end method

.method private blacklist onInternetValidationStatusChanged(I)V
    .registers 6

    .line 589
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onInternetValidationStatusChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataUtils;->validationStatusToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1e

    move p1, v1

    goto :goto_1f

    :cond_1e
    move p1, v0

    .line 591
    :goto_1f
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v2}, Lcom/android/internal/telephony/flags/FeatureFlags;->dsrsDiagnosticsEnabled()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 592
    iget v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mValidationCount:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mValidationCount:I

    .line 593
    iget v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mActionValidationCount:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mActionValidationCount:I

    .line 595
    :cond_31
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setNetworkValidationState(Z)V

    if-eqz p1, :cond_47

    .line 597
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->dsrsDiagnosticsEnabled()Z

    move-result p1

    if-eqz p1, :cond_43

    .line 599
    iget p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->broadcastDataStallDetected(I)V

    .line 601
    :cond_43
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->reset()V

    goto :goto_61

    .line 602
    :cond_47
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->isRecoveryNeeded(Z)Z

    move-result p1

    if-eqz p1, :cond_61

    .line 604
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsValidNetwork:Z

    .line 605
    const-string p1, "trigger data stall recovery"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 606
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeLastRecoveryStartMs:J

    .line 607
    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_61
    :goto_61
    return-void
.end method

.method private blacklist onMobileDataEnabledChanged(Z)V
    .registers 4

    .line 556
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMobileDataEnabledChanged: DataEnabled:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",DataStalled:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    .line 559
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    if-eqz v0, :cond_2c

    if-eqz p1, :cond_2c

    const/4 p1, 0x1

    .line 560
    iput-boolean p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mMobileDataChangedToEnabledDuringDataStall:Z

    .line 561
    iget p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    :cond_2c
    return-void
.end method

.method private blacklist powerOffRadio()V
    .registers 2

    .line 765
    const-string v0, "powerOffRadio: Restart radio"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 766
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->powerOffRadioSafely()V

    return-void
.end method

.method private static blacklist radioPowerStateToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_25

    const/4 v0, 0x1

    if-eq p0, v0, :cond_22

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1f

    .line 1032
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_27

    .line 1031
    :cond_1f
    const-string p0, "RADIO_POWER_UNAVAILABLE"

    goto :goto_27

    .line 1030
    :cond_22
    const-string p0, "RADIO_POWER_ON"

    goto :goto_27

    .line 1029
    :cond_25
    const-string p0, "RADIO_POWER_OFF"

    :goto_27
    return-object p0
.end method

.method private blacklist rebootModem()V
    .registers 2

    .line 771
    const-string v0, "rebootModem: reboot modem"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 772
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/Phone;->rebootModem(Landroid/os/Message;)V

    return-void
.end method

.method private static blacklist recoveredReasonToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_2b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_28

    const/4 v0, 0x2

    if-eq p0, v0, :cond_25

    const/4 v0, 0x3

    if-eq p0, v0, :cond_22

    .line 1016
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2d

    .line 1015
    :cond_22
    const-string p0, "RECOVERED_REASON_USER"

    goto :goto_2d

    .line 1014
    :cond_25
    const-string p0, "RECOVERED_REASON_MODEM"

    goto :goto_2d

    .line 1013
    :cond_28
    const-string p0, "RECOVERED_REASON_DSRM"

    goto :goto_2d

    .line 1012
    :cond_2b
    const-string p0, "RECOVERED_REASON_NONE"

    :goto_2d
    return-object p0
.end method

.method private static blacklist recoveryActionToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_2b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_28

    const/4 v0, 0x3

    if-eq p0, v0, :cond_25

    const/4 v0, 0x4

    if-eq p0, v0, :cond_22

    .line 1049
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2d

    .line 1048
    :cond_22
    const-string p0, "RECOVERY_ACTION_RESET_MODEM"

    goto :goto_2d

    .line 1047
    :cond_25
    const-string p0, "RECOVERY_ACTION_RADIO_RESTART"

    goto :goto_2d

    .line 1046
    :cond_28
    const-string p0, "RECOVERY_ACTION_CLEANUP"

    goto :goto_2d

    .line 1045
    :cond_2b
    const-string p0, "RECOVERY_ACTION_GET_DATA_CALL_LIST"

    :goto_2d
    return-object p0
.end method

.method private blacklist registerAllEvents()V
    .registers 5

    .line 324
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    new-instance v1, Lcom/android/internal/telephony/data/DataStallRecoveryManager$2;

    new-instance v2, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager;)V

    invoke-direct {v1, p0, v2}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$2;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataConfigManager;->registerCallback(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    .line 330
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    new-instance v1, Lcom/android/internal/telephony/data/DataStallRecoveryManager$3;

    new-instance v2, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager;)V

    invoke-direct {v1, p0, v2}, Lcom/android/internal/telephony/data/DataStallRecoveryManager$3;-><init>(Lcom/android/internal/telephony/data/DataStallRecoveryManager;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->registerDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 361
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->registerForRadioStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 364
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->CONTENT_URL_DSRM_ENABLED_ACTIONS:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mContentObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 366
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->CONTENT_URL_DSRM_DURATION_MILLIS:Landroid/net/Uri;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private blacklist reset()V
    .registers 4

    const/4 v0, 0x1

    .line 569
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsValidNetwork:Z

    const/4 v0, 0x0

    .line 570
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryTriggered:Z

    .line 571
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAttemptedAllSteps:Z

    .line 572
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioStateChangedDuringDataStall:Z

    .line 573
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAirPlaneModeEnableDuringDataStall:Z

    .line 574
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mMobileDataChangedToEnabledDuringDataStall:Z

    .line 575
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->cancelNetworkCheckTimer()V

    const-wide/16 v1, 0x0

    .line 576
    iput-wide v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeLastRecoveryStartMs:J

    .line 577
    iput v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    .line 578
    iput v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    .line 579
    iput v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mValidationCount:I

    .line 580
    iput v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mActionValidationCount:I

    return-void
.end method

.method private blacklist resetAction()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 613
    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeLastRecoveryStartMs:J

    const/4 v0, 0x0

    .line 614
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mMobileDataChangedToEnabledDuringDataStall:Z

    .line 615
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioStateChangedDuringDataStall:Z

    .line 616
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAirPlaneModeEnableDuringDataStall:Z

    .line 617
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    return-void
.end method

.method private blacklist sendDropBoxMessageForDataStall(ZZ)V
    .registers 7

    const/4 v0, 0x0

    const/16 v1, 0x1f4

    .line 1138
    invoke-virtual {p0, v1, p1, v0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 1140
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sendDropBoxlogMessage data stall: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", isFirstDataStall"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    if-eqz p2, :cond_31

    .line 1145
    const-string p1, "start data stall"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    const-wide/32 p1, 0x1d4c0

    .line 1146
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    :cond_31
    if-eqz p1, :cond_46

    .line 1153
    const-string p1, "data stall recovered"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 1154
    invoke-virtual {p0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_41

    .line 1155
    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_41
    const-wide/16 p1, 0x3e8

    .line 1157
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_46
    return-void
.end method

.method private blacklist setNetworkValidationState(Z)V
    .registers 14

    .line 868
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveredReason(Z)I

    move-result v7

    if-eqz p1, :cond_b

    .line 870
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    if-nez v0, :cond_b

    return-void

    .line 874
    :cond_b
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_38

    .line 877
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    .line 879
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallStartMs:J

    .line 880
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "data stall: start time = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallStartMs:J

    invoke-static {v3, v4}, Lcom/android/internal/telephony/data/DataUtils;->elapsedTimeToString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    move v3, v1

    move v9, v3

    move v0, v2

    move v8, v0

    goto :goto_4e

    .line 881
    :cond_38
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastActionReported:Z

    if-nez v0, :cond_4a

    .line 884
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallStartMs:J

    sub-long/2addr v3, v5

    long-to-int v0, v3

    .line 885
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastActionReported:Z

    move v3, v1

    move v8, v3

    move v9, v2

    goto :goto_4e

    :cond_4a
    move v0, v2

    move v3, v0

    move v8, v3

    move v9, v8

    :goto_4e
    if-eqz p1, :cond_5e

    .line 892
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallStartMs:J

    sub-long/2addr v3, v5

    long-to-int v0, v3

    .line 893
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastActionReported:Z

    .line 894
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    move v10, v0

    goto :goto_60

    :cond_5e
    move v10, v0

    move v1, v3

    :goto_60
    if-eqz v1, :cond_e0

    .line 899
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveryAction()I

    move-result v0

    if-lez v0, :cond_6c

    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAttemptedAllSteps:Z

    if-eqz v0, :cond_71

    :cond_6c
    iget v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_76

    .line 902
    :cond_71
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getDurationOfCurrentRecoveryMs()J

    move-result-wide v0

    long-to-int v2, v0

    :cond_76
    move v11, v2

    .line 904
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mStats:Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;

    iget v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    move v2, p1

    move v3, v10

    move v4, v7

    move v5, v8

    move v6, v11

    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->uploadMetrics(IZIIZI)V

    .line 907
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data stall: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_92

    .line 909
    const-string v1, "start"

    goto :goto_99

    :cond_92
    if-nez p1, :cond_97

    const-string v1, "in process"

    goto :goto_99

    :cond_97
    const-string v1, "end"

    :goto_99
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", lastaction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    .line 911
    invoke-static {v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->recoveryActionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isRecovered="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 915
    invoke-static {v7}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->recoveredReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isFirstValidationAfterDoRecovery="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", TimeDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", TimeDurationForCurrentRecoveryAction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 907
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logl(Ljava/lang/String;)V

    .line 923
    invoke-direct {p0, p1, v9}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->sendDropBoxMessageForDataStall(ZZ)V

    :cond_e0
    return-void
.end method

.method private blacklist startNetworkCheckTimer(I)V
    .registers 5

    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    return-void

    .line 783
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startNetworkCheckTimer(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getDataStallRecoveryDelayMillis(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 784
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mNetworkCheckTimerStarted:Z

    if-nez v0, :cond_39

    const/4 v0, 0x1

    .line 785
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mNetworkCheckTimerStarted:Z

    .line 786
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeLastRecoveryStartMs:J

    .line 788
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 789
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getDataStallRecoveryDelayMillis(I)J

    move-result-wide v1

    .line 787
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_39
    return-void
.end method

.method private blacklist updateDataStallRecoveryConfigs()V
    .registers 2

    .line 515
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataStallRecoveryDelayMillis()[J

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryDelayMillisArray:[J

    .line 516
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getDataStallRecoveryShouldSkipArray()[Z

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mSkipRecoveryActionArray:[Z

    .line 519
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->updateGlobalConfigActions()V

    .line 520
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->updateGlobalConfigDurations()V

    return-void
.end method

.method private blacklist updateGlobalConfigActions()V
    .registers 7

    .line 447
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 448
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "dsrm_enabled_actions"

    .line 447
    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 451
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_65

    .line 452
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 453
    array-length v1, v0

    new-array v2, v1, [Z

    const/4 v3, 0x0

    move v4, v3

    :goto_21
    if-ge v4, v1, :cond_32

    .line 455
    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v5

    aput-boolean v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    .line 458
    :cond_32
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mSkipRecoveryActionArray:[Z

    array-length v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_39
    if-ge v3, v0, :cond_46

    .line 463
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mSkipRecoveryActionArray:[Z

    aget-boolean v4, v2, v3

    xor-int/lit8 v4, v4, 0x1

    aput-boolean v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_39

    .line 465
    :cond_46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SkipRecoveryAction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mSkipRecoveryActionArray:[Z

    .line 466
    invoke-static {v1}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 465
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 467
    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    goto :goto_6e

    :cond_65
    const-wide/16 v0, 0x0

    .line 469
    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    .line 470
    const-string v0, "Enabled actions is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    :goto_6e
    return-void
.end method

.method private blacklist updateGlobalConfigDurations()V
    .registers 10

    .line 480
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 481
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "dsrm_duration_millis"

    .line 480
    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 484
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-wide/16 v2, 0x0

    if-nez v1, :cond_67

    .line 485
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 486
    array-length v1, v0

    new-array v4, v1, [J

    const/4 v5, 0x0

    move v6, v5

    :goto_23
    if-ge v6, v1, :cond_3c

    .line 489
    :try_start_25
    aget-object v7, v0, v6

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    aput-wide v7, v4, v6
    :try_end_31
    .catch Ljava/lang/NumberFormatException; {:try_start_25 .. :try_end_31} :catch_34

    add-int/lit8 v6, v6, 0x1

    goto :goto_23

    .line 491
    :catch_34
    iput-wide v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    .line 492
    const-string v0, "Parsing duration millis error"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->loge(Ljava/lang/String;)V

    return-void

    .line 497
    :cond_3c
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryDelayMillisArray:[J

    array-length v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 502
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryDelayMillisArray:[J

    invoke-static {v4, v5, v1, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 504
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataStallRecoveryDelayMillis: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryDelayMillisArray:[J

    .line 505
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 504
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 506
    iput-wide v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    goto :goto_6e

    .line 508
    :cond_67
    iput-wide v2, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    .line 509
    const-string v0, "Duration millis is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    :goto_6e
    return-void
.end method


# virtual methods
.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 1098
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1099
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/internal/telephony/data/DataStallRecoveryManager;

    .line 1100
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1099
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1101
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1103
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIsValidNetwork="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsValidNetwork:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1104
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIsInternetNetworkConnected="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsInternetNetworkConnected:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1105
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIsAirPlaneModeEnableDuringDataStall="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAirPlaneModeEnableDuringDataStall:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1106
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDataStalled="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1107
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mLastAction="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->recoveryActionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1108
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIsAttemptedAllSteps="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAttemptedAllSteps:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1109
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDataStallStartMs="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallStartMs:J

    invoke-static {v1, v2}, Lcom/android/internal/telephony/data/DataUtils;->elapsedTimeToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1110
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mRadioPowerState="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioPowerState:I

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->radioPowerStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1111
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mLastActionReported="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastActionReported:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1112
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mTimeLastRecoveryStartMs="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mTimeLastRecoveryStartMs:J

    .line 1113
    invoke-static {v1, v2}, Lcom/android/internal/telephony/data/DataUtils;->elapsedTimeToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1112
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1114
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getRecoveryAction()="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveryAction()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->recoveryActionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1115
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mRadioStateChangedDuringDataStall="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioStateChangedDuringDataStall:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1116
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mMobileDataChangedToEnabledDuringDataStall="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mMobileDataChangedToEnabledDuringDataStall:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1119
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPredictWaitingMillis="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1120
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataStallRecoveryDelayMillisArray="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryDelayMillisArray:[J

    .line 1122
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1120
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1123
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SkipRecoveryActionArray="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mSkipRecoveryActionArray:[Z

    invoke-static {v1}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1124
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1125
    const-string p2, ""

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1127
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1128
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1129
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1130
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 1131
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method public blacklist getContentObserver()Landroid/database/ContentObserver;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 438
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mContentObserver:Landroid/database/ContentObserver;

    return-object p0
.end method

.method public blacklist getDataStallRecoveryDelayMillis(I)J
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 531
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStallRecoveryDelayMillisArray:[J

    aget-wide p0, p0, p1

    return-wide p0
.end method

.method public blacklist getRecoveryAction()I
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 628
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getRecoveryAction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->recoveryActionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    .line 629
    iget p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    return p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->logv(Ljava/lang/String;)V

    .line 374
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_7c

    if-eq v0, v1, :cond_78

    const/4 v1, 0x3

    if-eq v0, v1, :cond_50

    const/4 v1, 0x4

    if-eq v0, v1, :cond_4c

    const/4 v1, 0x5

    if-eq v0, v1, :cond_48

    const/16 v1, 0x1f4

    if-eq v0, v1, :cond_3f

    .line 416
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected message = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->loge(Ljava/lang/String;)V

    goto :goto_9f

    .line 413
    :cond_3f
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v3, :cond_44

    move v2, v3

    :cond_44
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->addOntimDataStallToDropBox(Z)V

    goto :goto_9f

    .line 410
    :cond_48
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->updateGlobalConfigDurations()V

    goto :goto_9f

    .line 407
    :cond_4c
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->updateGlobalConfigActions()V

    goto :goto_9f

    .line 393
    :cond_50
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getRadioPowerState()I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioPowerState:I

    .line 394
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mDataStalled:Z

    if-eqz p1, :cond_9f

    .line 396
    iput-boolean v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioStateChangedDuringDataStall:Z

    .line 397
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 398
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "airplane_mode_on"

    .line 397
    invoke-static {p1, v0, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_72

    .line 401
    iput-boolean v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mIsAirPlaneModeEnableDuringDataStall:Z

    .line 403
    :cond_72
    iget p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mLastAction:I

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    goto :goto_9f

    .line 390
    :cond_78
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->doRecovery()V

    goto :goto_9f

    .line 376
    :cond_7c
    iput-boolean v3, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryTriggered:Z

    .line 378
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->isRecoveryNeeded(Z)Z

    move-result p1

    if-nez p1, :cond_8f

    .line 379
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->cancelNetworkCheckTimer()V

    .line 380
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveryAction()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->startNetworkCheckTimer(I)V

    return-void

    .line 384
    :cond_8f
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->getRecoveryAction()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->broadcastDataStallDetected(I)V

    .line 387
    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iget-wide v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mPredictWaitingMillis:J

    .line 386
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_9f
    :goto_9f
    return-void
.end method

.method public blacklist setRecoveryAction(I)V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 640
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->dsrsDiagnosticsEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    if-eq v0, p1, :cond_f

    const/4 v0, 0x0

    .line 641
    iput v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mActionValidationCount:I

    .line 643
    :cond_f
    iput p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    .line 648
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mMobileDataChangedToEnabledDuringDataStall:Z

    const/4 v1, 0x3

    if-eqz v0, :cond_20

    if-ge p1, v1, :cond_20

    .line 654
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->isRecoveryAlreadyStarted()Z

    move-result p1

    if-eqz p1, :cond_20

    .line 656
    iput v1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    .line 660
    :cond_20
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioStateChangedDuringDataStall:Z

    const/4 v0, 0x4

    const/4 v2, 0x1

    if-eqz p1, :cond_32

    iget p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRadioPowerState:I

    if-ne p1, v2, :cond_32

    .line 666
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->isRecoveryAlreadyStarted()Z

    move-result p1

    if-eqz p1, :cond_32

    .line 668
    iput v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    .line 671
    :cond_32
    iget p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->shouldSkipRecoveryAction(I)Z

    move-result p1

    if-eqz p1, :cond_54

    .line 672
    iget p1, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    if-eqz p1, :cond_51

    if-eq p1, v2, :cond_4d

    if-eq p1, v1, :cond_49

    if-eq p1, v0, :cond_45

    goto :goto_54

    .line 683
    :cond_45
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->resetAction()V

    goto :goto_54

    .line 680
    :cond_49
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    goto :goto_54

    .line 677
    :cond_4d
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    goto :goto_54

    .line 674
    :cond_51
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->setRecoveryAction(I)V

    .line 688
    :cond_54
    :goto_54
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setRecoveryAction: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mRecoveryAction:I

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->recoveryActionToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist shouldSkipRecoveryAction(I)Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 542
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->mSkipRecoveryActionArray:[Z

    aget-boolean p0, p0, p1

    return p0
.end method
