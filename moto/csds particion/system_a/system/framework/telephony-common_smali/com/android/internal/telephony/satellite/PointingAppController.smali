.class public Lcom/android/internal/telephony/satellite/PointingAppController;
.super Ljava/lang/Object;
.source "PointingAppController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/satellite/PointingAppController$UidImportanceListener;,
        Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;,
        Lcom/android/internal/telephony/satellite/PointingAppController$DatagramTransferStateHandlerRequest;
    }
.end annotation


# static fields
.field private static final blacklist DEBUG:Z

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/PointingAppController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private blacklist mActivityManager:Landroid/app/ActivityManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mLastIsDemoMode:Z

.field private blacklist mLastIsEmergency:Z

.field private blacklist mLastNeedFullScreenPointingUI:Z

.field private blacklist mListenerForPointingUIRegistered:Z

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mPointingUiClassName:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPointingUiPackageName:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mStartedSatelliteTransmissionUpdates:Z

.field public blacklist mUidImportanceListener:Lcom/android/internal/telephony/satellite/PointingAppController$UidImportanceListener;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/android/internal/telephony/satellite/PointingAppController;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLastIsDemoMode(Lcom/android/internal/telephony/satellite/PointingAppController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastIsDemoMode:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLastIsEmergency(Lcom/android/internal/telephony/satellite/PointingAppController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastIsEmergency:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLastNeedFullScreenPointingUI(Lcom/android/internal/telephony/satellite/PointingAppController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastNeedFullScreenPointingUI:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetPointingUiPackageName(Lcom/android/internal/telephony/satellite/PointingAppController;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/PointingAppController;->getPointingUiPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mplogd(Lcom/android/internal/telephony/satellite/PointingAppController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smlogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/PointingAppController;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smloge(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/PointingAppController;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 61
    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/android/internal/telephony/satellite/PointingAppController;->DEBUG:Z

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiPackageName:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiClassName:Ljava/lang/String;

    .line 75
    new-instance v0, Lcom/android/internal/telephony/satellite/PointingAppController$UidImportanceListener;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/PointingAppController$UidImportanceListener;-><init>(Lcom/android/internal/telephony/satellite/PointingAppController;)V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mUidImportanceListener:Lcom/android/internal/telephony/satellite/PointingAppController$UidImportanceListener;

    .line 79
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    .line 81
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 115
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mContext:Landroid/content/Context;

    .line 116
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    const/4 v0, 0x0

    .line 117
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mStartedSatelliteTransmissionUpdates:Z

    .line 118
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastNeedFullScreenPointingUI:Z

    .line 119
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastIsDemoMode:Z

    .line 120
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastIsEmergency:Z

    .line 121
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mListenerForPointingUIRegistered:Z

    .line 122
    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mActivityManager:Landroid/app/ActivityManager;

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/satellite/PointingAppController;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result p2

    if-eqz p2, :cond_44

    .line 124
    new-instance p2, Landroid/telephony/PersistentLogger;

    .line 125
    invoke-static {p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    :cond_44
    return-void
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/PointingAppController;
    .registers 1

    .line 87
    sget-object v0, Lcom/android/internal/telephony/satellite/PointingAppController;->sInstance:Lcom/android/internal/telephony/satellite/PointingAppController;

    if-nez v0, :cond_9

    .line 88
    const-string v0, "PointingAppController was not yet initialized."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/PointingAppController;->loge(Ljava/lang/String;)V

    .line 90
    :cond_9
    sget-object v0, Lcom/android/internal/telephony/satellite/PointingAppController;->sInstance:Lcom/android/internal/telephony/satellite/PointingAppController;

    return-object v0
.end method

.method private blacklist getPointingUiClassName()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 505
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiClassName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 506
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiClassName:Ljava/lang/String;

    return-object p0

    .line 508
    :cond_b
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x1040299

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getPointingUiPackageName()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 497
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiPackageName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 498
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiPackageName:Ljava/lang/String;

    return-object p0

    .line 500
    :cond_b
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x104029a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist isMockModemAllowed()Z
    .registers 2

    .line 513
    sget-boolean p0, Lcom/android/internal/telephony/satellite/PointingAppController;->DEBUG:Z

    if-nez p0, :cond_d

    const-string p0, "persist.radio.allow_mock_modem"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_e

    :cond_d
    const/4 v0, 0x1

    :cond_e
    return v0
.end method

.method private blacklist isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 526
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 530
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

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 517
    const-string v0, "PointingAppController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 521
    const-string v0, "PointingAppController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/satellite/PointingAppController;
    .registers 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 101
    sget-object v0, Lcom/android/internal/telephony/satellite/PointingAppController;->sInstance:Lcom/android/internal/telephony/satellite/PointingAppController;

    if-nez v0, :cond_b

    .line 102
    new-instance v0, Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/PointingAppController;->sInstance:Lcom/android/internal/telephony/satellite/PointingAppController;

    .line 104
    :cond_b
    sget-object p0, Lcom/android/internal/telephony/satellite/PointingAppController;->sInstance:Lcom/android/internal/telephony/satellite/PointingAppController;

    return-object p0
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 538
    const-string v0, "PointingAppController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 540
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

    .line 545
    const-string v0, "PointingAppController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 547
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method


# virtual methods
.method public blacklist getStartedSatelliteTransmissionUpdates()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 146
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mStartedSatelliteTransmissionUpdates:Z

    return p0
.end method

.method public blacklist registerForSatelliteTransmissionUpdates(ILandroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V
    .registers 5

    .line 293
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 294
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;

    if-eqz v0, :cond_12

    .line 296
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;->addListener(Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V

    goto :goto_38

    .line 298
    :cond_12
    new-instance v0, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;-><init>(Landroid/os/Looper;)V

    .line 299
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;->addListener(Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V

    .line 300
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p0

    const/4 p1, 0x1

    const/4 p2, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForSatellitePositionInfoChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 304
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p0

    const/4 p1, 0x4

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForDatagramTransferStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    :goto_38
    return-void
.end method

.method public blacklist removeListenerForPointingUI()V
    .registers 3

    .line 417
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mListenerForPointingUIRegistered:Z

    if-eqz v0, :cond_e

    .line 418
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mActivityManager:Landroid/app/ActivityManager;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mUidImportanceListener:Lcom/android/internal/telephony/satellite/PointingAppController$UidImportanceListener;

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->removeOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;)V

    const/4 v0, 0x0

    .line 419
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mListenerForPointingUIRegistered:Z

    :cond_e
    return-void
.end method

.method blacklist setSatellitePointingUiClassName(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 471
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/PointingAppController;->isMockModemAllowed()Z

    move-result v0

    if-nez v0, :cond_d

    .line 472
    const-string p1, "setSatellitePointingUiClassName: modifying satellite pointing UI package and class name is not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 477
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSatellitePointingUiClassName: config_pointing_ui_package is updated, new packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", config_pointing_ui_class new className="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/PointingAppController;->plogd(Ljava/lang/String;)V

    .line 481
    const-string v0, ""

    if-eqz p1, :cond_47

    const-string v1, "null"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    goto :goto_47

    .line 485
    :cond_36
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiPackageName:Ljava/lang/String;

    if-eqz p2, :cond_44

    .line 486
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    goto :goto_44

    .line 489
    :cond_41
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiClassName:Ljava/lang/String;

    goto :goto_4b

    .line 487
    :cond_44
    :goto_44
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiClassName:Ljava/lang/String;

    goto :goto_4b

    .line 482
    :cond_47
    :goto_47
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiPackageName:Ljava/lang/String;

    .line 483
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mPointingUiClassName:Ljava/lang/String;

    :goto_4b
    const/4 p0, 0x1

    return p0
.end method

.method public blacklist setStartedSatelliteTransmissionUpdates(Z)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 137
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mStartedSatelliteTransmissionUpdates:Z

    return-void
.end method

.method public blacklist startPointingUI(ZZZ)V
    .registers 8

    .line 373
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/PointingAppController;->getPointingUiPackageName()Ljava/lang/String;

    move-result-object v0

    .line 374
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 375
    const-string p1, "startPointingUI: config_pointing_ui_package is not set. Ignore the request"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->plogd(Ljava/lang/String;)V

    return-void

    .line 380
    :cond_10
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/PointingAppController;->getPointingUiClassName()Ljava/lang/String;

    move-result-object v1

    .line 381
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 382
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    new-instance v3, Landroid/content/ComponentName;

    invoke-direct {v3, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 384
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    goto :goto_39

    .line 386
    :cond_2f
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    :goto_39
    if-nez v0, :cond_41

    .line 389
    const-string p1, "startPointingUI: launchIntent is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->ploge(Ljava/lang/String;)V

    return-void

    .line 392
    :cond_41
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startPointingUI: needFullScreenPointingUI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isDemoMode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isEmergency: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/PointingAppController;->plogd(Ljava/lang/String;)V

    .line 394
    const-string v1, "needFullScreen"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 395
    const-string v1, "isDemoMode"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 396
    const-string v1, "isEmergency"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 399
    :try_start_74
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mListenerForPointingUIRegistered:Z

    if-nez v1, :cond_87

    .line 400
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mActivityManager:Landroid/app/ActivityManager;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mUidImportanceListener:Lcom/android/internal/telephony/satellite/PointingAppController$UidImportanceListener;

    const/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    const/4 v1, 0x1

    .line 402
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mListenerForPointingUIRegistered:Z

    goto :goto_87

    :catch_85
    move-exception p1

    goto :goto_93

    .line 404
    :cond_87
    :goto_87
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastNeedFullScreenPointingUI:Z

    .line 405
    iput-boolean p2, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastIsDemoMode:Z

    .line 406
    iput-boolean p3, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mLastIsEmergency:Z

    .line 407
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_92
    .catch Landroid/content/ActivityNotFoundException; {:try_start_74 .. :try_end_92} :catch_85

    goto :goto_a7

    .line 409
    :goto_93
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "startPointingUI: Pointing UI app activity is not found, ex="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->ploge(Ljava/lang/String;)V

    :goto_a7
    return-void
.end method

.method public blacklist startSatelliteTransmissionUpdates(Landroid/os/Message;)V
    .registers 3
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 346
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mStartedSatelliteTransmissionUpdates:Z

    if-eqz v0, :cond_17

    .line 347
    const-string v0, "startSatelliteTransmissionUpdates: already started"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/PointingAppController;->plogd(Ljava/lang/String;)V

    .line 348
    new-instance p0, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;-><init>(I)V

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 350
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 353
    :cond_17
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->startSendingSatellitePointingInfo(Landroid/os/Message;)V

    const/4 p1, 0x1

    .line 354
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mStartedSatelliteTransmissionUpdates:Z

    return-void
.end method

.method public blacklist stopSatelliteTransmissionUpdates(Landroid/os/Message;)V
    .registers 3
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 363
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/PointingAppController;->setStartedSatelliteTransmissionUpdates(Z)V

    .line 364
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->stopSendingSatellitePointingInfo(Landroid/os/Message;)V

    return-void
.end method

.method public blacklist unregisterForSatelliteTransmissionUpdates(ILjava/util/function/Consumer;Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;",
            ")V"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 322
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;

    if-eqz v0, :cond_33

    .line 324
    invoke-virtual {v0, p3}, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;->removeListener(Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V

    .line 325
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;->hasListeners()Z

    move-result p3

    if-eqz p3, :cond_20

    const/4 p0, 0x0

    .line 326
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 329
    :cond_20
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p0

    .line 332
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->unregisterForSatellitePositionInfoChanged(Landroid/os/Handler;)V

    .line 333
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->unregisterForDatagramTransferStateChanged(Landroid/os/Handler;)V

    :cond_33
    return-void
.end method

.method public blacklist updateReceiveDatagramTransferState(IIII)V
    .registers 7

    .line 445
    new-instance v0, Lcom/android/internal/telephony/satellite/PointingAppController$DatagramTransferStateHandlerRequest;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p2, p3, p4}, Lcom/android/internal/telephony/satellite/PointingAppController$DatagramTransferStateHandlerRequest;-><init>(IIII)V

    .line 448
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 449
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;

    if-eqz p2, :cond_1d

    const/4 p0, 0x3

    .line 452
    invoke-virtual {p2, p0, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 455
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_31

    .line 457
    :cond_1d
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " SatelliteTransmissionUpdateHandler not found for subId: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->ploge(Ljava/lang/String;)V

    :goto_31
    return-void
.end method

.method public blacklist updateSendDatagramTransferState(IIIII)V
    .registers 7

    .line 427
    new-instance v0, Lcom/android/internal/telephony/satellite/PointingAppController$DatagramTransferStateHandlerRequest;

    invoke-direct {v0, p2, p3, p4, p5}, Lcom/android/internal/telephony/satellite/PointingAppController$DatagramTransferStateHandlerRequest;-><init>(IIII)V

    .line 429
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/PointingAppController;->mSatelliteTransmissionUpdateHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 430
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/satellite/PointingAppController$SatelliteTransmissionUpdateHandler;

    if-eqz p2, :cond_1c

    const/4 p0, 0x2

    .line 433
    invoke-virtual {p2, p0, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 436
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_30

    .line 438
    :cond_1c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "SatelliteTransmissionUpdateHandler not found for subId: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->ploge(Ljava/lang/String;)V

    :goto_30
    return-void
.end method
