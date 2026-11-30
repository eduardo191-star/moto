.class public Landroid/net/connectivity/com/android/server/VcnManagementService;
.super Landroid/net/vcn/IVcnManagementService$Stub;
.source "VcnManagementService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;,
        Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;,
        Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;,
        Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;,
        Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;,
        Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;,
        Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;,
        Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;
    }
.end annotation


# static fields
.field static final CARRIER_PRIVILEGES_LOST_TEARDOWN_DELAY_MS:J

.field private static final DUMP_TIMEOUT_MILLIS:J

.field public static final LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

.field private static final RESTRICTED_TRANSPORTS_DEFAULT:Ljava/util/Set;

.field private static final TAG:Ljava/lang/String;

.field static final VCN_CONFIG_FILE:Ljava/lang/String;


# instance fields
.field private final mConfigDiskRwHelper:Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;

.field private final mConfigs:Ljava/util/Map;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

.field private final mLock:Ljava/lang/Object;

.field private final mLooper:Landroid/os/Looper;

.field private final mNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

.field private final mRegisteredPolicyListeners:Ljava/util/Map;

.field private final mRegisteredStatusCallbacks:Ljava/util/Map;

.field private final mTelephonySubscriptionTracker:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

.field private final mTelephonySubscriptionTrackerCb:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;

.field private final mTrackingNetworkCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;

