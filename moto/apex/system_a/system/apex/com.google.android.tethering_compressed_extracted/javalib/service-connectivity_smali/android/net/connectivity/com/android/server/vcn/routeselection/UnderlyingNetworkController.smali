.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
.super Ljava/lang/Object;
.source "UnderlyingNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$VcnActiveDataSubscriptionIdListener;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkEvaluatorCallbackImpl;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UnderlyingNetworkController"


# instance fields
.field private final mActiveDataSubIdListener:Landroid/telephony/TelephonyCallback;

.field private mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

.field private final mCb:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;

.field private final mCellBringupCallbacks:Ljava/util/List;

.field private final mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mCurrentRecord:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

.field private final mDeps:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;

.field private final mGatewayConnectionId:I

.field private final mHandler:Landroid/os/Handler;

.field private mIsQuitting:Z

.field private mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

.field private mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

.field private final mSubscriptionGroup:Landroid/os/ParcelUuid;

.field private final mUnderlyingNetworkRecords:Ljava/util/Map;

.field private final mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

.field private final mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

.field private mWifiBringupCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private mWifiEntryRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private mWifiExitRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/VcnGatewayConnectionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mDeps:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscriptionGroup(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/os/ParcelUuid;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUnderlyingNetworkRecords(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->logWtf(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreevaluateNetworks(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->reevaluateNetworks()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnGatewayConnectionConfig;ILandroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;)V
    .registers 15

    .line 119
    new-instance v7, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;

    invoke-direct {v7}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnGatewayConnectionConfig;ILandroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnGatewayConnectionConfig;ILandroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;)V
    .registers 10

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$VcnActiveDataSubscriptionIdListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$VcnActiveDataSubscriptionIdListener;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mActiveDataSubIdListener:Landroid/telephony/TelephonyCallback;

    .line 93
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    .line 96
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCellBringupCallbacks:Ljava/util/List;

    const/4 v1, 0x0

    .line 104
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mIsQuitting:Z

    .line 138
    const-string v1, "Missing vcnContext"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 139
    const-string v1, "Missing connectionConfig"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v1, p2

    check-cast v1, Landroid/net/vcn/VcnGatewayConnectionConfig;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 140
    const-string p2, "Missing subscriptionGroup"

    invoke-static {p4, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p2, p4

    check-cast p2, Landroid/os/ParcelUuid;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 141
    const-string p2, "Missing snapshot"

    invoke-static {p5, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 142
    const-string p2, "Missing cb"

    invoke-static {p6, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p6, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;

    iput-object p6, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCb:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;

    .line 143
    const-string p2, "Missing deps"

    invoke-static {p7, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mDeps:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;

    .line 144
    iput p3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mGatewayConnectionId:I

    .line 145
    invoke-virtual {p7}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;->newVcnMetrics()Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    .line 147
    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mHandler:Landroid/os/Handler;

    .line 149
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p3

    const-class p5, Landroid/net/ConnectivityManager;

    invoke-virtual {p3, p5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/ConnectivityManager;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 151
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class p3, Landroid/telephony/TelephonyManager;

    .line 152
    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    new-instance p3, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    invoke-direct {p3, p2}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    .line 153
    invoke-virtual {p1, p3, v0}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 155
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-virtual {p1, p4}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getCarrierConfigForSubGrp(Landroid/os/ParcelUuid;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    .line 157
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->registerOrUpdateNetworkRequests()V

    return-void
.end method

.method private static dedupAndGetCapRequirementsForCell(Landroid/net/vcn/VcnGatewayConnectionConfig;)Ljava/util/Set;
    .registers 7

    .line 187
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 190
    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;

    .line 191
    instance-of v2, v1, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;

    if-eqz v2, :cond_d

    .line 192
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 195
    check-cast v1, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;

    .line 196
    invoke-virtual {v1}, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;->getCapabilitiesMatchCriteria()Ljava/util/Map;

    move-result-object v1

    .line 197
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    .line 195
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_30
    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 199
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 200
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_30

    .line 202
    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;

    invoke-direct {v5, v4, v3}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;-><init>(II)V

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 206
    :cond_5b
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 210
    :cond_5f
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;

    const/16 v1, 0xc

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;-><init>(II)V

    .line 211
    invoke-static {p0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    .line 210
    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private getBaseNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;
    .registers 2

    .line 401
    new-instance p0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {p0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v0, 0xe

    .line 402
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    const/16 v0, 0xd

    .line 403
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    const/16 v0, 0x1c

    .line 404
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method private getBaseWifiNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;
    .registers 3

    .line 315
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getBaseNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 316
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 317
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 318
    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkRequest$Builder;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    return-object p0
.end method

.method private getCellNetworkRequestForSubId(ILjava/util/Set;)Landroid/net/NetworkRequest;
    .registers 5

    .line 376
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getBaseNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    const/4 v0, 0x0

    .line 377
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    new-instance v0, Landroid/net/TelephonyNetworkSpecifier$Builder;

    invoke-direct {v0}, Landroid/net/TelephonyNetworkSpecifier$Builder;-><init>()V

    .line 380
    invoke-virtual {v0, p1}, Landroid/net/TelephonyNetworkSpecifier$Builder;->setSubscriptionId(I)Landroid/net/TelephonyNetworkSpecifier$Builder;

    move-result-object p1

    .line 381
    invoke-virtual {p1}, Landroid/net/TelephonyNetworkSpecifier$Builder;->build()Landroid/net/TelephonyNetworkSpecifier;

    move-result-object p1

    .line 378
    invoke-virtual {p0, p1}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 383
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1e
    :goto_1e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;

    .line 384
    iget v0, p2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->capability:I

    .line 385
    iget p2, p2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$CapabilityMatchCriteria;->matchCriteria:I

    const/4 v1, 0x1

    if-ne p2, v1, :cond_35

    .line 388
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    goto :goto_1e

    :cond_35
    const/4 v1, 0x2

    if-ne p2, v1, :cond_1e

    .line 390
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->addForbiddenCapability(I)Landroid/net/NetworkRequest$Builder;

    goto :goto_1e

    .line 394
    :cond_3c
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private getLogPrefix()Ljava/lang/String;
    .registers 4

    .line 666
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 667
    invoke-static {v1}, Landroid/net/vcn/util/LogUtils;->getHashedSubscriptionGroup(Landroid/os/ParcelUuid;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 669
    invoke-virtual {v2}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getGatewayConnectionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 671
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getRouteSelectionRequest()Landroid/net/NetworkRequest;
    .registers 3

    .line 303
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->isInTestMode()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 304
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getTestNetworkRequest(Ljava/util/Set;)Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0

    .line 307
    :cond_15
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getBaseNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0x10

    .line 308
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 309
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 310
    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkRequest$Builder;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 311
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private getSortedUnderlyingNetworks()Ljava/util/TreeSet;
    .registers 5

    .line 492
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 493
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getComparator(Landroid/net/connectivity/com/android/server/vcn/VcnContext;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 495
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_15
    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 496
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getPriorityClass()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_15

    .line 497
    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_2c
    return-object v0
.end method

.method private getTagLogPrefix()Ljava/lang/String;
    .registers 3

    .line 676
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[ "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getTestNetworkRequest(Ljava/util/Set;)Landroid/net/NetworkRequest;
    .registers 3

    .line 409
    new-instance p0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {p0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 410
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    const/4 v0, 0x7

    .line 411
    invoke-virtual {p0, v0}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 412
    invoke-virtual {p0, p1}, Landroid/net/NetworkRequest$Builder;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 413
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private getWifiEntryRssiThresholdNetworkRequest()Landroid/net/NetworkRequest;
    .registers 2

    .line 342
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getBaseWifiNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    .line 344
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->getWifiEntryRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkRequest$Builder;->setSignalStrength(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 345
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private getWifiExitRssiThresholdNetworkRequest()Landroid/net/NetworkRequest;
    .registers 2

    .line 356
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getBaseWifiNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    .line 358
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->getWifiExitRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkRequest$Builder;->setSignalStrength(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    .line 359
    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private getWifiNetworkRequest()Landroid/net/NetworkRequest;
    .registers 1

    .line 331
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getBaseWifiNetworkRequestBuilder()Landroid/net/NetworkRequest$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p0

    return-object p0
.end method

.method private logInfo(Ljava/lang/String;)V
    .registers 5

    .line 680
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[INFO] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getTagLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logWtf(Ljava/lang/String;)V
    .registers 5

    .line 690
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    sget-object v1, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "[WTF ] "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getTagLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private reevaluateNetworks()V
    .registers 10

    .line 505
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mIsQuitting:Z

    if-nez v0, :cond_d3

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    if-nez v0, :cond_a

    goto/16 :goto_d3

    .line 509
    :cond_a
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getSortedUnderlyingNetworks()Ljava/util/TreeSet;

    move-result-object v0

    .line 510
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mGatewayConnectionId:I

    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logValidatedUnderlyingNetworkCount(II)V

    .line 512
    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    move-object v1, v2

    goto :goto_28

    :cond_22
    invoke-virtual {v0}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    :goto_28
    if-nez v1, :cond_2c

    move-object v3, v2

    goto :goto_30

    .line 514
    :cond_2c
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getNetworkRecord()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v3

    .line 515
    :goto_30
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCurrentRecord:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3a

    goto/16 :goto_d3

    .line 520
    :cond_3a
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v4, ""

    :goto_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 521
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_58

    .line 522
    const-string v6, ", "

    invoke-virtual {v4, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 524
    :cond_58
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 525
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getNetwork()Landroid/net/Network;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getPriorityClass()I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_40

    .line 528
    :cond_78
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCurrentRecord:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    invoke-static {v0, v3}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->isSameNetwork(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)Z

    move-result v0

    if-nez v0, :cond_9e

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "Selected network changed to "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v3, :cond_8a

    goto :goto_8c

    .line 531
    :cond_8a
    iget-object v2, v3, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    :goto_8c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", selected from list: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 529
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->logInfo(Ljava/lang/String;)V

    .line 536
    :cond_9e
    iput-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCurrentRecord:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    .line 537
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCb:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;

    invoke-interface {v0, v3}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkControllerCallback;->onSelectedUnderlyingNetworkChanged(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)V

    .line 540
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_af
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    if-ne v1, v3, :cond_c1

    const/4 v2, 0x1

    :goto_bf
    move v4, v2

    goto :goto_c3

    :cond_c1
    const/4 v2, 0x0

    goto :goto_bf

    .line 541
    :goto_c3
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 543
    invoke-virtual {v2}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object v5

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    .line 541
    invoke-virtual/range {v3 .. v8}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->setIsSelected(ZLjava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    goto :goto_af

    :cond_d3
    :goto_d3
    return-void
.end method

.method private registerOrUpdateNetworkRequests()V
    .registers 13

    .line 218
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    .line 219
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiBringupCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 220
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiEntryRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 221
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiExitRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 222
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCellBringupCallbacks:Ljava/util/List;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 223
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCellBringupCallbacks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 225
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 226
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->close()V

    goto :goto_1e

    .line 229
    :cond_2e
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    .line 233
    iget-boolean v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mIsQuitting:Z

    if-nez v5, :cond_cf

    .line 234
    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    invoke-direct {v5, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    .line 235
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 236
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getRouteSelectionRequest()Landroid/net/NetworkRequest;

    move-result-object v6

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mHandler:Landroid/os/Handler;

    .line 235
    invoke-virtual {v5, v6, v7, v8}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 238
    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;

    invoke-direct {v5, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiEntryRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 239
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 240
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getWifiEntryRssiThresholdNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object v6

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiEntryRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mHandler:Landroid/os/Handler;

    .line 239
    invoke-virtual {v5, v6, v7, v8}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 244
    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;

    invoke-direct {v5, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiExitRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 245
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 246
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getWifiExitRssiThresholdNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object v6

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiExitRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mHandler:Landroid/os/Handler;

    .line 245
    invoke-virtual {v5, v6, v7, v8}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 250
    new-instance v5, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;

    invoke-direct {v5, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiBringupCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 251
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 252
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getWifiNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object v6

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiBringupCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mHandler:Landroid/os/Handler;

    .line 251
    invoke-virtual {v5, v6, v7, v8}, Landroid/net/ConnectivityManager;->requestBackgroundNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 254
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v5, v6}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_93
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 256
    iget-object v7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    invoke-static {v7}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->dedupAndGetCapRequirementsForCell(Landroid/net/vcn/VcnGatewayConnectionConfig;)Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_ad
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_93

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Set;

    .line 257
    new-instance v9, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;

    invoke-direct {v9, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    .line 258
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCellBringupCallbacks:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 260
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 261
    invoke-direct {p0, v6, v8}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getCellNetworkRequestForSubId(ILjava/util/Set;)Landroid/net/NetworkRequest;

    move-result-object v8

    iget-object v11, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mHandler:Landroid/os/Handler;

    .line 260
    invoke-virtual {v10, v8, v9, v11}, Landroid/net/ConnectivityManager;->requestBackgroundNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    goto :goto_ad

    :cond_cf
    const/4 v5, 0x0

    .line 265
    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    .line 266
    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiBringupCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 267
    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiEntryRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 268
    iput-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mWifiExitRssiThresholdCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    :cond_d8
    if-eqz v0, :cond_df

    .line 274
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v5, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    :cond_df
    if-eqz v1, :cond_e6

    .line 277
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    :cond_e6
    if-eqz v2, :cond_ed

    .line 280
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    :cond_ed
    if-eqz v3, :cond_f4

    .line 283
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v3}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 285
    :cond_f4
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_f9
    if-ge v1, v0, :cond_109

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Landroid/net/ConnectivityManager$NetworkCallback;

    .line 286
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v3, v2}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    goto :goto_f9

    :cond_109
    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 7

    .line 701
    const-string v0, "UnderlyingNetworkController:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 702
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 704
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Carrier WiFi Entry Threshold: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->getWifiEntryRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Carrier WiFi Exit Threshold: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->getWifiExitRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 706
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Currently selected: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 707
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCurrentRecord:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    if-nez v1, :cond_43

    const/4 v1, 0x0

    goto :goto_45

    :cond_43
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    :goto_45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 706
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 709
    const-string v0, "VcnUnderlyingNetworkTemplate list:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 710
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 713
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    invoke-virtual {v0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_85

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;

    .line 714
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Priority index: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 715
    invoke-virtual {v2, p1}, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    .line 718
    :cond_85
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 719
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 721
    const-string v0, "Underlying networks:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 722
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 723
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    if-eqz v0, :cond_af

    .line 724
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->getSortedUnderlyingNetworks()Ljava/util/TreeSet;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_af

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 725
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    goto :goto_9f

    .line 728
    :cond_af
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 729
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 731
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method public teardown()V
    .registers 3

    .line 476
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->ensureRunningOnLooperThread()V

    const/4 v0, 0x1

    .line 477
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mIsQuitting:Z

    .line 480
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->registerOrUpdateNetworkRequests()V

    .line 482
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 483
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/TelephonyManager;

    .line 484
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mActiveDataSubIdListener:Landroid/telephony/TelephonyCallback;

    .line 485
    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    .line 488
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mVcnMetrics:Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mGatewayConnectionId:I

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logValidatedUnderlyingNetworkCount(II)V

    return-void
.end method

.method public updateInboundTransform(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/net/IpSecTransform;)V
    .registers 5

    .line 461
    const-string v0, "currentNetwork is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 462
    const-string v0, "transform is null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 464
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCurrentRecord:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    if-eqz v0, :cond_2c

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mRouteSelectionCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;

    if-eqz v1, :cond_2c

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    .line 466
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d

    goto :goto_2c

    .line 471
    :cond_1d
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCurrentRecord:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->setInboundTransform(Landroid/net/IpSecTransform;)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public updateSubscriptionSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 9

    .line 424
    const-string v0, "Missing newSnapshot"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 426
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 427
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 430
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getCarrierConfigForSubGrp(Landroid/os/ParcelUuid;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    .line 436
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mUnderlyingNetworkRecords:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 437
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mConnectionConfig:Landroid/net/vcn/VcnGatewayConnectionConfig;

    .line 438
    invoke-virtual {v3}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mCarrierConfig:Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    .line 437
    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->reevaluate(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    goto :goto_1b

    .line 445
    :cond_37
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 446
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 447
    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4d

    .line 448
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->reevaluateNetworks()V

    return-void

    .line 451
    :cond_4d
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->registerOrUpdateNetworkRequests()V

    return-void
.end method
