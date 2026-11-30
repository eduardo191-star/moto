.class public Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;
.super Ljava/lang/Object;
.source "VcnManagementService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/VcnManagementService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# instance fields
.field private mHandlerThread:Landroid/os/HandlerThread;


# direct methods
.method public static synthetic $r8$lambda$cLIfbtdaasF2HvIcFa-LoBWh0Ic(Ljava/lang/Integer;)I
    .registers 1

    .line 404
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBinderCallingUid()I
    .registers 1

    .line 344
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getLooper()Landroid/os/Looper;
    .registers 3

    .line 316
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->mHandlerThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_1e

    .line 317
    monitor-enter p0

    .line 318
    :try_start_5
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->mHandlerThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_1a

    .line 319
    new-instance v0, Landroid/os/HandlerThread;

    invoke-static {}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->mHandlerThread:Landroid/os/HandlerThread;

    .line 320
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    goto :goto_1a

    :catchall_18
    move-exception v0

    goto :goto_1c

    .line 322
    :cond_1a
    :goto_1a
    monitor-exit p0

    goto :goto_1e

    :goto_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_18

    throw v0

    .line 324
    :cond_1e
    :goto_1e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p0

    return-object p0
.end method

.method public getRestrictedTransports(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnConfig;)Ljava/util/Set;
    .registers 5

    .line 421
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 422
    invoke-virtual {p3}, Landroid/net/vcn/VcnConfig;->getRestrictedUnderlyingNetworkTransports()Ljava/util/Set;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 427
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies;->getRestrictedTransportsFromCarrierConfig(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Ljava/util/Set;

    move-result-object p0

    .line 426
    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public getRestrictedTransportsFromCarrierConfig(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/ParcelUuid;",
            "Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 393
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result p0

    if-nez p0, :cond_b

    .line 394
    invoke-static {}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$sfgetRESTRICTED_TRANSPORTS_DEFAULT()Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 398
    :cond_b
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getCarrierConfigForSubGrp(Landroid/os/ParcelUuid;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object p0

    if-nez p0, :cond_16

    .line 400
    invoke-static {}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$sfgetRESTRICTED_TRANSPORTS_DEFAULT()Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 403
    :cond_16
    invoke-static {}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$sfgetRESTRICTED_TRANSPORTS_DEFAULT()Ljava/util/Set;

    move-result-object p1

    .line 404
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$Dependencies$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p1

    .line 405
    const-string p2, "android.net.vcn.key_restricted_transports_int_array"

    .line 406
    invoke-virtual {p0, p2, p1}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getIntArray(Ljava/lang/String;[I)[I

    move-result-object p0

    .line 409
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 410
    array-length p2, p0

    const/4 v0, 0x0

    :goto_38
    if-ge v0, p2, :cond_46

    aget v1, p0, v0

    .line 411
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    :cond_46
    return-object p1
.end method

.method public newPersistableBundleLockingReadWriteHelper(Ljava/lang/String;)Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;
    .registers 2

    .line 355
    new-instance p0, Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;

    invoke-direct {p0, p1}, Landroid/net/vcn/util/PersistableBundleUtils$LockingReadWriteHelper;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public newTelephonySubscriptionTracker(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;
    .registers 5

    .line 332
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p0, p1, v0, p3}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;)V

    return-object p0
.end method

.method public newVcn(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;)Landroid/net/connectivity/com/android/server/vcn/Vcn;
    .registers 6

    .line 374
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/vcn/Vcn;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/connectivity/com/android/server/VcnManagementService$VcnCallback;)V

    return-object p0
.end method

.method public newVcnContext(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Z)Landroid/net/connectivity/com/android/server/vcn/VcnContext;
    .registers 5

    .line 364
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/vcn/VcnNetworkProvider;Z)V

    return-object p0
.end method
