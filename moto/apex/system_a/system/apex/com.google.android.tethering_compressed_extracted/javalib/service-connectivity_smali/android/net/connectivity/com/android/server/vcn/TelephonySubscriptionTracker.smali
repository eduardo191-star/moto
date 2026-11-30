.class public Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;
.super Landroid/content/BroadcastReceiver;
.source "TelephonySubscriptionTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;,
        Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;,
        Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$ActiveDataSubscriptionIdListener;,
        Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mActiveDataSubIdListener:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$ActiveDataSubscriptionIdListener;

.field private final mCallback:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;

.field private final mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

.field private final mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

.field private final mCarrierPrivilegesCallbacks:Ljava/util/List;

.field private final mContext:Landroid/content/Context;

.field private mCurrentSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

.field private final mDeps:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mReadySubIdsBySlotId:Ljava/util/Map;

.field private final mSubIdToCarrierConfigMap:Ljava/util/Map;

.field private final mSubscriptionChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public static synthetic $r8$lambda$0Wid0CaodqxmizkAsbkoRS9n3Og(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->lambda$new$0(IIII)V

    return-void
.end method

.method public static synthetic $r8$lambda$obRsv78kKZzCuNedwRLpuGuTmHo(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->lambda$handleSubscriptionsChanged$1(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 84
    const-class v0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;)V
    .registers 5

    .line 121
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;)V
    .registers 6

    .line 129
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 99
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    .line 101
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubIdToCarrierConfigMap:Ljava/util/Map;

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierPrivilegesCallbacks:Ljava/util/List;

    .line 111
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    .line 130
    const-string v0, "Missing context"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mContext:Landroid/content/Context;

    .line 131
    const-string v0, "Missing handler"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mHandler:Landroid/os/Handler;

    .line 132
    const-string p2, "Missing callback"

    invoke-static {p3, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p3, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCallback:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;

    .line 133
    const-string p2, "Missing deps"

    invoke-static {p4, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mDeps:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;

    .line 135
    const-class p2, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/TelephonyManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 136
    const-class p2, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/SubscriptionManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 137
    const-class p2, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 138
    new-instance p1, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$ActiveDataSubscriptionIdListener;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$ActiveDataSubscriptionIdListener;-><init>(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker-IA;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mActiveDataSubIdListener:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$ActiveDataSubscriptionIdListener;

    .line 140
    new-instance p1, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$1;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$1;-><init>(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubscriptionChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    return-void
.end method

.method private handleActionCarrierConfigChanged(II)V
    .registers 6

    const/4 v0, -0x1

    if-ne p1, v0, :cond_4

    goto :goto_4b

    .line 326
    :cond_4
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 328
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 330
    :try_start_f
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    sget-object v2, Landroid/net/vcn/VcnManager;->VCN_RELATED_CARRIER_CONFIG_KEYS:[Ljava/lang/String;

    .line 331
    invoke-virtual {v1, p2, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_17} :catch_18

    goto :goto_1f

    .line 335
    :catch_18
    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->TAG:Ljava/lang/String;

    const-string v2, "CarrierConfigLoader is not available."

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    :goto_1f
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mDeps:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;->isConfigForIdentifiedCarrier(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 339
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    invoke-virtual {v0}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_48

    .line 342
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubIdToCarrierConfigMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v1, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    invoke-direct {v1, v0}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;-><init>(Landroid/os/PersistableBundle;)V

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    :cond_48
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleSubscriptionsChanged()V

    :cond_4b
    :goto_4b
    return-void

    .line 348
    :cond_4c
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_5f

    .line 350
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubIdToCarrierConfigMap:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    :cond_5f
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleSubscriptionsChanged()V

    return-void
.end method

.method private handleActionMultiSimConfigChanged(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 304
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->unregisterCarrierPrivilegesCallbacks()V

    .line 307
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result p1

    .line 308
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 309
    :cond_13
    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 310
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lt v0, p1, :cond_13

    .line 313
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_13

    .line 317
    :cond_29
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->registerCarrierPrivilegesCallbacks()V

    .line 318
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleSubscriptionsChanged()V

    return-void
.end method

.method private synthetic lambda$handleSubscriptionsChanged$1(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 2

    .line 281
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCallback:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;->onNewSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    return-void
.end method

.method private synthetic lambda$new$0(IIII)V
    .registers 5

    .line 114
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleActionCarrierConfigChanged(II)V

    return-void
.end method

.method private registerCarrierPrivilegesCallbacks()V
    .registers 6

    .line 172
    new-instance v0, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    .line 173
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_2a

    .line 176
    :try_start_10
    new-instance v3, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$2;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$2;-><init>(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;)V

    .line 189
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v4, v2, v0, v3}, Landroid/telephony/TelephonyManager;->registerCarrierPrivilegesCallback(ILjava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;)V

    .line 191
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierPrivilegesCallbacks:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1f} :catch_22

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :catch_22
    move-exception p0

    .line 194
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->TAG:Ljava/lang/String;

    const-string v1, "Encounted exception registering carrier privileges listeners"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2a
    return-void
.end method

.method private unregisterCarrierPrivilegesCallbacks()V
    .registers 4

    .line 217
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierPrivilegesCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;

    .line 218
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->unregisterCarrierPrivilegesCallback(Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;)V

    goto :goto_6

    .line 220
    :cond_18
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierPrivilegesCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method


# virtual methods
.method getReadySubIdsBySlotId()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 371
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method getSubIdToCarrierConfigMap()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;",
            ">;"
        }
    .end annotation

    .line 376
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubIdToCarrierConfigMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public handleSubscriptionsChanged()V
    .registers 7

    .line 230
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 231
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 233
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v2}, Landroid/telephony/SubscriptionManager;->getAllSubscriptionInfoList()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_14

    goto/16 :goto_96

    .line 240
    :cond_14
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_18
    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_75

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/SubscriptionInfo;

    .line 241
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getGroupUuid()Landroid/os/ParcelUuid;

    move-result-object v4

    if-nez v4, :cond_2b

    goto :goto_18

    .line 246
    :cond_2b
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_18

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    .line 256
    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 257
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 258
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v4

    .line 260
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getGroupUuid()Landroid/os/ParcelUuid;

    move-result-object v3

    .line 261
    new-instance v5, Landroid/util/ArraySet;

    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    .line 262
    invoke-interface {v0, v3, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    .line 263
    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getPackagesWithCarrierPrivileges()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 265
    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    .line 269
    :cond_75
    new-instance v2, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mDeps:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;

    .line 271
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$Dependencies;->getActiveDataSubscriptionId()I

    move-result v3

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubIdToCarrierConfigMap:Ljava/util/Map;

    invoke-direct {v2, v3, v1, v4, v0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;-><init>(ILjava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    .line 277
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCurrentSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_96

    .line 278
    iput-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCurrentSnapshot:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    .line 279
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_96
    :goto_96
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 294
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v1, "android.telephony.action.MULTI_SIM_CONFIG_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 299
    sget-object p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unknown intent received with action: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 296
    :cond_27
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleActionMultiSimConfigChanged(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public register()V
    .registers 6

    .line 155
    new-instance v0, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    .line 156
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 157
    const-string v2, "android.telephony.action.MULTI_SIM_CONFIG_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 159
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, p0, v1, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 160
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubscriptionChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    invoke-virtual {v1, v0, v2}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 162
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mActiveDataSubIdListener:Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$ActiveDataSubscriptionIdListener;

    invoke-virtual {v1, v0, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 163
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v1, :cond_30

    .line 164
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    invoke-virtual {v1, v0, v2}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 168
    :cond_30
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->registerCarrierPrivilegesCallbacks()V

    return-void
.end method

.method setReadySubIdsBySlotId(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 358
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 359
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mReadySubIdsBySlotId:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method setSubIdToCarrierConfigMap(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;",
            ">;)V"
        }
    .end annotation

    .line 365
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubIdToCarrierConfigMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 366
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->mSubIdToCarrierConfigMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method
