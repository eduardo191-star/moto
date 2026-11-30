.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;
.super Ljava/lang/Object;
.source "UnderlyingNetworkEvaluator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;,
        Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;
    }
.end annotation


# static fields
.field private static final PENALTY_TIMEOUT_MINUTES_DEFAULT:[I

.field private static final TAG:Ljava/lang/String; = "UnderlyingNetworkEvaluator"


# instance fields
.field private final mCancellationToken:Ljava/lang/Object;

.field private final mDependencies:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;

.field private final mEvaluatorCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;

.field private final mHandler:Landroid/os/Handler;

.field private mIsPenalized:Z

.field private mIsSelected:Z

.field private final mMetricMonitors:Ljava/util/List;

.field private final mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

.field private mPenalizedTimeoutMs:J

.field private mPriorityClass:I

.field private final mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;


# direct methods
.method public static synthetic $r8$lambda$OfhPkwkW5-xuayx5v5Ayt6yUeXQ(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;)I
    .registers 4

    .line 203
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    iget-boolean v1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    if-eq v0, v1, :cond_9

    if-eqz v0, :cond_13

    goto :goto_19

    .line 208
    :cond_9
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPriorityClass:I

    .line 209
    iget v1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPriorityClass:I

    if-ne v0, v1, :cond_1b

    .line 216
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsSelected:Z

    if-eqz p0, :cond_15

    :cond_13
    const/4 p0, -0x1

    return p0

    .line 219
    :cond_15
    iget-boolean p0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsSelected:Z

    if-eqz p0, :cond_1b

    :goto_19
    const/4 p0, 0x1

    return p0

    .line 223
    :cond_1b
    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleIsPenalizedChanged(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->handleIsPenalizedChanged()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x5

    .line 60
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->PENALTY_TIMEOUT_MINUTES_DEFAULT:[I

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;)V
    .registers 17

    .line 130
    new-instance v8, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;

    invoke-direct {v8}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/com/android/server/vcn/VcnContext;",
            "Landroid/net/Network;",
            "Ljava/util/List<",
            "Landroid/net/vcn/VcnUnderlyingNetworkTemplate;",
            ">;",
            "Landroid/os/ParcelUuid;",
            "Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;",
            "Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;",
            "Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;",
            "Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;",
            ")V"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mCancellationToken:Ljava/lang/Object;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    const/4 v1, -0x1

    .line 78
    iput v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPriorityClass:I

    .line 90
    const-string v1, "Missing vcnContext"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    .line 91
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mHandler:Landroid/os/Handler;

    .line 93
    const-string v1, "Missing dependencies"

    invoke-static {p8, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p8, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mDependencies:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;

    .line 94
    const-string v1, "Missing deps"

    invoke-static {p7, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p7, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;

    iput-object p7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mEvaluatorCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;

    .line 96
    const-string p7, "Missing underlyingNetworkTemplates"

    invoke-static {p3, p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 97
    const-string p7, "Missing subscriptionGroup"

    invoke-static {p4, p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 98
    const-string p7, "Missing lastSnapshot"

    invoke-static {p5, p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 100
    new-instance p7, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    const-string v1, "Missing network"

    .line 102
    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v1, p2

    check-cast v1, Landroid/net/Network;

    invoke-direct {p7, p2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;-><init>(Landroid/net/Network;)V

    iput-object p7, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    const/4 p2, 0x0

    .line 103
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsSelected:Z

    .line 104
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    .line 105
    invoke-static {p6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getPenaltyTimeoutMs(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)J

    move-result-wide v1

    iput-wide v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPenalizedTimeoutMs:J

    .line 107
    invoke-direct {p0, p3, p4, p5, p6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->updatePriorityClass(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 114
    :try_start_62
    invoke-virtual {p7}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->getNetwork()Landroid/net/Network;

    move-result-object p2

    new-instance p3, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;

    invoke-direct {p3, p6}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;-><init>(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    new-instance p4, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;

    const/4 p5, 0x0

    invoke-direct {p4, p0, p5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$MetricMonitorCallbackImpl;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator-IA;)V

    .line 112
    invoke-virtual {p8, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$Dependencies;->newIpSecPacketLossDetector(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    move-result-object p0

    .line 111
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_78
    .catch Ljava/lang/IllegalAccessException; {:try_start_62 .. :try_end_78} :catch_78

    :catch_78
    return-void
.end method

.method public static getComparator(Landroid/net/connectivity/com/android/server/vcn/VcnContext;)Ljava/util/Comparator;
    .registers 1

    .line 202
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$$ExternalSyntheticLambda0;-><init>()V

    return-object p0
.end method

.method private getLogPrefix()Ljava/lang/String;
    .registers 3

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[Network "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->getNetwork()Landroid/net/Network;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getPenaltyTimeoutMs(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)J
    .registers 3

    if-eqz p0, :cond_b

    .line 231
    const-string v0, "android.net.vcn.key_network_selection_penalty_timeout_min_int_array"

    sget-object v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->PENALTY_TIMEOUT_MINUTES_DEFAULT:[I

    .line 232
    invoke-virtual {p0, v0, v1}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getIntArray(Ljava/lang/String;[I)[I

    move-result-object p0

    goto :goto_d

    .line 236
    :cond_b
    sget-object p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->PENALTY_TIMEOUT_MINUTES_DEFAULT:[I

    :goto_d
    const/4 v0, 0x0

    .line 240
    aget p0, p0, v0

    int-to-long v0, p0

    sget-object p0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    return-wide v0
.end method

.method private handleIsPenalizedChanged()V
    .registers 5

    .line 271
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    const/4 v1, 0x0

    .line 272
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    .line 274
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    .line 275
    iget-boolean v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->isPenalized()Z

    move-result v2

    or-int/2addr v2, v3

    iput-boolean v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    goto :goto_b

    .line 278
    :cond_21
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    if-eq v0, v1, :cond_2a

    .line 279
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mEvaluatorCallback:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;->onEvaluationResultChanged()V

    :cond_2a
    return-void
.end method

.method private logWtf(Ljava/lang/String;)V
    .registers 6

    .line 464
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getLogPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    sget-object v1, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[WTF ] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getLogPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private updatePriorityClass(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V
    .registers 13

    .line 185
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 186
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mVcnContext:Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    .line 189
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->build()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v2

    iget-boolean v6, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsSelected:Z

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v7, p4

    .line 187
    invoke-static/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->calculatePriorityClass(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPriorityClass:I

    return-void

    :cond_1d
    const/4 p1, -0x1

    .line 196
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPriorityClass:I

    return-void
.end method


# virtual methods
.method public addMetricMonitor(Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;)V
    .registers 2

    .line 397
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public close()V
    .registers 3

    .line 402
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mCancellationToken:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndEqualMessages(Ljava/lang/Object;)V

    .line 404
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    .line 405
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->close()V

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 436
    const-string v0, "UnderlyingNetworkEvaluator:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 437
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 439
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->isValid()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 440
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getNetworkRecord()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    goto :goto_2f

    .line 442
    :cond_18
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnderlyingNetworkRecord incomplete: mNetwork: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    .line 444
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->getNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 442
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 447
    :goto_2f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsSelected: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsSelected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mPriorityClass: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPriorityClass:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsPenalized: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsPenalized:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 451
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 416
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->getNetwork()Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method public getNetworkRecord()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;
    .registers 1

    .line 421
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->build()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p0

    return-object p0
.end method

.method public getPriorityClass()I
    .registers 1

    .line 426
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPriorityClass:I

    return p0
.end method

.method public isValid()Z
    .registers 1

    .line 411
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->isValid()Z

    move-result p0

    return p0
.end method

.method public reevaluate(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V
    .registers 5

    .line 370
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->updatePriorityClass(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 375
    invoke-static {p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->getPenaltyTimeoutMs(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mPenalizedTimeoutMs:J

    .line 377
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    .line 378
    new-instance p2, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;

    invoke-direct {p2, p4}, Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;-><init>(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->setCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;)V

    goto :goto_f

    :cond_24
    return-void
.end method

.method public setInboundTransform(Landroid/net/IpSecTransform;)V
    .registers 3

    .line 384
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsSelected:Z

    if-nez v0, :cond_a

    .line 385
    const-string p1, "setInboundTransform on an unselected evaluator"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->logWtf(Ljava/lang/String;)V

    return-void

    .line 389
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    .line 390
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->setInboundTransform(Landroid/net/IpSecTransform;)V

    goto :goto_10

    :cond_20
    return-void
.end method

.method public setIsBlocked(ZLjava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V
    .registers 7

    .line 339
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->setIsBlocked(Z)V

    .line 341
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->updatePriorityClass(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    return-void
.end method

.method public setIsSelected(ZLjava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V
    .registers 6

    .line 352
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mIsSelected:Z

    .line 354
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->updatePriorityClass(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 357
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    .line 358
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->setIsSelectedUnderlyingNetwork(Z)V

    goto :goto_b

    :cond_1b
    return-void
.end method

.method public setLinkProperties(Landroid/net/LinkProperties;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V
    .registers 7

    .line 322
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->setLinkProperties(Landroid/net/LinkProperties;)V

    .line 324
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->updatePriorityClass(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 327
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    .line 328
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->onLinkPropertiesOrCapabilitiesChanged()V

    goto :goto_e

    :cond_1e
    return-void
.end method

.method public setNetworkCapabilities(Landroid/net/NetworkCapabilities;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V
    .registers 7

    .line 305
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mNetworkRecordBuilder:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->setNetworkCapabilities(Landroid/net/NetworkCapabilities;)V

    .line 307
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->updatePriorityClass(Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 310
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->mMetricMonitors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;

    .line 311
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->onLinkPropertiesOrCapabilitiesChanged()V

    goto :goto_e

    :cond_1e
    return-void
.end method