.field private final mVcnBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mVcns:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$6E35YcrydPLzb3wJ1wcugDaBdRk(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$addVcnUnderlyingNetworkPolicyListener$7(Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$77jzoP6JLVEsXFOeb1I2pl64OSw(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$notifyAllPolicyListenersLocked$3(Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GissJQxq4n6U7FDuzaNfKU0XsmQ(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$removeVcnUnderlyingNetworkPolicyListener$8(Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GrAqHV2EuxHz6hlaMCERmEdhDlY(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/telephony/SubscriptionManager;Landroid/os/ParcelUuid;Ljava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$enforceCallingUserAndCarrierPrivilege$2(Landroid/telephony/SubscriptionManager;Landroid/os/ParcelUuid;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$I57G0PMPXY-od7Dx2oWCpSF0H-4(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$setVcnConfig$5(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nn-EFc3yeIpc2sqtWhJ17bf34MA(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$notifyAllPermissionedStatusCallbacksLocked$4(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Owi-5reJEuuPRt-AhHU76qWpnS0(Landroid/os/PersistableBundle;)Landroid/net/vcn/VcnConfig;
    .registers 2

    .line 0
    new-instance v0, Landroid/net/vcn/VcnConfig;

    invoke-direct {v0, p0}, Landroid/net/vcn/VcnConfig;-><init>(Landroid/os/PersistableBundle;)V

    return-object v0
.end method

.method public static synthetic $r8$lambda$YsC4X9uaPPA2wqacZTRPaIke6xw(Landroid/net/vcn/VcnConfig;)Landroid/os/PersistableBundle;
    .registers 1

    .line 0
    invoke-virtual {p0}, Landroid/net/vcn/VcnConfig;->toPersistableBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fp3q_v11VHjuy9GIAVkzcDsbKRk(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$clearVcnConfig$6(Landroid/os/ParcelUuid;)V

    return-void
.end method

.method public static synthetic $r8$lambda$t2DOgb3AY5Ouvv8bVn2t6wzcrxw(Landroid/net/connectivity/com/android/server/VcnManagementService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$uWxA65yAj4w5EZ5YAJxwmwMgzUo(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Landroid/net/vcn/VcnUnderlyingNetworkPolicy;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$getUnderlyingNetworkPolicy$9(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Landroid/net/vcn/VcnUnderlyingNetworkPolicy;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yB_wv1ssf7GpTHzqVZnfTO9GRk4(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->lambda$dump$10(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yNSJ-6lwIb4z-Xsfv7aPdlJ2slg(Landroid/os/UserManager;Landroid/os/UserHandle;)V
    .registers 2

    .line 457
    invoke-virtual {p0}, Landroid/os/UserManager;->getMainUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    return-void

    .line 458
    :cond_b
    const-string p0, "VcnManagementService can only be used by callers running as the main user"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmConfigs(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRegisteredStatusCallbacks(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredStatusCallbacks:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTelephonySubscriptionTracker(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTelephonySubscriptionTracker:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVcns(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgarbageCollectAndWriteVcnConfigsLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->garbageCollectAndWriteVcnConfigsLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetSubGroupToSubIdMappings(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Ljava/util/Map;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->getSubGroupToSubIdMappings(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misActiveSubGroup(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->isActiveSubGroup(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misCallbackPermissioned(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Landroid/os/ParcelUuid;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->isCallbackPermissioned(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Landroid/os/ParcelUuid;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/VcnManagementService;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logDbg(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/VcnManagementService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logInfo(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/VcnManagementService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logWtf(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyAllPermissionedStatusCallbacksLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->notifyAllPermissionedStatusCallbacksLocked(Landroid/os/ParcelUuid;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyAllPolicyListenersLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->notifyAllPolicyListenersLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartVcnLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->startVcnLocked(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopAndClearVcnConfigInternalLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->stopAndClearVcnConfigInternalLocked(Landroid/os/ParcelUuid;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopVcnLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->stopVcnLocked(Landroid/os/ParcelUuid;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwriteConfigsToDiskLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->writeConfigsToDiskLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetRESTRICTED_TRANSPORTS_DEFAULT()Ljava/util/Set;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->RESTRICTED_TRANSPORTS_DEFAULT:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 170
    const-class v0, Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    const-wide/16 v0, 0x1388

    .line 173
    sput-wide v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->DUMP_TIMEOUT_MILLIS:J

    const/4 v0, 0x1

    .line 177
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->RESTRICTED_TRANSPORTS_DEFAULT:Ljava/util/Set;

    .line 180
    new-instance v0, Landroid/net/connectivity/android/util/LocalLog;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;-><init>(I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    .line 186
    new-instance v0, Ljava/io/File;

    .line 187
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "system/vcn/configs.xml"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->VCN_CONFIG_FILE:Ljava/lang/String;

    const-wide/16 v0, 0x7530

    .line 191
    sput-wide v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->CARRIER_PRIVILEGES_LOST_TEARDOWN_DELAY_MS:J

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;)V
    .registers 7

    .line 234
    invoke-direct {p0}, Landroid/net/vcn/IVcnManagementService$Stub;-><init>()V

    .line 204
    new-instance v0, Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTrackingNetworkCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;

    .line 207
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    .line 211
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    .line 215
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->EMPTY_SNAPSHOT:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 220
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    .line 224
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredPolicyListeners:Ljava/util/Map;

    .line 229
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredStatusCallbacks:Ljava/util/Map;

    .line 235
    const-string v0, "Missing context"

    .line 236
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    const-string v0, "VCN"

    .line 237
    invoke-virtual {p1, v0}, Landroid/content/Context;->createAttributionContext(Ljava/lang/String;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    .line 238
    const-string v0, "Missing dependencies"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    .line 240
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLooper:Landroid/os/Looper;

    .line 241
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mHandler:Landroid/os/Handler;

    .line 242
    new-instance v3, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    invoke-direct {v3, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    iput-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    .line 243
    new-instance v3, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;

    invoke-direct {v3, p0, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService-IA;)V

    iput-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTelephonySubscriptionTrackerCb:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;

    .line 244
    invoke-virtual {p2, p1, v0, v3}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->newTelephonySubscriptionTracker(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTelephonySubscriptionTracker:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    .line 247
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->VCN_CONFIG_FILE:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->newPersistableBundleLockingReadWriteHelper(Ljava/lang/String;)Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigDiskRwHelper:Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;

    .line 249
    new-instance p2, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;

    invoke-direct {p2, p0, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService-IA;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcnBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 251
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 252
    const-string v3, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 253
    const-string v3, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 254
    const-string v3, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 255
    const-string v3, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 256
    const-string v3, "android.intent.action.PACKAGE_FULLY_REMOVED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 257
    const-string v3, "package"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 258
    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 262
    new-instance p1, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;)V

    invoke-virtual {v2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/VcnManagementService;
    .registers 3

    .line 306
    new-instance v0, Landroid/net/connectivity/com/android/server/VcnManagementService;

    new-instance v1, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;-><init>()V

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;)V

    return-object v0
.end method

.method private enforceCallingUserAndCarrierPrivilege(Landroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 8

    .line 470
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->enforcePrimaryUser()V

    .line 473
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 474
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 475
    new-instance v2, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v0, p1, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda13;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/telephony/SubscriptionManager;Landroid/os/ParcelUuid;Ljava/util/List;)V

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    .line 486
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :cond_1f
    if-ge v0, p1, :cond_4f

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 487
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v4, Landroid/telephony/TelephonyManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;

    .line 488
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 492
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v2

    if-ltz v2, :cond_1f

    .line 494
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v4

    if-ge v2, v4, :cond_1f

    .line 496
    invoke-virtual {v3, p2}, Landroid/telephony/TelephonyManager;->checkCarrierPrivilegesForPackage(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1f

    return-void

    .line 505
    :cond_4f
    const-string p0, "Carrier privilege required for subscription group to set VCN Config"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private enforceCarrierPrivilegeOrProvisioningPackage(Landroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 4

    .line 820
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->enforcePrimaryUser()V

    .line 822
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->isProvisioningPackageForConfig(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    .line 827
    :cond_a
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->enforceCallingUserAndCarrierPrivilege(Landroid/os/ParcelUuid;Ljava/lang/String;)V

    return-void
.end method

.method private enforceManageTestNetworksForTestMode(Landroid/net/vcn/VcnConfig;)V
    .registers 3

    .line 510
    invoke-virtual {p1}, Landroid/net/vcn/VcnConfig;->isTestModeProfile()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 511
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-string p1, "android.permission.MANAGE_TEST_NETWORKS"

    const-string v0, "Test-mode require the MANAGE_TEST_NETWORKS permission"

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method private enforcePrimaryUser()V
    .registers 3

    .line 446
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getBinderCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_21

    .line 452
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 453
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 455
    new-instance v1, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda4;-><init>(Landroid/os/UserManager;Landroid/os/UserHandle;)V

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void

    .line 448
    :cond_21
    const-string p0, "Calling identity was System Server. Was Binder calling identity cleared?"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private garbageCollectAndWriteVcnConfigsLocked()V
    .registers 6

    .line 886
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 887
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubscriptionGroups()Ljava/util/Set;

    move-result-object v0

    .line 891
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    .line 892
    :cond_1b
    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_43

    .line 893
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelUuid;

    .line 895
    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1b

    .line 897
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Garbage collect VcnConfig for group="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logDbg(Ljava/lang/String;)V

    .line 898
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    const/4 v2, 0x1

    goto :goto_1b

    :cond_43
    if-eqz v2, :cond_48

    .line 904
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->writeConfigsToDiskLocked()V

    :cond_48
    return-void
.end method

.method private getSubGroupForNetworkCapabilities(Landroid/net/NetworkCapabilities;)Landroid/os/ParcelUuid;
    .registers 6

    .line 1048
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1049
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 1050
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_36

    .line 1054
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getSubscriptionIds()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v0, :cond_30

    .line 1056
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getGroupForSubId(I)Landroid/os/ParcelUuid;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    .line 1057
    const-string v0, "Got multiple subscription groups for a single network"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logWtf(Ljava/lang/String;)V

    .line 1060
    :cond_30
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getGroupForSubId(I)Landroid/os/ParcelUuid;

    move-result-object v0

    goto :goto_f

    :cond_35
    return-object v0

    :catchall_36
    move-exception p0

    .line 1050
    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw p0
.end method

.method private getSubGroupToSubIdMappings(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Ljava/util/Map;
    .registers 5

    .line 682
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 683
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ParcelUuid;

    .line 684
    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_23
    return-object v0
.end method

.method private isActiveSubGroup(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z
    .registers 3

    if-eqz p1, :cond_e

    if-nez p2, :cond_5

    goto :goto_e

    .line 523
    :cond_5
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getActiveDataSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_e
    :goto_e
    const/4 p0, 0x0

    return p0
.end method

.method private isCallbackPermissioned(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Landroid/os/ParcelUuid;)Z
    .registers 5

    .line 1183
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mSubGroup:Landroid/os/ParcelUuid;

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 1187
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mPkgName:Ljava/lang/String;

    invoke-virtual {p0, p2, p1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->packageHasPermissionsForSubscriptionGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_15

    return v1

    :cond_15
    const/4 p0, 0x1

    return p0
.end method

.method private isProvisioningPackageForConfig(Landroid/os/ParcelUuid;Ljava/lang/String;)Z
    .registers 6

    .line 833
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 835
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_2b

    .line 836
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/vcn/VcnConfig;

    if-eqz p0, :cond_23

    .line 837
    invoke-virtual {p0}, Landroid/net/vcn/VcnConfig;->getProvisioningPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    .line 838
    monitor-exit v2
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_21

    .line 842
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_21
    move-exception p0

    goto :goto_29

    .line 840
    :cond_23
    :try_start_23
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_21

    .line 842
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    .line 840
    :goto_29
    :try_start_29
    monitor-exit v2
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_21

    :try_start_2a
    throw p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception p0

    .line 842
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 843
    throw p0
.end method

.method private synthetic lambda$addVcnUnderlyingNetworkPolicyListener$7(Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 5

    .line 1003
    new-instance v0, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V

    .line 1005
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1006
    :try_start_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredPolicyListeners:Ljava/util/Map;

    invoke-interface {p1}, Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {p0, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_1a

    .line 1009
    :try_start_11
    invoke-interface {p1}, Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {p0, v0, p1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_19} :catch_1c
    .catchall {:try_start_11 .. :try_end_19} :catchall_1a

    goto :goto_1f

    :catchall_1a
    move-exception p0

    goto :goto_21

    .line 1012
    :catch_1c
    :try_start_1c
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;->binderDied()V

    .line 1014
    :goto_1f
    monitor-exit v1

    return-void

    :goto_21
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_1c .. :try_end_22} :catchall_1a

    throw p0
.end method

.method private synthetic lambda$clearVcnConfig$6(Landroid/os/ParcelUuid;)V
    .registers 3

    .line 864
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 865
    :try_start_3
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->stopAndClearVcnConfigInternalLocked(Landroid/os/ParcelUuid;)V

    .line 866
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->writeConfigsToDiskLocked()V

    .line 867
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private synthetic lambda$dump$10(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 7

    .line 1341
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 1342
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1344
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTrackingNetworkCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 1345
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1347
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1348
    :try_start_13
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 1349
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1351
    const-string v1, "mConfigs:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1352
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1353
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_61

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1354
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1355
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1357
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/vcn/VcnConfig;

    invoke-virtual {v2}, Landroid/net/vcn/VcnConfig;->getProvisioningPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1354
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_2d

    :catchall_5f
    move-exception p0

    goto :goto_a4

    .line 1359
    :cond_61
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1360
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1362
    const-string v1, "mVcns:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1363
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1364
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_79
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_89

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    .line 1365
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    goto :goto_79

    .line 1367
    :cond_89
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1368
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1369
    monitor-exit v0
    :try_end_90
    .catchall {:try_start_13 .. :try_end_90} :catchall_5f

    .line 1371
    const-string p0, "Local log:"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1372
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1373
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/util/LocalLog;->dump(Ljava/io/PrintWriter;)V

    .line 1374
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 1375
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    return-void

    .line 1369
    :goto_a4
    :try_start_a4
    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_5f

    throw p0
.end method

.method private synthetic lambda$enforceCallingUserAndCarrierPrivilege$2(Landroid/telephony/SubscriptionManager;Landroid/os/ParcelUuid;Ljava/util/List;)V
    .registers 4

    .line 478
    invoke-virtual {p1, p2}, Landroid/telephony/SubscriptionManager;->getSubscriptionsInGroup(Landroid/os/ParcelUuid;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_d

    .line 480
    const-string p1, "Received null from getSubscriptionsInGroup"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logWtf(Ljava/lang/String;)V

    .line 481
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 483
    :cond_d
    invoke-interface {p3, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private synthetic lambda$getUnderlyingNetworkPolicy$9(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Landroid/net/vcn/VcnUnderlyingNetworkPolicy;
    .registers 15

    .line 1096
    const-string v0, "Vcn instance exists but VcnConfig does not for "

    new-instance v1, Landroid/net/NetworkCapabilities;

    invoke-direct {v1, p1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 1098
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->getSubGroupForNetworkCapabilities(Landroid/net/NetworkCapabilities;)Landroid/os/ParcelUuid;

    move-result-object v2

    .line 1101
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1102
    :try_start_e
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    .line 1103
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/vcn/VcnConfig;

    const/4 v6, 0x0

    if-eqz v4, :cond_6b

    if-eqz v5, :cond_6b

    .line 1105
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getStatus()I

    move-result v0

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ne v0, v7, :cond_2d

    move v0, v8

    goto :goto_2e

    :cond_2d
    move v0, v6

    .line 1109
    :goto_2e
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    iget-object v10, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-virtual {v9, v2, v10, v5}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getRestrictedTransports(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnConfig;)Ljava/util/Set;

    move-result-object v2

    .line 1111
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v5, v6

    :cond_3b
    :goto_3b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_66

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 1112
    invoke-virtual {v1, v9}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v10

    if-eqz v10, :cond_3b

    if-eqz v9, :cond_59

    const/4 v10, 0x7

    if-ne v9, v10, :cond_57

    goto :goto_59

    :cond_57
    move v6, v8

    goto :goto_67

    .line 1117
    :cond_59
    :goto_59
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getStatus()I

    move-result v9

    if-ne v9, v7, :cond_61

    move v9, v8

    goto :goto_62

    :cond_61
    move v9, v6

    :goto_62
    or-int/2addr v5, v9

    goto :goto_3b

    :catchall_64
    move-exception p0

    goto :goto_c8

    :cond_66
    move v6, v5

    :goto_67
    move v11, v6

    move v6, v0

    move v0, v11

    goto :goto_7f

    :cond_6b
    if-eqz v4, :cond_7e

    if-nez v5, :cond_7e

    .line 1125
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logWtf(Ljava/lang/String;)V

    :cond_7e
    move v0, v6

    .line 1127
    :goto_7f
    monitor-exit v3
    :try_end_80
    .catchall {:try_start_e .. :try_end_80} :catchall_64

    .line 1129
    new-instance v2, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v2, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    const/16 v1, 0x1c

    if-eqz v6, :cond_8d

    .line 1132
    invoke-virtual {v2, v1}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    goto :goto_90

    .line 1135
    :cond_8d
    invoke-virtual {v2, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    :goto_90
    if-eqz v0, :cond_97

    const/16 v0, 0xd

    .line 1139
    invoke-virtual {v2, v0}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 1143
    :cond_97
    invoke-virtual {v2}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 1144
    new-instance v1, Landroid/net/vcn/VcnUnderlyingNetworkPolicy;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTrackingNetworkCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;

    .line 1146
    invoke-static {v2, v0, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;->-$$Nest$mrequiresRestartForImmutableCapabilityChanges(Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Z

    move-result v2

    invoke-direct {v1, v2, v0}, Landroid/net/vcn/VcnUnderlyingNetworkPolicy;-><init>(ZLandroid/net/NetworkCapabilities;)V

    .line 1149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getUnderlyingNetworkPolicy() called for caps: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "; and lp: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "; result = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logVdbg(Ljava/lang/String;)V

    return-object v1

    .line 1127
    :goto_c8
    :try_start_c8
    monitor-exit v3
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_64

    throw p0
.end method

.method private synthetic lambda$new$0()V
    .registers 6

    .line 265
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigDiskRwHelper:Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;

    invoke-virtual {v0}, Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;->readFromDisk()Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    goto :goto_13

    :catch_7
    move-exception v0

    .line 267
    const-string v1, "Failed to read configs from disk; retrying"

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logErr(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 271
    :try_start_d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigDiskRwHelper:Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;

    invoke-virtual {v0}, Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;->readFromDisk()Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_13} :catch_66

    :goto_13
    if-eqz v0, :cond_65

    .line 279
    new-instance v1, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda8;-><init>()V

    new-instance v2, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda9;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda9;-><init>()V

    .line 280
    invoke-static {v0, v1, v2}, Landroid/net/vcn/util/PersistableBundleUtils;->toMap(Landroid/os/PersistableBundle;Landroid/net/vcn/util/PersistableBundleUtils$Deserializer;Landroid/net/vcn/util/PersistableBundleUtils$Deserializer;)Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 285
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 286
    :try_start_26
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2e
    :goto_2e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 289
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    .line 290
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelUuid;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/vcn/VcnConfig;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2e

    :catchall_58
    move-exception p0

    goto :goto_63

    .line 296
    :cond_5a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTelephonySubscriptionTrackerCb:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-interface {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;->onNewSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    .line 297
    monitor-exit v1

    goto :goto_65

    :goto_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_26 .. :try_end_64} :catchall_58

    throw p0

    :cond_65
    :goto_65
    return-void

    :catch_66
    move-exception v0

    .line 273
    const-string v1, "Failed to read configs from disk"

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$notifyAllPermissionedStatusCallbacksLocked$4(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;I)V
    .registers 3

    .line 727
    :try_start_0
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mCallback:Landroid/net/vcn/IVcnStatusCallback;

    invoke-interface {p1, p2}, Landroid/net/vcn/IVcnStatusCallback;->onVcnStatusChanged(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    .line 729
    const-string p2, "VcnStatusCallback threw on VCN status change"

    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logDbg(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$notifyAllPolicyListenersLocked$3(Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)V
    .registers 3

    .line 712
    :try_start_0
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;->-$$Nest$fgetmListener(Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;

    move-result-object p1

    invoke-interface {p1}, Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;->onPolicyChanged()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    .line 714
    const-string v0, "VcnStatusCallback threw on VCN status change"

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logDbg(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$removeVcnUnderlyingNetworkPolicyListener$8(Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 4

    .line 1030
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1031
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredPolicyListeners:Ljava/util/Map;

    .line 1032
    invoke-interface {p1}, Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;

    if-eqz p0, :cond_1c

    .line 1035
    invoke-interface {p1}, Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p1, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    goto :goto_1c

    :catchall_1a
    move-exception p0

    goto :goto_1e

    .line 1037
    :cond_1c
    :goto_1c
    monitor-exit v0

    return-void

    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1a

    throw p0
.end method

.method private synthetic lambda$setVcnConfig$5(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V
    .registers 5

    .line 806
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 807
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 808
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->startOrUpdateVcnLocked(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V

    .line 810
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->writeConfigsToDiskLocked()V

    .line 811
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p0
.end method

.method private logDbg(Ljava/lang/String;)V
    .registers 2

    .line 1289
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logDbg(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 1293
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private logErr(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6

    .line 1312
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1313
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[ERR ] ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logInfo(Ljava/lang/String;)V
    .registers 5

    .line 1297
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1298
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[INFO] ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "] "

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

    .line 1317
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1318
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[WTF] ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6

    .line 1322
    sget-object p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1323
    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[WTF ] ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private notifyAllPermissionedStatusCallbacksLocked(Landroid/os/ParcelUuid;I)V
    .registers 6

    .line 723
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredStatusCallbacks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;

    .line 724
    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->isCallbackPermissioned(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Landroid/os/ParcelUuid;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 725
    new-instance v2, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda10;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;I)V

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    goto :goto_a

    :cond_25
    return-void
.end method

.method private notifyAllPolicyListenersLocked()V
    .registers 4

    .line 709
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredPolicyListeners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;

    .line 710
    new-instance v2, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda14;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService$PolicyListenerBinderDeath;)V

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    goto :goto_a

    :cond_1f
    return-void
.end method

.method private startOrUpdateVcnLocked(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V
    .registers 5

    .line 768
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Starting or updating VCN config for subGrp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logDbg(Ljava/lang/String;)V

    .line 770
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 771
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    .line 772
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->updateConfig(Landroid/net/vcn/VcnConfig;)V

    .line 773
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->notifyAllPolicyListenersLocked()V

    return-void

    .line 776
    :cond_28
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->isActiveSubGroup(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 777
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->startVcnLocked(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V

    :cond_33
    return-void
.end method

.method private startVcnLocked(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V
    .registers 11

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Starting VCN config for subGrp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logInfo(Ljava/lang/String;)V

    .line 741
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_33

    .line 743
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ParcelUuid;

    .line 744
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->stopVcnLocked(Landroid/os/ParcelUuid;)V

    goto :goto_23

    .line 748
    :cond_33
    new-instance v7, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;

    const/4 v0, 0x0

    invoke-direct {v7, p0, p1, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallbackImpl;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/VcnManagementService-IA;)V

    .line 750
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLooper:Landroid/os/Looper;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    .line 752
    invoke-virtual {p2}, Landroid/net/vcn/VcnConfig;->isTestModeProfile()Z

    move-result v4

    .line 751
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->newVcnContext(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Z)Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v3

    .line 753
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-object v4, p1

    move-object v5, p2

    .line 754
    invoke-virtual/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->newVcn(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;)Landroid/net/connectivity/com/android/server/vcn/Vcn;

    move-result-object p1

    .line 755
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {p2, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 759
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->notifyAllPolicyListenersLocked()V

    const/4 p1, 0x2

    .line 762
    invoke-direct {p0, v4, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->notifyAllPermissionedStatusCallbacksLocked(Landroid/os/ParcelUuid;I)V

    return-void
.end method

.method private stopAndClearVcnConfigInternalLocked(Landroid/os/ParcelUuid;)V
    .registers 3

    .line 872
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 873
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    .line 875
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->stopVcnLocked(Landroid/os/ParcelUuid;)V

    if-eqz v0, :cond_14

    const/4 v0, 0x0

    .line 880
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->notifyAllPermissionedStatusCallbacksLocked(Landroid/os/ParcelUuid;I)V

    :cond_14
    return-void
.end method

.method private stopVcnLocked(Landroid/os/ParcelUuid;)V
    .registers 4

    .line 691
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stopping VCN config for subGrp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logInfo(Ljava/lang/String;)V

    .line 694
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    if-nez v0, :cond_1c

    return-void

    .line 699
    :cond_1c
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->teardownAsynchronously()V

    .line 700
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 704
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->notifyAllPolicyListenersLocked()V

    return-void
.end method

.method private writeConfigsToDiskLocked()V
    .registers 4

    .line 940
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    new-instance v1, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda11;-><init>()V

    new-instance v2, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda12;-><init>()V

    .line 941
    invoke-static {v0, v1, v2}, Landroid/net/vcn/util/PersistableBundleUtils;->fromMap(Ljava/util/Map;Landroid/net/vcn/util/PersistableBundleUtils$Serializer;Landroid/net/vcn/util/PersistableBundleUtils$Serializer;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 945
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigDiskRwHelper:Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;

    invoke-virtual {v1, v0}, Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;->writeToDisk(Landroid/os/PersistableBundle;)V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v0

    .line 947
    const-string v1, "Failed to save configs to disk"

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logErr(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 948
    new-instance p0, Landroid/os/ServiceSpecificException;

    const/4 v0, 0x0

    const-string v1, "Failed to save configs"

    invoke-direct {p0, v0, v1}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addVcnUnderlyingNetworkPolicyListener(Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 5

    .line 995
    const-string v0, "listener was null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 997
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_FACTORY"

    const-string v2, "android.permission.MANAGE_TEST_NETWORKS"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)V

    .line 1002
    new-instance v0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void
.end method

.method public clearVcnConfig(Landroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 5

    .line 855
    const-string v0, "subscriptionGroup was null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 856
    const-string v0, "opPkgName was null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 857
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VCN config cleared for subGrp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logInfo(Ljava/lang/String;)V

    .line 859
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    .line 860
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getBinderCallingUid()I

    move-result v1

    invoke-virtual {v0, v1, p2}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 861
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->enforceCarrierPrivilegeOrProvisioningPackage(Landroid/os/ParcelUuid;Ljava/lang/String;)V

    .line 863
    new-instance p2, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V

    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 1333
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-string p3, "android.permission.DUMP"

    sget-object v0, Landroid/net/connectivity/com/android/server/VcnManagementService;->TAG:Ljava/lang/String;

    invoke-virtual {p1, p3, v0}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1335
    new-instance p1, Landroid/net/connectivity/android/util/IndentingPrintWriter;

    const-string p3, "| "

    invoke-direct {p1, p2, p3}, Landroid/net/connectivity/android/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1338
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mHandler:Landroid/os/Handler;

    new-instance p3, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    sget-wide p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->DUMP_TIMEOUT_MILLIS:J

    invoke-static {p2, p3, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->runWithScissorsForDump(Landroid/os/Handler;Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public getAllStatusCallbacks()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;",
            ">;"
        }
    .end annotation

    .line 971
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 972
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredStatusCallbacks:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    .line 973
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public getAllVcns()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/os/ParcelUuid;",
            "Landroid/net/connectivity/com/android/server/vcn/Vcn;",
            ">;"
        }
    .end annotation

    .line 963
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 964
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    .line 965
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method getConfigs()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/os/ParcelUuid;",
            "Landroid/net/vcn/VcnConfig;",
            ">;"
        }
    .end annotation

    .line 955
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 956
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    .line 957
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public getConfiguredSubscriptionGroups(Ljava/lang/String;)Ljava/util/List;
    .registers 7

    .line 918
    const-string v0, "opPkgName was null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 920
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    .line 921
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getBinderCallingUid()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 922
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->enforcePrimaryUser()V

    .line 924
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 925
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 926
    :try_start_23
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2d
    :goto_2d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelUuid;

    .line 927
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-virtual {v4, v3, p1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->packageHasPermissionsForSubscriptionGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4a

    .line 928
    invoke-direct {p0, v3, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->isProvisioningPackageForConfig(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2d

    goto :goto_4a

    :catchall_48
    move-exception p0

    goto :goto_50

    .line 929
    :cond_4a
    :goto_4a
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 932
    :cond_4e
    monitor-exit v1

    return-object v0

    :goto_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_23 .. :try_end_51} :catchall_48

    throw p0
.end method

.method public getUnderlyingNetworkPolicy(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Landroid/net/vcn/VcnUnderlyingNetworkPolicy;
    .registers 6

    .line 1075
    const-string v0, "networkCapabilities was null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1076
    const-string v0, "linkProperties was null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1078
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.MANAGE_TEST_NETWORKS"

    const-string v2, "android.permission.NETWORK_FACTORY"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)V

    .line 1083
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    .line 1084
    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x7

    .line 1087
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_2e

    .line 1088
    :cond_27
    const-string p0, "NetworkCapabilities must be for Test Network if using permission MANAGE_TEST_NETWORKS"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 1093
    :cond_2e
    :goto_2e
    new-instance v0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda7;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/vcn/VcnUnderlyingNetworkPolicy;

    return-object p0
.end method

.method public registerVcnStatusCallback(Landroid/os/ParcelUuid;Landroid/net/vcn/IVcnStatusCallback;Ljava/lang/String;)V
    .registers 15

    .line 1200
    const-string v0, "Unknown VCN status: "

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getBinderCallingUid()I

    move-result v7

    .line 1201
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    .line 1203
    :try_start_c
    const-string v1, "subGroup must not be null"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1204
    const-string v1, "callback must not be null"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1205
    const-string v1, "opPkgName must not be null"

    invoke-static {p3, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1207
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/app/AppOpsManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    invoke-virtual {v1, v7, p3}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 1209
    invoke-interface {p2}, Landroid/net/vcn/IVcnStatusCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 1210
    new-instance v2, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v8}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/IVcnStatusCallback;Ljava/lang/String;ILandroid/net/connectivity/com/android/server/VcnManagementService-IA;)V
    :try_end_36
    .catchall {:try_start_c .. :try_end_36} :catchall_a6

    const/4 p0, 0x0

    .line 1214
    :try_start_37
    invoke-interface {v1, v2, p0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3a} :catch_a9
    .catchall {:try_start_37 .. :try_end_3a} :catchall_a6

    .line 1220
    :try_start_3a
    iget-object p1, v3, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_a6

    .line 1221
    :try_start_3d
    iget-object p2, v3, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredStatusCallbacks:Ljava/util/Map;

    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9c

    .line 1226
    iget-object p2, v3, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredStatusCallbacks:Ljava/util/Map;

    invoke-interface {p2, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1229
    iget-object p2, v3, Landroid/net/connectivity/com/android/server/VcnManagementService;->mConfigs:Ljava/util/Map;

    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/vcn/VcnConfig;

    .line 1230
    iget-object p3, v3, Landroid/net/connectivity/com/android/server/VcnManagementService;->mVcns:Ljava/util/Map;

    invoke-interface {p3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    if-nez p3, :cond_5e

    move v1, p0

    goto :goto_62

    .line 1232
    :cond_5e
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->getStatus()I

    move-result v1

    :goto_62
    if-eqz p2, :cond_8a

    .line 1234
    invoke-direct {v3, v2, v4}, Landroid/net/connectivity/com/android/server/VcnManagementService;->isCallbackPermissioned(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;Landroid/os/ParcelUuid;)Z

    move-result p2

    if-nez p2, :cond_6b

    goto :goto_8a

    :cond_6b
    if-nez p3, :cond_6f

    const/4 p0, 0x1

    goto :goto_8a

    :cond_6f
    const/4 p2, 0x2

    if-eq v1, p2, :cond_89

    const/4 p2, 0x3

    if-ne v1, p2, :cond_76

    goto :goto_89

    .line 1242
    :cond_76
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logWtf(Ljava/lang/String;)V
    :try_end_85
    .catchall {:try_start_3d .. :try_end_85} :catchall_86

    goto :goto_8a

    :catchall_86
    move-exception v0

    move-object p0, v0

    goto :goto_a4

    :cond_89
    :goto_89
    move p0, v1

    .line 1247
    :cond_8a
    :goto_8a
    :try_start_8a
    iget-object p2, v2, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mCallback:Landroid/net/vcn/IVcnStatusCallback;

    invoke-interface {p2, p0}, Landroid/net/vcn/IVcnStatusCallback;->onVcnStatusChanged(I)V
    :try_end_8f
    .catch Landroid/os/RemoteException; {:try_start_8a .. :try_end_8f} :catch_90
    .catchall {:try_start_8a .. :try_end_8f} :catchall_86

    goto :goto_97

    :catch_90
    move-exception v0

    move-object p0, v0

    .line 1249
    :try_start_92
    const-string p2, "VcnStatusCallback threw on VCN status change"

    invoke-direct {v3, p2, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logDbg(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1251
    :goto_97
    monitor-exit p1
    :try_end_98
    .catchall {:try_start_92 .. :try_end_98} :catchall_86

    .line 1253
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 1222
    :cond_9c
    :try_start_9c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p2, "Attempting to register a callback that is already in use"

    invoke-direct {p0, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1251
    :goto_a4
    monitor-exit p1
    :try_end_a5
    .catchall {:try_start_9c .. :try_end_a5} :catchall_86

    :try_start_a5
    throw p0
    :try_end_a6
    .catchall {:try_start_a5 .. :try_end_a6} :catchall_a6

    :catchall_a6
    move-exception v0

    move-object p0, v0

    goto :goto_ad

    .line 1253
    :catch_a9
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_ad
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1254
    throw p0
.end method

.method public removeVcnUnderlyingNetworkPolicyListener(Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V
    .registers 5

    .line 1022
    const-string v0, "listener was null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1024
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.NETWORK_FACTORY"

    const-string v2, "android.permission.MANAGE_TEST_NETWORKS"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)V

    .line 1029
    new-instance v0, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda5;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/vcn/IVcnUnderlyingNetworkPolicyListener;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void
.end method

.method setLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 2

    .line 1279
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLastSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    return-void
.end method

.method public setVcnConfig(Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;Ljava/lang/String;)V
    .registers 7

    .line 792
    const-string v0, "subscriptionGroup was null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 793
    const-string v0, "config was null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 794
    const-string v0, "opPkgName was null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 795
    invoke-virtual {p2}, Landroid/net/vcn/VcnConfig;->getProvisioningPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    .line 798
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VCN config updated for subGrp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->logInfo(Ljava/lang/String;)V

    .line 800
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mDeps:Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;

    .line 801
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getBinderCallingUid()I

    move-result v1

    invoke-virtual {p2}, Landroid/net/vcn/VcnConfig;->getProvisioningPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 802
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->enforceManageTestNetworksForTestMode(Landroid/net/vcn/VcnConfig;)V

    .line 803
    invoke-direct {p0, p1, p3}, Landroid/net/connectivity/com/android/server/VcnManagementService;->enforceCallingUserAndCarrierPrivilege(Landroid/os/ParcelUuid;Ljava/lang/String;)V

    .line 805
    new-instance p3, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;

    invoke-direct {p3, p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$$ExternalSyntheticLambda6;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V

    invoke-static {p3}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void

    .line 796
    :cond_50
    const-string p0, "Mismatched caller and VcnConfig creator"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public systemReady()V
    .registers 4

    .line 435
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mNetworkProvider:Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;->register()V

    .line 436
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 438
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTrackingNetworkCallback:Landroid/net/connectivity/com/android/server/VcnManagementService$TrackingNetworkCallback;

    .line 437
    invoke-virtual {v0, v1, v2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 440
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mTelephonySubscriptionTracker:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->register()V

    return-void
.end method

.method public unregisterVcnStatusCallback(Landroid/net/vcn/IVcnStatusCallback;)V
    .registers 6

    .line 1260
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1262
    :try_start_4
    const-string v2, "callback must not be null"

    invoke-static {p1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1264
    invoke-interface {p1}, Landroid/net/vcn/IVcnStatusCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 1265
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_28

    .line 1266
    :try_start_10
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService;->mRegisteredStatusCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;

    if-eqz p0, :cond_21

    const/4 v3, 0x0

    .line 1269
    invoke-interface {p1, p0, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_26

    .line 1271
    :cond_21
    :goto_21
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_10 .. :try_end_22} :catchall_1f

    .line 1273
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 1271
    :goto_26
    :try_start_26
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_1f

    :try_start_27
    throw p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_28

    :catchall_28
    move-exception p0

    .line 1273
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1274
    throw p0
.end method
