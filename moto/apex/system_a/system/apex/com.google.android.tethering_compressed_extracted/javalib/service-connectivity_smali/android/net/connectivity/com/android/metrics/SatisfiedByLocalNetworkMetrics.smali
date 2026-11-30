.class public Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;
.super Ljava/lang/Object;
.source "SatisfiedByLocalNetworkMetrics.java"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;
    }
.end annotation


# static fields
.field private static final NON_THREAD_LOCAL_NETWORK_CAPABILITIES:Landroid/net/NetworkCapabilities;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mSatisfiedRequestsPerTypeAndUid:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$WfofehIQAUHRyRuVdxUNqEIgD7I(Landroid/net/NetworkRequest$Type;)Landroid/util/SparseIntArray;
    .registers 1

    .line 175
    new-instance p0, Landroid/util/SparseIntArray;

    invoke-direct {p0}, Landroid/util/SparseIntArray;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$kRMdqs58_tpMFKcPQoLmW-GLNtU(Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;Landroid/net/NetworkRequest;Landroid/net/NetworkCapabilities;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->lambda$logRequest$1(Landroid/net/NetworkRequest;Landroid/net/NetworkCapabilities;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$v-v_QsECbDsaMsLQCN7Mk5FitoI(Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->lambda$start$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrequestTypeToEnum(Landroid/net/NetworkRequest$Type;)I
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->requestTypeToEnum(Landroid/net/NetworkRequest$Type;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 104
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/16 v1, 0x24

    .line 106
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 107
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 108
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 109
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 110
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x1c

    .line 111
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 112
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x8

    .line 113
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v1, 0x3

    .line 114
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 115
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->NON_THREAD_LOCAL_NETWORK_CAPABILITIES:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 4

    .line 131
    new-instance v0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;)V
    .registers 5

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mSatisfiedRequestsPerTypeAndUid:Ljava/util/Map;

    .line 136
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mContext:Landroid/content/Context;

    .line 137
    iput-object p2, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mHandler:Landroid/os/Handler;

    .line 138
    iput-object p3, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mDeps:Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;

    return-void
.end method

.method private handleLogRequest(Landroid/net/NetworkRequest$Type;Landroid/net/NetworkCapabilities;I)V
    .registers 5

    .line 170
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 172
    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->NON_THREAD_LOCAL_NETWORK_CAPABILITIES:Landroid/net/NetworkCapabilities;

    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->satisfiedByNetworkCapabilities(Landroid/net/NetworkCapabilities;)Z

    move-result p2

    if-eqz p2, :cond_24

    .line 174
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mSatisfiedRequestsPerTypeAndUid:Ljava/util/Map;

    new-instance p2, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/SparseIntArray;

    const/4 p1, 0x0

    .line 178
    invoke-virtual {p0, p3, p1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    .line 180
    invoke-virtual {p0, p3, p1}, Landroid/util/SparseIntArray;->put(II)V

    :cond_24
    return-void
.end method

.method private synthetic lambda$logRequest$1(Landroid/net/NetworkRequest;Landroid/net/NetworkCapabilities;I)V
    .registers 4

    .line 166
    iget-object p1, p1, Landroid/net/NetworkRequest;->type:Landroid/net/NetworkRequest$Type;

    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->handleLogRequest(Landroid/net/NetworkRequest$Type;Landroid/net/NetworkCapabilities;I)V

    return-void
.end method

.method private synthetic lambda$start$0(Ljava/lang/Runnable;)V
    .registers 2

    .line 149
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static requestTypeToEnum(Landroid/net/NetworkRequest$Type;)I
    .registers 2

    .line 67
    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$1;->$SwitchMap$android$net$NetworkRequest$Type:[I

    invoke-virtual {p0}, Landroid/net/NetworkRequest$Type;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_1c

    const/4 p0, 0x0

    return p0

    :pswitch_d
    const/4 p0, 0x7

    return p0

    :pswitch_f
    const/4 p0, 0x6

    return p0

    :pswitch_11
    const/4 p0, 0x5

    return p0

    :pswitch_13
    const/4 p0, 0x4

    return p0

    :pswitch_15
    const/4 p0, 0x3

    return p0

    :pswitch_17
    const/4 p0, 0x2

    return p0

    :pswitch_19
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
    .end packed-switch
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 219
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SatisfiedByLocalNetworkMetrics: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mSatisfiedRequestsPerTypeAndUid:Ljava/util/Map;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public logRequest(Landroid/net/NetworkRequest;I)V
    .registers 6

    .line 164
    new-instance v0, Landroid/net/NetworkCapabilities;

    iget-object v1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    const/4 v1, 0x1

    .line 165
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->setMatchNonThreadLocalNetworks(Z)V

    .line 166
    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mHandler:Landroid/os/Handler;

    new-instance v2, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v0, p2}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;Landroid/net/NetworkRequest;Landroid/net/NetworkCapabilities;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPullAtom(ILjava/util/List;)I
    .registers 9

    .line 189
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    const/16 v0, 0x2807

    if-eq p1, v0, :cond_b

    const/4 p0, 0x1

    return p0

    .line 196
    :cond_b
    iget-object p1, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mSatisfiedRequestsPerTypeAndUid:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_48

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 197
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkRequest$Type;

    .line 199
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseIntArray;

    .line 201
    :goto_2e
    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_15

    .line 202
    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    .line 203
    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v4

    .line 204
    iget-object v5, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mDeps:Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;

    invoke-virtual {v5, v3, v2, v4}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;->buildStatsEvent(ILandroid/net/NetworkRequest$Type;I)Landroid/util/StatsEvent;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2e

    .line 209
    :cond_48
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mSatisfiedRequestsPerTypeAndUid:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return v1
.end method

.method public start()V
    .registers 5

    .line 145
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/StatsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/StatsManager;

    .line 146
    new-instance v1, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;)V

    const/16 v2, 0x2807

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, p0}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    return-void
.end method
