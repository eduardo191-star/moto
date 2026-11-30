.class public Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;
.super Ljava/lang/Object;
.source "MultinetworkPolicyTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;,
        Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;,
        Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;,
        Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "MultinetworkPolicyTracker"


# instance fields
.field private mActiveSubId:I

.field private mActivelyPreferBadWifi:Z

.field private volatile mAvoidBadWifi:Z

.field private final mAvoidBadWifiCallback:Ljava/lang/Runnable;

.field private final mAvoidBadWifiSource:I

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mCarrierConfigChangeListener:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;

.field private final mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

.field private final mExecutor:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;

.field private final mHandler:Landroid/os/Handler;

.field private volatile mMeteredMultipathPreference:I

.field private final mResolver:Landroid/content/ContentResolver;

.field private final mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

.field private final mSettingObserver:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;

.field private final mSettingsUris:Ljava/util/List;

.field private mTelephonyCallback:Landroid/telephony/TelephonyCallback;

.field private volatile mTestAllowBadWifiUntilMs:J


# direct methods
.method public static synthetic $r8$lambda$6GGiqzwUDURiyY73Me7VURU0lCA(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->lambda$start$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$J0VRLehDEkrp7-t64KUK3GLlVmY(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->lambda$start$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$WSW1vO9WABMnTtf67DH5gv898lk(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluateInternal()V

    return-void
.end method

.method public static synthetic $r8$lambda$ou_r9AMceO2SBdEAInZYOxWjFxA(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->lambda$start$2(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)Landroid/telephony/TelephonyCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mTelephonyCallback:Landroid/telephony/TelephonyCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;Landroid/telephony/TelephonyCallback;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mTelephonyCallback:Landroid/telephony/TelephonyCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$mreevaluateInternal(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluateInternal()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mregisterTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;ILandroid/telephony/TelephonyCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->registerTelephonyCallback(ILandroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterTelephonyCallback(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;ILandroid/telephony/TelephonyCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->unregisterTelephonyCallback(ILandroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 5

    .line 280
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;)V
    .registers 8

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 128
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifi:Z

    const/4 v1, -0x1

    .line 130
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    const-wide/16 v1, 0x0

    .line 131
    iput-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mTestAllowBadWifiUntilMs:J

    .line 285
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mContext:Landroid/content/Context;

    .line 286
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 287
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mHandler:Landroid/os/Handler;

    .line 288
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;

    invoke-direct {v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mExecutor:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;

    .line 289
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifiCallback:Ljava/lang/Runnable;

    .line 290
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    const/4 p2, 0x3

    .line 291
    new-array p2, p2, [Landroid/net/Uri;

    const-string p3, "network_avoid_bad_wifi"

    .line 292
    invoke-static {p3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    const/4 v1, 0x0

    aput-object p3, p2, v1

    const-string p3, "network_carrier_aware_avoid_bad_wifi"

    .line 293
    invoke-static {p3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    aput-object p3, p2, v0

    const-string p3, "network_metered_multipath_preference"

    .line 294
    invoke-static {p3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    const/4 v2, 0x2

    aput-object p3, p2, v2

    .line 291
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mSettingsUris:Ljava/util/List;

    .line 295
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResolver:Landroid/content/ContentResolver;

    .line 296
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mSettingObserver:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;

    .line 297
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$1;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 304
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;->getAvoidBadWifiFromCarrierConfigFeature()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_83

    .line 305
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifiSource:I

    .line 307
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const-string p4, "android.hardware.telephony.subscription"

    invoke-virtual {p2, p4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_78

    .line 308
    const-class p2, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    goto :goto_79

    :cond_78
    move-object p1, p3

    .line 309
    :goto_79
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 310
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;

    invoke-direct {p1, p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker-IA;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mCarrierConfigChangeListener:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;

    return-void

    .line 312
    :cond_83
    iput v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifiSource:I

    .line 313
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 314
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mCarrierConfigChangeListener:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;

    .line 315
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->updateAvoidBadWifi()Z

    .line 316
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->updateMeteredMultipathPreference()V

    return-void
.end method

.method private synthetic lambda$start$0()V
    .registers 3

    .line 337
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$ActiveDataSubscriptionIdListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mTelephonyCallback:Landroid/telephony/TelephonyCallback;

    .line 338
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->registerTelephonyCallback(ILandroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method private synthetic lambda$start$1()V
    .registers 1

    .line 347
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluateInternal()V

    return-void
.end method

.method private synthetic lambda$start$2(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 350
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluateInternal()V

    return-void
.end method

.method private reevaluateInternal()V
    .registers 2

    .line 495
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->updateAvoidBadWifi()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifiCallback:Ljava/lang/Runnable;

    if-eqz v0, :cond_d

    .line 496
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 498
    :cond_d
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->updateMeteredMultipathPreference()V

    return-void
.end method

.method private registerTelephonyCallback(ILandroid/telephony/TelephonyCallback;)V
    .registers 7

    .line 204
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_d

    goto :goto_13

    .line 208
    :cond_d
    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    if-nez v0, :cond_14

    :goto_13
    return-void

    .line 212
    :cond_14
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "registerTelephonyCallback for subId:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mExecutor:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;

    invoke-virtual {v0, p0, p2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method private unregisterTelephonyCallback(ILandroid/telephony/TelephonyCallback;)V
    .registers 6

    .line 189
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mContext:Landroid/content/Context;

    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    if-nez p0, :cond_d

    goto :goto_13

    .line 193
    :cond_d
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    if-nez p0, :cond_14

    :goto_13
    return-void

    .line 197
    :cond_14
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unregisterTelephonyCallback for subId:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    invoke-virtual {p0, p2}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    return-void
.end method


# virtual methods
.method public configActivelyPrefersBadWifi()Z
    .registers 4

    .line 406
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 412
    :cond_8
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    invoke-virtual {v0, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;->getResourcesForActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;I)Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0003

    .line 413
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-eqz p0, :cond_1c

    return v1

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method public configMeteredMultipathPreference()I
    .registers 3

    .line 551
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    invoke-virtual {v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;->getResourcesForActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;I)Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0007

    .line 552
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public configRestrictsAvoidBadWifi()Z
    .registers 7

    .line 384
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mTestAllowBadWifiUntilMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-lez v0, :cond_14

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mTestAllowBadWifiUntilMs:J

    .line 385
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_14

    return v1

    .line 390
    :cond_14
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    invoke-virtual {v0, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;->getResourcesForActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;I)Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0006

    .line 391
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-nez p0, :cond_28

    return v1

    :cond_28
    const/4 p0, 0x0

    return p0
.end method

.method public deviceConfigActivelyPreferBadWifi()Ljava/lang/Boolean;
    .registers 2

    .line 452
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 453
    :cond_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;->getConfigActivelyPreferBadWifi()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x1

    if-eq p0, v0, :cond_17

    const/4 p0, 0x0

    return-object p0

    .line 455
    :cond_17
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 457
    :cond_1a
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method public getActivelyPreferBadWifi()Z
    .registers 1

    .line 372
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActivelyPreferBadWifi:Z

    return p0
.end method

.method public getAvoidBadWifi()Z
    .registers 1

    .line 368
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifi:Z

    return p0
.end method

.method public getMeteredMultipathPreference()I
    .registers 1

    .line 377
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mMeteredMultipathPreference:I

    return p0
.end method

.method public readAvoidBadWifiFromSettings()Ljava/lang/String;
    .registers 2

    .line 437
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResolver:Landroid/content/ContentResolver;

    const-string v0, "network_avoid_bad_wifi"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public reevaluate()V
    .registers 3

    .line 465
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public reevaluateSettingsChange(Landroid/net/Uri;)V
    .registers 5

    .line 481
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mSettingsUris:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 482
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 483
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluate()V

    return-void

    .line 488
    :cond_24
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected settings observation: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setTestAllowBadWifiUntil(J)V
    .registers 6

    .line 421
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setTestAllowBadWifiUntil: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mTestAllowBadWifiUntilMs:J

    .line 423
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluateInternal()V

    return-void
.end method

.method public shouldNotifyWifiUnvalidated()Z
    .registers 2

    .line 430
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->configRestrictsAvoidBadWifi()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->readAvoidBadWifiFromSettings()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public start()V
    .registers 6

    .line 323
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mSettingsUris:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 324
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResolver:Landroid/content/ContentResolver;

    iget v3, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifiSource:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v4, 0x0

    :goto_1b
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mSettingObserver:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$SettingObserver;

    invoke-virtual {v2, v1, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    goto :goto_6

    .line 331
    :cond_21
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 332
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 333
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x0

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 336
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 341
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v0, :cond_55

    .line 342
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mExecutor:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mCarrierConfigChangeListener:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$CarrierConfigChangeListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 347
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_61

    .line 349
    :cond_55
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mExecutor:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$HandlerExecutor;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;->addOnDevicePropertiesChangedListener(Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 353
    :goto_61
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->reevaluate()V

    return-void
.end method

.method public updateAvoidBadWifi()Z
    .registers 7

    .line 521
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifi:Z

    .line 522
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifiSource:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_34

    if-eq v1, v3, :cond_20

    .line 542
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected avoid bad Wi-Fi source: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifiSource:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 527
    :cond_20
    iput-boolean v3, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActivelyPreferBadWifi:Z

    .line 528
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mContext:Landroid/content/Context;

    iget v5, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActiveSubId:I

    invoke-virtual {v1, v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;->getAvoidBadWifi(Landroid/content/Context;I)Z

    move-result v1

    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifi:Z

    .line 529
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifi:Z

    if-eq p0, v0, :cond_33

    return v3

    :cond_33
    return v2

    .line 531
    :cond_34
    const-string v1, "1"

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->readAvoidBadWifiFromSettings()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_49

    .line 532
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->configRestrictsAvoidBadWifi()Z

    move-result v1

    if-nez v1, :cond_47

    goto :goto_49

    :cond_47
    move v1, v2

    goto :goto_4a

    :cond_49
    :goto_49
    move v1, v3

    :goto_4a
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifi:Z

    .line 533
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActivelyPreferBadWifi:Z

    .line 534
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->deviceConfigActivelyPreferBadWifi()Ljava/lang/Boolean;

    move-result-object v4

    if-nez v4, :cond_5b

    .line 536
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->configActivelyPrefersBadWifi()Z

    move-result v4

    iput-boolean v4, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActivelyPreferBadWifi:Z

    goto :goto_61

    .line 538
    :cond_5b
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    iput-boolean v4, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActivelyPreferBadWifi:Z

    .line 540
    :goto_61
    iget-boolean v4, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mAvoidBadWifi:Z

    if-ne v4, v0, :cond_6b

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mActivelyPreferBadWifi:Z

    if-eq p0, v1, :cond_6a

    goto :goto_6b

    :cond_6a
    return v2

    :cond_6b
    :goto_6b
    return v3
.end method

.method public updateMeteredMultipathPreference()V
    .registers 3

    .line 556
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mResolver:Landroid/content/ContentResolver;

    const-string v1, "network_metered_multipath_preference"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 558
    :try_start_8
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mMeteredMultipathPreference:I
    :try_end_e
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_e} :catch_f

    return-void

    .line 560
    :catch_f
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->configMeteredMultipathPreference()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->mMeteredMultipathPreference:I

    return-void
.end method
