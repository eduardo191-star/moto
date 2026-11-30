.class public Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
.super Ljava/lang/Object;
.source "SatelliteModemInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;,
        Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;
    }
.end annotation


# static fields
.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDatagramTransferStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDemoListener:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDemoSimulator:Lcom/android/internal/telephony/satellite/DemoSimulator;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation
.end field

.field private blacklist mIsBinding:Z

.field private blacklist mIsBound:Z

.field private blacklist mIsSatelliteServiceSupported:Z

.field private final blacklist mLock:Ljava/lang/Object;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mNtnSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPendingDatagramsRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mSatelliteCapabilitiesChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatelliteDatagramsReceivedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatelliteModemStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatellitePositionInfoChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatelliteProvisionStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mSatelliteServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mSatelliteSupportedStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mVendorListener:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mVendorSatellitePackageName:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$DChGqo6s3-LYVRE3AKvwbIPE8vg(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDatagramTransferStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDatagramTransferStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDemoListener(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDemoListener:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDemoSimulator(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/satellite/DemoSimulator;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDemoSimulator:Lcom/android/internal/telephony/satellite/DemoSimulator;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtnSignalStrengthChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mNtnSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPendingDatagramsRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPendingDatagramsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteCapabilitiesChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteCapabilitiesChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteController(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/satellite/SatelliteController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteDatagramsReceivedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteDatagramsReceivedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteModemStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteModemStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatellitePositionInfoChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatellitePositionInfoChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteProvisionStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteProvisionStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteService(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Landroid/telephony/satellite/stub/ISatellite;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteSupportedStateChangedRegistrants(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/RegistrantList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteSupportedStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmVendorListener(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mVendorListener:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsBinding(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsBound(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBound:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSatelliteService(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/telephony/satellite/stub/ISatellite;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdisconnectSatelliteService(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->disconnectSatelliteService()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mploge(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 13
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    .line 84
    const-string v0, ""

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mVendorSatellitePackageName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 87
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 89
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteProvisionStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 91
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatellitePositionInfoChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 93
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDatagramTransferStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 95
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteModemStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 97
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPendingDatagramsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 98
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteDatagramsReceivedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 100
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mNtnSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 102
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteCapabilitiesChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 104
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteSupportedStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 254
    invoke-direct {p0, p1, p4}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result p4

    if-eqz p4, :cond_61

    .line 255
    new-instance p4, Landroid/telephony/PersistentLogger;

    .line 256
    invoke-static {p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object v0

    invoke-direct {p4, v0}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object p4, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 258
    :cond_61
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mContext:Landroid/content/Context;

    .line 259
    invoke-static {p1, p2}, Lcom/android/internal/telephony/satellite/DemoSimulator;->make(Landroid/content/Context;Lcom/android/internal/telephony/satellite/SatelliteController;)Lcom/android/internal/telephony/satellite/DemoSimulator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDemoSimulator:Lcom/android/internal/telephony/satellite/DemoSimulator;

    .line 260
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;

    const/4 p4, 0x0

    invoke-direct {p1, p0, p4}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Z)V

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mVendorListener:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;

    .line 261
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;

    const/4 p4, 0x1

    invoke-direct {p1, p0, p4}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Z)V

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDemoListener:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteListener;

    .line 262
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getSatelliteServiceSupport()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsSatelliteServiceSupported:Z

    .line 263
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 264
    new-instance p1, Lcom/android/internal/telephony/ExponentialBackoff;

    new-instance v7, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;)V

    const-wide/16 v1, 0x7d0

    const-wide/32 v3, 0xfa00

    const/4 v5, 0x2

    move-object v0, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/ExponentialBackoff;-><init>(JJILandroid/os/Looper;Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    .line 280
    invoke-virtual {p1}, Lcom/android/internal/telephony/ExponentialBackoff;->start()V

    .line 281
    const-string p1, "Created SatelliteModemInterface. Attempting to bind to SatelliteService."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->plogd(Ljava/lang/String;)V

    .line 282
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->bindService()V

    return-void
.end method

.method private blacklist disconnectSatelliteService()V
    .registers 2

    const/4 v0, 0x0

    .line 360
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    return-void
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
    .registers 1

    .line 219
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    if-nez v0, :cond_9

    .line 220
    const-string v0, "SatelliteModemInterface was not yet initialized."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->loge(Ljava/lang/String;)V

    .line 222
    :cond_9
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    return-object v0
.end method

.method private blacklist getSatellitePackageName()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 295
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mVendorSatellitePackageName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 296
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mVendorSatellitePackageName:Ljava/lang/String;

    return-object p0

    .line 298
    :cond_b
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10402ab

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getSatelliteServiceSupport()Z
    .registers 1

    .line 303
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getSatellitePackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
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

    .line 1461
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 1465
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

.method private synthetic blacklist lambda$new$0()V
    .registers 3

    .line 266
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 267
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBound:Z

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    if-nez v1, :cond_12

    goto :goto_e

    :catchall_c
    move-exception p0

    goto :goto_2d

    :cond_e
    :goto_e
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    if-eqz v1, :cond_14

    .line 268
    :cond_12
    monitor-exit v0

    return-void

    .line 270
    :cond_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    .line 271
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;

    if-eqz v0, :cond_29

    .line 272
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 273
    :try_start_1d
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBound:Z

    .line 274
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    .line 275
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_26

    .line 276
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->unbindService()V

    goto :goto_29

    :catchall_26
    move-exception p0

    .line 275
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0

    .line 278
    :cond_29
    :goto_29
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->bindService()V

    return-void

    .line 270
    :goto_2d
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_c

    throw p0
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1456
    const-string v0, "SatelliteModemInterface"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Lcom/android/internal/telephony/satellite/SatelliteController;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
    .registers 5
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 235
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    if-nez v0, :cond_f

    .line 236
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    .line 237
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, p1, v1, p2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    .line 239
    :cond_f
    sget-object p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    return-object p0
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1473
    const-string v0, "SatelliteModemInterface"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1474
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 1475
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

    .line 1480
    const-string v0, "SatelliteModemInterface"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 1482
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method protected static blacklist sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V
    .registers 4
    .param p0    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    if-nez p2, :cond_4

    const/4 p2, 0x0

    goto :goto_a

    .line 1446
    :cond_4
    new-instance v0, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    invoke-direct {v0, p2}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;-><init>(I)V

    move-object p2, v0

    .line 1447
    :goto_a
    invoke-static {p0, p1, p2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1448
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method


# virtual methods
.method public blacklist abortSendingSatelliteDatagrams(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1378
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 1380
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$30;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$30;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2}, Landroid/telephony/satellite/stub/ISatellite;->abortSendingSatelliteDatagrams(Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception v0

    .line 1390
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "abortSendingSatelliteDatagrams: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1391
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 1395
    :cond_28
    const-string v0, "abortSendingSatelliteDatagrams: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1396
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method protected blacklist bindService()V
    .registers 7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 308
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 309
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    if-nez v1, :cond_c9

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBound:Z

    if-eqz v1, :cond_d

    goto/16 :goto_c9

    :cond_d
    const/4 v1, 0x1

    .line 310
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    .line 311
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_c7

    .line 312
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getSatellitePackageName()Ljava/lang/String;

    move-result-object v0

    .line 313
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_30

    .line 314
    const-string v0, "Unable to bind to the satellite service because the package is undefined."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    .line 317
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 318
    :try_start_24
    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    .line 319
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_2d

    .line 320
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {p0}, Lcom/android/internal/telephony/ExponentialBackoff;->stop()V

    return-void

    :catchall_2d
    move-exception p0

    .line 319
    :try_start_2e
    monitor-exit v2
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p0

    .line 323
    :cond_30
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.telephony.satellite.SatelliteService"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 324
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 326
    new-instance v4, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection-IA;)V

    iput-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;

    .line 327
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Binding to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->plogd(Ljava/lang/String;)V

    .line 329
    :try_start_56
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;

    invoke-virtual {v0, v2, v4, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 332
    const-string v0, "Successfully bound to the satellite service."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->plogd(Ljava/lang/String;)V

    goto :goto_c3

    :catch_66
    move-exception v0

    goto :goto_96

    .line 334
    :cond_68
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_6b} :catch_66

    .line 335
    :try_start_6b
    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    .line 336
    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_93

    .line 337
    :try_start_6e
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ExponentialBackoff;->notifyFailed()V

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error binding to the satellite service. Retrying in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    .line 339
    invoke-virtual {v1}, Lcom/android/internal/telephony/ExponentialBackoff;->getCurrentDelay()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 338
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_92} :catch_66

    goto :goto_c3

    :catchall_93
    move-exception v1

    .line 336
    :try_start_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_93

    :try_start_95
    throw v1
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_96} :catch_66

    .line 342
    :goto_96
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 343
    :try_start_99
    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    .line 344
    monitor-exit v1
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_c4

    .line 345
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {v1}, Lcom/android/internal/telephony/ExponentialBackoff;->notifyFailed()V

    .line 346
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception binding to the satellite service. Retrying in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    .line 347
    invoke-virtual {v2}, Lcom/android/internal/telephony/ExponentialBackoff;->getCurrentDelay()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms. Exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 346
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    :goto_c3
    return-void

    :catchall_c4
    move-exception p0

    .line 344
    :try_start_c5
    monitor-exit v1
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_c4

    throw p0

    :catchall_c7
    move-exception p0

    goto :goto_cb

    .line 309
    :cond_c9
    :goto_c9
    :try_start_c9
    monitor-exit v0

    return-void

    .line 311
    :goto_cb
    monitor-exit v0
    :try_end_cc
    .catchall {:try_start_c9 .. :try_end_cc} :catchall_c7

    throw p0
.end method

.method public blacklist deprovisionSatelliteService(Ljava/lang/String;Landroid/os/Message;)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 936
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 938
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$13;

    invoke-direct {v2, p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$13;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, p1, v2}, Landroid/telephony/satellite/stub/ISatellite;->deprovisionSatelliteService(Ljava/lang/String;Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception p1

    .line 948
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deprovisionSatelliteService: RemoteException "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 949
    invoke-static {p2, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 953
    :cond_28
    const-string p1, "deprovisionSatelliteService: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 954
    invoke-static {p2, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist enableCellularModemWhileSatelliteModeIsOn(ZLandroid/os/Message;)V
    .registers 6
    .param p2    # Landroid/os/Message;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 643
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    .line 645
    :try_start_5
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$2;

    invoke-direct {v0, p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$2;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    .line 658
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->isDemoModeEnabled()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 659
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDemoSimulator:Lcom/android/internal/telephony/satellite/DemoSimulator;

    invoke-virtual {v2, p1, v0}, Lcom/android/internal/telephony/satellite/DemoSimulator;->enableCellularModemWhileSatelliteModeIsOn(ZLandroid/telephony/IIntegerConsumer;)V

    goto :goto_47

    :catch_18
    move-exception p1

    goto :goto_20

    .line 662
    :cond_1a
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    invoke-interface {v2, p1, v0}, Landroid/telephony/satellite/stub/ISatellite;->enableCellularModemWhileSatelliteModeIsOn(ZLandroid/telephony/IIntegerConsumer;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_1f} :catch_18

    goto :goto_47

    .line 666
    :goto_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableCellularModemWhileSatelliteModeIsOn: RemoteException "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    if-eqz p2, :cond_47

    const/4 p0, 0x3

    .line 668
    invoke-static {p2, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_47

    .line 673
    :cond_3b
    const-string p1, "enableCellularModemWhileSatelliteModeIsOn: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    if-eqz p2, :cond_47

    const/16 p0, 0xa

    .line 675
    invoke-static {p2, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :cond_47
    :goto_47
    return-void
.end method

.method public blacklist getService()Landroid/telephony/satellite/stub/ISatellite;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 291
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    return-object p0
.end method

.method public blacklist isSatelliteServiceConnected()Z
    .registers 2

    .line 1407
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1408
    :try_start_3
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 1409
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public blacklist isSatelliteServiceSupported()Z
    .registers 1

    .line 1402
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsSatelliteServiceSupported:Z

    return p0
.end method

.method public blacklist pollPendingSatelliteDatagrams(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1006
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 1008
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$16;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$16;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2}, Landroid/telephony/satellite/stub/ISatellite;->pollPendingSatelliteDatagrams(Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception v0

    .line 1018
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pollPendingDatagrams: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1019
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 1023
    :cond_28
    const-string v0, "pollPendingDatagrams: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1024
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist provisionSatelliteService(Ljava/lang/String;[BLandroid/os/Message;)V
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 903
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 905
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$12;

    invoke-direct {v2, p0, p3}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$12;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, p1, p2, v2}, Landroid/telephony/satellite/stub/ISatellite;->provisionSatelliteService(Ljava/lang/String;[BLandroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception p1

    .line 916
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "provisionSatelliteService: RemoteException "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 917
    invoke-static {p3, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 921
    :cond_28
    const-string p1, "provisionSatelliteService: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 922
    invoke-static {p3, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist registerForDatagramTransferStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 456
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDatagramTransferStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForNtnSignalStrengthChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 539
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mNtnSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForPendingDatagrams(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 497
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPendingDatagramsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForSatelliteCapabilitiesChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 560
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteCapabilitiesChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForSatelliteDatagramsReceived(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 518
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteDatagramsReceivedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForSatelliteModemStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 477
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteModemStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForSatellitePositionInfoChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 435
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatellitePositionInfoChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForSatelliteProvisionStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 414
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteProvisionStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist registerForSatelliteSupportedStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 581
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteSupportedStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist requestIsSatelliteEnabled(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 722
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 724
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$4;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$4;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$5;

    invoke-direct {v3, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$5;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestIsSatelliteEnabled(Landroid/telephony/IIntegerConsumer;Landroid/telephony/IBooleanConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception v0

    .line 744
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestIsSatelliteEnabled: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 745
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 749
    :cond_2d
    const-string v0, "requestIsSatelliteEnabled: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 750
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist requestIsSatelliteEnabledForCarrier(ILandroid/os/Message;)V
    .registers 7
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1236
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 1238
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$24;

    invoke-direct {v2, p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$24;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$25;

    invoke-direct {v3, p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$25;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, p1, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestIsSatelliteEnabledForCarrier(ILandroid/telephony/IIntegerConsumer;Landroid/telephony/IBooleanConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception p1

    .line 1261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestIsSatelliteEnabledForCarrier: RemoteException "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1262
    invoke-static {p2, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 1266
    :cond_2d
    const-string p1, "requestIsSatelliteEnabledForCarrier: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1267
    invoke-static {p2, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist requestIsSatelliteProvisioned(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 965
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 967
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$14;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$14;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$15;

    invoke-direct {v3, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$15;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestIsSatelliteProvisioned(Landroid/telephony/IIntegerConsumer;Landroid/telephony/IBooleanConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception v0

    .line 987
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestIsSatelliteProvisioned: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 988
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 992
    :cond_2d
    const-string v0, "requestIsSatelliteProvisioned: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 993
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist requestIsSatelliteSupported(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 761
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 763
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$6;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$6;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$7;

    invoke-direct {v3, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$7;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestIsSatelliteSupported(Landroid/telephony/IIntegerConsumer;Landroid/telephony/IBooleanConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception v0

    .line 780
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestIsSatelliteSupported: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 781
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 785
    :cond_2d
    const-string v0, "requestIsSatelliteSupported: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 786
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist requestNtnSignalStrength(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1278
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 1280
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$26;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$26;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$27;

    invoke-direct {v3, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$27;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestSignalStrength(Landroid/telephony/IIntegerConsumer;Landroid/telephony/satellite/stub/INtnSignalStrengthConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception v0

    .line 1302
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestNtnSignalStrength: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1303
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 1307
    :cond_2d
    const-string v0, "requestNtnSignalStrength: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1308
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist requestSatelliteCapabilities(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 797
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 799
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$8;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$8;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$9;

    invoke-direct {v3, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$9;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestSatelliteCapabilities(Landroid/telephony/IIntegerConsumer;Landroid/telephony/satellite/stub/ISatelliteCapabilitiesConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception v0

    .line 819
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestSatelliteCapabilities: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 820
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 824
    :cond_2d
    const-string v0, "requestSatelliteCapabilities: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 825
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist requestSatelliteEnabled(ZZZLandroid/os/Message;)V
    .registers 8
    .param p4    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 692
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 694
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$3;

    invoke-direct {v2, p0, p4}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$3;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, p1, p2, p3, v2}, Landroid/telephony/satellite/stub/ISatellite;->requestSatelliteEnabled(ZZZLandroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception p1

    .line 705
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setSatelliteEnabled: RemoteException "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 706
    invoke-static {p4, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 710
    :cond_28
    const-string p1, "setSatelliteEnabled: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 711
    invoke-static {p4, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist requestSatelliteListeningEnabled(ZILandroid/os/Message;)V
    .registers 7
    .param p3    # Landroid/os/Message;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 604
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    .line 606
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$1;

    invoke-direct {v2, p0, p3}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$1;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, p1, p2, v2}, Landroid/telephony/satellite/stub/ISatellite;->requestSatelliteListeningEnabled(ZILandroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_36

    :catch_e
    move-exception p1

    .line 620
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "requestSatelliteListeningEnabled: RemoteException "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    if-eqz p3, :cond_36

    const/4 p0, 0x3

    .line 622
    invoke-static {p3, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_36

    .line 627
    :cond_2a
    const-string p1, "requestSatelliteListeningEnabled: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    if-eqz p3, :cond_36

    const/16 p0, 0xa

    .line 629
    invoke-static {p3, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :cond_36
    :goto_36
    return-void
.end method

.method public blacklist requestSatelliteModemState(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1073
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 1075
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$18;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$18;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$19;

    invoke-direct {v3, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$19;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestSatelliteModemState(Landroid/telephony/IIntegerConsumer;Landroid/telephony/IIntegerConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception v0

    .line 1094
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestSatelliteModemState: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1095
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 1099
    :cond_2d
    const-string v0, "requestSatelliteModemState: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1100
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist requestSetSatelliteEnabledForCarrier(IZLandroid/os/Message;)V
    .registers 7
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Z
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1203
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 1205
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$23;

    invoke-direct {v2, p0, p3}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$23;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, p1, p2, v2}, Landroid/telephony/satellite/stub/ISatellite;->setSatelliteEnabledForCarrier(IZLandroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception p1

    .line 1216
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "requestSetSatelliteEnabledForCarrier: RemoteException "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1217
    invoke-static {p3, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 1221
    :cond_28
    const-string p1, "requestSetSatelliteEnabledForCarrier: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xb

    .line 1222
    invoke-static {p3, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist requestTimeForNextSatelliteVisibility(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1113
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 1115
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$20;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$20;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$21;

    invoke-direct {v3, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$21;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2, v3}, Landroid/telephony/satellite/stub/ISatellite;->requestTimeForNextSatelliteVisibility(Landroid/telephony/IIntegerConsumer;Landroid/telephony/IIntegerConsumer;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_37

    :catch_13
    move-exception v0

    .line 1137
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestTimeForNextSatelliteVisibility: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1138
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_37

    .line 1142
    :cond_2d
    const-string v0, "requestTimeForNextSatelliteVisibility: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1143
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_37
    return-void
.end method

.method public blacklist sendSatelliteDatagram(Landroid/telephony/satellite/SatelliteDatagram;ZZLandroid/os/Message;)V
    .registers 7
    .param p1    # Landroid/telephony/satellite/SatelliteDatagram;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1040
    iget-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v0, 0x0

    if-eqz p3, :cond_2c

    .line 1043
    :try_start_5
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->toSatelliteDatagram(Landroid/telephony/satellite/SatelliteDatagram;)Landroid/telephony/satellite/stub/SatelliteDatagram;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$17;

    invoke-direct {v1, p0, p4}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$17;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    .line 1042
    invoke-interface {p3, p1, p2, v1}, Landroid/telephony/satellite/stub/ISatellite;->sendSatelliteDatagram(Landroid/telephony/satellite/stub/SatelliteDatagram;ZLandroid/telephony/IIntegerConsumer;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_11} :catch_12

    goto :goto_36

    :catch_12
    move-exception p1

    .line 1054
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "sendDatagram: RemoteException "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1055
    invoke-static {p4, v0, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_36

    .line 1059
    :cond_2c
    const-string p1, "sendDatagram: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1060
    invoke-static {p4, v0, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_36
    return-void
.end method

.method public blacklist setSatellitePlmn(ILjava/util/List;Ljava/util/List;Landroid/os/Message;)V
    .registers 8
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 1168
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 1170
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$22;

    invoke-direct {v2, p0, p4}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$22;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, p1, p2, p3, v2}, Landroid/telephony/satellite/stub/ISatellite;->setSatellitePlmn(ILjava/util/List;Ljava/util/List;Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception p1

    .line 1181
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setSatellitePlmn: RemoteException "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1182
    invoke-static {p4, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 1186
    :cond_28
    const-string p1, "setSatellitePlmn: Satellite service is unavailable."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1187
    invoke-static {p4, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist setSatelliteServicePackageName(Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 1421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSatelliteServicePackageName: config_satellite_service_package is updated, new packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->plogd(Ljava/lang/String;)V

    .line 1423
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ExponentialBackoff;->stop()V

    .line 1424
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;

    if-eqz v0, :cond_2d

    .line 1425
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1426
    :try_start_21
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBound:Z

    .line 1427
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsBinding:Z

    .line 1428
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_21 .. :try_end_26} :catchall_2a

    .line 1429
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->unbindService()V

    goto :goto_2d

    :catchall_2a
    move-exception p0

    .line 1428
    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p0

    :cond_2d
    :goto_2d
    if-eqz p1, :cond_3b

    .line 1432
    const-string v0, "null"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    goto :goto_3b

    .line 1435
    :cond_38
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mVendorSatellitePackageName:Ljava/lang/String;

    goto :goto_3f

    .line 1433
    :cond_3b
    :goto_3b
    const-string p1, ""

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mVendorSatellitePackageName:Ljava/lang/String;

    .line 1437
    :goto_3f
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getSatelliteServiceSupport()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mIsSatelliteServiceSupported:Z

    .line 1438
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->bindService()V

    .line 1439
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {p0}, Lcom/android/internal/telephony/ExponentialBackoff;->start()V

    return-void
.end method

.method public blacklist startSendingNtnSignalStrength(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1320
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 1322
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$28;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$28;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2}, Landroid/telephony/satellite/stub/ISatellite;->startSendingNtnSignalStrength(Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception v0

    .line 1332
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startSendingNtnSignalStrength: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1333
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 1337
    :cond_28
    const-string v0, "startSendingNtnSignalStrength: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1338
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist startSendingSatellitePointingInfo(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 838
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 840
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$10;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$10;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2}, Landroid/telephony/satellite/stub/ISatellite;->startSendingSatellitePointingInfo(Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception v0

    .line 850
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startSendingSatellitePointingInfo: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 851
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 855
    :cond_28
    const-string v0, "startSendingSatellitePointingInfo: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 856
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist stopSendingNtnSignalStrength(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1349
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 1351
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$29;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$29;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2}, Landroid/telephony/satellite/stub/ISatellite;->stopSendingNtnSignalStrength(Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception v0

    .line 1361
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stopSendingNtnSignalStrength: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 1362
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 1366
    :cond_28
    const-string v0, "stopSendingNtnSignalStrength: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 1367
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method public blacklist stopSendingSatellitePointingInfo(Landroid/os/Message;)V
    .registers 6
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 868
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteService:Landroid/telephony/satellite/stub/ISatellite;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 870
    :try_start_5
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$11;

    invoke-direct {v2, p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface$11;-><init>(Lcom/android/internal/telephony/satellite/SatelliteModemInterface;Landroid/os/Message;)V

    invoke-interface {v0, v2}, Landroid/telephony/satellite/stub/ISatellite;->stopSendingSatellitePointingInfo(Landroid/telephony/IIntegerConsumer;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_32

    :catch_e
    move-exception v0

    .line 880
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stopSendingSatellitePointingInfo: RemoteException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 881
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    goto :goto_32

    .line 885
    :cond_28
    const-string v0, "stopSendingSatellitePointingInfo: Satellite service is unavailable."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->ploge(Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 886
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendMessageWithResult(Landroid/os/Message;Ljava/lang/Object;I)V

    :goto_32
    return-void
.end method

.method protected blacklist unbindService()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 353
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->disconnectSatelliteService()V

    .line 354
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 355
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteModemInterface$SatelliteServiceConnection;

    return-void
.end method

.method public blacklist unregisterForDatagramTransferStateChanged(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 465
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mDatagramTransferStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForNtnSignalStrengthChanged(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 548
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mNtnSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForPendingDatagrams(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 506
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mPendingDatagramsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForSatelliteCapabilitiesChanged(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 569
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteCapabilitiesChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForSatelliteDatagramsReceived(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 527
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteDatagramsReceivedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForSatelliteModemStateChanged(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 486
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteModemStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForSatellitePositionInfoChanged(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 444
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatellitePositionInfoChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForSatelliteProvisionStateChanged(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 423
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteProvisionStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForSatelliteSupportedStateChanged(Landroid/os/Handler;)V
    .registers 2
    .param p1    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 590
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->mSatelliteSupportedStateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method
