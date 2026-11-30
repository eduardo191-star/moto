.class public Landroid/net/connectivity/com/android/server/vcn/Vcn;
.super Landroid/os/Handler;
.source "Vcn.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;,
        Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;,
        Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;,
        Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnMobileDataContentObserver;,
        Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnUserMobileDataStateListener;,
        Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallbackImpl;,
        Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;
    }
.end annotation


# static fields
.field private static final CAPS_REQUIRING_MOBILE_DATA:Ljava/util/List;

.field private static final TAG:Ljava/lang/String; = "Vcn"


# instance fields
.field private mConfig:Landroid/net/vcn/VcnConfig;

.field private final mContentResolver:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;

.field private volatile mCurrentStatus:I

.field private final mDeps:Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;

.field private mIsMobileDataEnabled:Z

.field private mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

.field private final mMobileDataSettingsObserver:Landroid/database/ContentObserver;

.field private final mMobileDataStateListeners:Ljava/util/Map;

.field private final mRequestListener:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;

.field private final mSubscriptionGroup:Landroid/os/ParcelUuid;

.field private final mVcnCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;

.field private final mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

.field private final mVcnGatewayConnections:Ljava/util/Map;


# direct methods
.method static bridge synthetic -$$Nest$fgetmVcnCallback(Landroid/net/connectivity/com/android/server/vcn/Vcn;)Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0xc

    .line 87
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->CAPS_REQUIRING_MOBILE_DATA:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;)V
    .registers 13

    .line 208
    new-instance v6, Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;

    invoke-direct {v6}, Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/vcn/Vcn;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;)V
    .registers 9

    .line 221
    const-string v0, "Missing vcnContext"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 161
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mMobileDataStateListeners:Ljava/util/Map;

    .line 183
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    const/4 v0, 0x2

    .line 198
    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    const/4 v0, 0x0

    .line 200
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    .line 222
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 223
    const-string v0, "Missing subscriptionGroup"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p2

    check-cast v0, Landroid/os/ParcelUuid;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 224
    const-string p2, "Missing vcnCallback"

    invoke-static {p5, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p5, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;

    iput-object p5, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;

    .line 225
    const-string p2, "Missing deps"

    invoke-static {p6, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p6, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mDeps:Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;

    .line 226
    new-instance p2, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;

    const/4 p5, 0x0

    invoke-direct {p2, p0, p5}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;-><init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;Landroid/net/connectivity/com/android/server/vcn/Vcn-IA;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mRequestListener:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;

    .line 227
    invoke-virtual {p6, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;->newVcnContentResolver(Landroid/net/connectivity/com/android/server/vcn/VcnContext;)Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;

    move-result-object p6

    iput-object p6, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mContentResolver:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;

    .line 228
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnMobileDataContentObserver;

    invoke-direct {v0, p0, p0, p5}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnMobileDataContentObserver;-><init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/vcn/Vcn-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mMobileDataSettingsObserver:Landroid/database/ContentObserver;

    .line 231
    const-string p5, "mobile_data"

    invoke-static {p5}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p5

    const/4 v1, 0x1

    .line 232
    invoke-virtual {p6, p5, v1, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 235
    const-string p5, "Missing config"

    invoke-static {p3, p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p5, p3

    check-cast p5, Landroid/net/vcn/VcnConfig;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mConfig:Landroid/net/vcn/VcnConfig;

    .line 236
    const-string p3, "Missing snapshot"

    invoke-static {p4, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 239
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getMobileDataStatus()Z

    move-result p3

    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    .line 242
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->updateMobileDataStateListeners()V

    .line 245
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getVcnNetworkProvider()Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->registerListener(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V

    return-void
.end method

.method private getExposedCapabilitiesForMobileDataState(Landroid/net/vcn/VcnGatewayConnectionConfig;)Ljava/util/Set;
    .registers 2

    .line 457
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    if-eqz p0, :cond_9

    .line 458
    invoke-virtual {p1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getAllExposedCapabilities()Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 461
    :cond_9
    new-instance p0, Landroid/util/ArraySet;

    .line 462
    invoke-virtual {p1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getAllExposedCapabilities()Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 463
    sget-object p1, Landroid/net/connectivity/com/android/server/vcn/Vcn;->CAPS_REQUIRING_MOBILE_DATA:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method private getLogPrefix()Ljava/lang/String;
    .registers 3

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 584
    invoke-static {v1}, Landroid/net/vcn/util/LogUtils;->getHashedSubscriptionGroup(Landroid/os/ParcelUuid;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 586
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getMobileDataStatus()Z
    .registers 3

    .line 553
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 554
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getTelephonyManagerForSubid(I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->isDataEnabled()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_28
    const/4 p0, 0x0

    return p0
.end method

.method static getNetworkScore()Landroid/net/NetworkScore;
    .registers 2

    .line 677
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    const/16 v1, 0x34

    .line 678
    invoke-virtual {v0, v1}, Landroid/net/NetworkScore$Builder;->setLegacyInt(I)Landroid/net/NetworkScore$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 679
    invoke-virtual {v0, v1}, Landroid/net/NetworkScore$Builder;->setTransportPrimary(Z)Landroid/net/NetworkScore$Builder;

    move-result-object v0

    .line 680
    invoke-virtual {v0, v1}, Landroid/net/NetworkScore$Builder;->setVcn(Z)Landroid/net/NetworkScore$Builder;

    move-result-object v0

    .line 681
    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v0

    return-object v0
.end method

.method private getTelephonyManager()Landroid/telephony/TelephonyManager;
    .registers 2

    .line 575
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    return-object p0
.end method

.method private getTelephonyManagerForSubid(I)Landroid/telephony/TelephonyManager;
    .registers 2

    .line 579
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    return-object p0
.end method

.method private handleConfigUpdated(Landroid/net/vcn/VcnConfig;)V
    .registers 5

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Config updated: old = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mConfig:Landroid/net/vcn/VcnConfig;

    invoke-virtual {v1}, Landroid/net/vcn/VcnConfig;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "; new = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/vcn/VcnConfig;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logDbg(Ljava/lang/String;)V

    .line 338
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mConfig:Landroid/net/vcn/VcnConfig;

    .line 343
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2f
    :goto_2f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_74

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 344
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 345
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    .line 349
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mConfig:Landroid/net/vcn/VcnConfig;

    invoke-virtual {v2}, Landroid/net/vcn/VcnConfig;->getGatewayConnectionConfigs()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    if-nez v0, :cond_5b

    .line 351
    const-string v0, "Found gatewayConnectionConfig without GatewayConnection"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logWtf(Ljava/lang/String;)V

    goto :goto_2f

    .line 353
    :cond_5b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Config updated, restarting gateway "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 355
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 353
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logInfo(Ljava/lang/String;)V

    .line 356
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->teardownAsynchronously()V

    goto :goto_2f

    .line 363
    :cond_74
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getVcnNetworkProvider()Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mRequestListener:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->resendAllRequests(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V

    return-void
.end method

.method private handleGatewayConnectionQuit(Landroid/net/vcn/VcnGatewayConnectionConfig;)V
    .registers 4

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VcnGatewayConnection quit: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logInfo(Ljava/lang/String;)V

    .line 470
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 475
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getVcnNetworkProvider()Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mRequestListener:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->resendAllRequests(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V

    return-void
.end method

.method private handleMobileDataToggled()V
    .registers 5

    .line 520
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    .line 521
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getMobileDataStatus()Z

    move-result v1

    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    if-eq v0, v1, :cond_70

    .line 528
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 529
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 530
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    .line 533
    invoke-virtual {v2}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getAllExposedCapabilities()Ljava/util/Set;

    move-result-object v2

    const/16 v3, 0xc

    .line 534
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_47

    const/4 v3, 0x2

    .line 535
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    :cond_47
    if-nez v1, :cond_4f

    .line 537
    const-string v1, "Found gatewayConnectionConfig without GatewayConnection"

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logWtf(Ljava/lang/String;)V

    goto :goto_14

    .line 540
    :cond_4f
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->teardownAsynchronously()V

    goto :goto_14

    .line 546
    :cond_53
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getVcnNetworkProvider()Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mRequestListener:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->resendAllRequests(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V

    .line 548
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    if-eqz v0, :cond_65

    const-string v0, "enabled"

    goto :goto_67

    :cond_65
    const-string v0, "disabled"

    :goto_67
    const-string v1, "Mobile data "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logInfo(Ljava/lang/String;)V

    :cond_70
    return-void
.end method

.method private handleNetworkRequested(Landroid/net/NetworkRequest;)V
    .registers 11

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received request "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logVdbg(Ljava/lang/String;)V

    .line 410
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 411
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->isRequestSatisfiedByGatewayConnectionConfig(Landroid/net/NetworkRequest;Landroid/net/vcn/VcnGatewayConnectionConfig;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Request already satisfied by existing VcnGatewayConnection: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logVdbg(Ljava/lang/String;)V

    return-void

    .line 420
    :cond_3f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mConfig:Landroid/net/vcn/VcnConfig;

    invoke-virtual {v0}, Landroid/net/vcn/VcnConfig;->getGatewayConnectionConfigs()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_49
    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 421
    invoke-direct {p0, p1, v6}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->isRequestSatisfiedByGatewayConnectionConfig(Landroid/net/NetworkRequest;Landroid/net/vcn/VcnGatewayConnectionConfig;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 422
    invoke-direct {p0, v6}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getExposedCapabilitiesForMobileDataState(Landroid/net/vcn/VcnGatewayConnectionConfig;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_67

    goto :goto_49

    .line 430
    :cond_67
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 431
    const-string p1, "Attempted to bring up VcnGatewayConnection for config with existing VcnGatewayConnection"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logWtf(Ljava/lang/String;)V

    return-void

    .line 437
    :cond_75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bringing up new VcnGatewayConnection for request "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logInfo(Ljava/lang/String;)V

    .line 438
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mDeps:Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    new-instance v7, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallbackImpl;

    invoke-direct {v7, p0, v6}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallbackImpl;-><init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;Landroid/net/vcn/VcnGatewayConnectionConfig;)V

    iget-boolean v8, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    .line 439
    invoke-virtual/range {v2 .. v8}, Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;->newVcnGatewayConnection(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;Z)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    move-result-object p1

    .line 446
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {p0, v6, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 452
    :cond_9f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Request could not be fulfilled by VCN: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logVdbg(Ljava/lang/String;)V

    return-void
.end method

.method private handleSafeModeStatusChanged()V
    .registers 5

    .line 384
    const-string v0, "VcnGatewayConnection safe mode status changed"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logVdbg(Ljava/lang/String;)V

    .line 388
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    .line 389
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->isInSafeMode()Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    .line 395
    :goto_24
    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    const/4 v2, 0x3

    if-eqz v0, :cond_2b

    move v3, v2

    goto :goto_2c

    :cond_2b
    const/4 v3, 0x2

    .line 397
    :goto_2c
    iput v3, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    .line 398
    iget v3, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    if-eq v1, v3, :cond_49

    .line 399
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;

    invoke-interface {v1, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;->onSafeModeStatusChanged(Z)V

    .line 402
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    if-ne v0, v2, :cond_3e

    const-string v0, "entered"

    goto :goto_40

    :cond_3e
    const-string v0, "exited"

    :goto_40
    const-string v1, "Safe mode "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 400
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logInfo(Ljava/lang/String;)V

    :cond_49
    return-void
.end method

.method private handleSubscriptionsChanged(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 4

    .line 479
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 481
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    .line 482
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->updateSubscriptionSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    goto :goto_c

    .line 485
    :cond_1e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->updateMobileDataStateListeners()V

    .line 489
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleMobileDataToggled()V

    return-void
.end method

.method private handleTeardown()V
    .registers 4

    .line 367
    const-string v0, "Tearing down"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logDbg(Ljava/lang/String;)V

    .line 368
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getVcnNetworkProvider()Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mRequestListener:Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnNetworkRequestListener;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->unregisterListener(Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider$NetworkRequestListener;)V

    .line 370
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    .line 371
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->teardownAsynchronously()V

    goto :goto_1a

    .line 375
    :cond_2a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mMobileDataStateListeners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnUserMobileDataStateListener;

    .line 376
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    goto :goto_34

    .line 378
    :cond_48
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mMobileDataStateListeners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x1

    .line 380
    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    return-void
.end method

.method private isRequestSatisfiedByGatewayConnectionConfig(Landroid/net/NetworkRequest;Landroid/net/vcn/VcnGatewayConnectionConfig;)Z
    .registers 5

    .line 564
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v1, 0x0

    .line 565
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    const/16 v1, 0x1c

    .line 566
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 567
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getExposedCapabilitiesForMobileDataState(Landroid/net/vcn/VcnGatewayConnectionConfig;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 568
    invoke-virtual {v0, p2}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_16

    .line 571
    :cond_2a
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/NetworkRequest;->canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z

    move-result p0

    return p0
.end method

.method private logDbg(Ljava/lang/String;)V
    .registers 4

    .line 597
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logInfo(Ljava/lang/String;)V
    .registers 5

    .line 605
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "INFO: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logVdbg(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method private logWtf(Ljava/lang/String;)V
    .registers 5

    .line 625
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "WTF: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private updateMobileDataStateListeners()V
    .registers 7

    .line 493
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object v0

    .line 494
    new-instance v1, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    .line 497
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 498
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mMobileDataStateListeners:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    .line 499
    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnUserMobileDataStateListener;

    invoke-direct {v5, p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnUserMobileDataStateListener;-><init>(Landroid/net/connectivity/com/android/server/vcn/Vcn;)V

    .line 502
    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getTelephonyManagerForSubid(I)Landroid/telephony/TelephonyManager;

    move-result-object v4

    invoke-virtual {v4, v1, v5}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 503
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mMobileDataStateListeners:Ljava/util/Map;

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    .line 508
    :cond_3b
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mMobileDataStateListeners:Ljava/util/Map;

    .line 509
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 510
    :cond_45
    :goto_45
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6c

    .line 511
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 512
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_45

    .line 513
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyCallback;

    invoke-virtual {v3, v2}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    .line 514
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_45

    :cond_6c
    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 642
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    .line 644
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Vcn ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "):"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 645
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 647
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mCurrentStatus: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 648
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsMobileDataEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 649
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 651
    const-string v0, "mVcnGatewayConnections:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 652
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 653
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    .line 654
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    goto :goto_5b

    .line 656
    :cond_6b
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 657
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 659
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method public getStatus()I
    .registers 1

    .line 269
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    return p0
.end method

.method public getVcnGatewayConnectionConfigMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/net/vcn/VcnGatewayConnectionConfig;",
            "Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;",
            ">;"
        }
    .end annotation

    .line 288
    new-instance v0, Ljava/util/HashMap;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-direct {v0, p0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public getVcnGatewayConnections()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;",
            ">;"
        }
    .end annotation

    .line 281
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mVcnGatewayConnections:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 302
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_b

    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    if-eq v0, v1, :cond_b

    return-void

    .line 307
    :cond_b
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_58

    const/4 v3, 0x1

    if-eq v0, v3, :cond_50

    if-eq v0, v2, :cond_48

    if-eq v0, v1, :cond_40

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3c

    const/4 v1, 0x5

    if-eq v0, v1, :cond_38

    const/16 v1, 0x64

    if-eq v0, v1, :cond_34

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown msg.what: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->logWtf(Ljava/lang/String;)V

    return-void

    .line 327
    :cond_34
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleTeardown()V

    return-void

    .line 324
    :cond_38
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleMobileDataToggled()V

    return-void

    .line 321
    :cond_3c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleSafeModeStatusChanged()V

    return-void

    .line 318
    :cond_40
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/vcn/VcnGatewayConnectionConfig;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleGatewayConnectionQuit(Landroid/net/vcn/VcnGatewayConnectionConfig;)V

    return-void

    .line 315
    :cond_48
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleSubscriptionsChanged(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    return-void

    .line 312
    :cond_50
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkRequest;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleNetworkRequested(Landroid/net/NetworkRequest;)V

    return-void

    .line 309
    :cond_58
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/vcn/VcnConfig;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->handleConfigUpdated(Landroid/net/vcn/VcnConfig;)V

    return-void
.end method

.method public isMobileDataEnabled()Z
    .registers 1

    .line 664
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    return p0
.end method

.method public setMobileDataEnabled(Z)V
    .registers 2

    .line 669
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mIsMobileDataEnabled:Z

    return-void
.end method

.method public setStatus(I)V
    .registers 2

    .line 275
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;->mCurrentStatus:I

    return-void
.end method

.method public teardownAsynchronously()V
    .registers 2

    const/16 v0, 0x64

    .line 264
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method public updateConfig(Landroid/net/vcn/VcnConfig;)V
    .registers 3

    .line 250
    const-string v0, "Missing config"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 252
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public updateSubscriptionSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 3

    .line 257
    const-string v0, "Missing snapshot"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v0, 0x2

    .line 259
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
