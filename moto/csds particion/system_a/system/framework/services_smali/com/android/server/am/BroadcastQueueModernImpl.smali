.class Lcom/android/server/am/BroadcastQueueModernImpl;
.super Lcom/android/server/am/BroadcastQueue;
.source "BroadcastQueueModernImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;
    }
.end annotation


# static fields
.field private static final BROADCAST_PREDICATE_ANY:Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;

.field private static final MSG_BG_ACTIVITY_START_TIMEOUT:I = 0x3

.field private static final MSG_CHECK_HEALTH:I = 0x4

.field private static final MSG_CHECK_PENDING_COLD_START_VALIDITY:I = 0x5

.field private static final MSG_DELIVERY_TIMEOUT:I = 0x2

.field private static final MSG_DELIVERY_TIMEOUT_SOFT:I = 0x8

.field private static final MSG_PROCESS_FREEZABLE_CHANGED:I = 0x6

.field private static final MSG_UID_STATE_CHANGED:I = 0x7

.field private static final MSG_UPDATE_RUNNING_LIST:I = 0x1

.field private static final QUEUE_PREDICATE_ANY:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lcom/android/server/am/BroadcastProcessQueue;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private final mBgConstants:Lcom/android/server/am/BroadcastConstants;

.field final mBroadcastConsumerDeferApply:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field final mBroadcastConsumerDeferClear:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mBroadcastConsumerSkip:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private final mBroadcastConsumerSkipAndCanceled:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field final mBroadcastRecordConsumerEnqueue:Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mCheckPendingColdStartQueued:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private final mConstants:Lcom/android/server/am/BroadcastConstants;

.field private final mFgConstants:Lcom/android/server/am/BroadcastConstants;

.field private mLastTestFailureTime:J

.field private final mLocalCallback:Landroid/os/Handler$Callback;

.field private final mLocalHandler:Landroid/os/Handler;

.field private final mMatchingRecordsCache:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/am/BroadcastRecord;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mProcessQueues:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/am/BroadcastProcessQueue;",
            ">;"
        }
    .end annotation
.end field

.field private final mRecordsLookupCache:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/am/BroadcastRecord;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mReplacedBroadcastsCache:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/BroadcastRecord;",
            ">;>;"
        }
    .end annotation
.end field

.field private mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

.field private final mRunning:[Lcom/android/server/am/BroadcastProcessQueue;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private final mUidForeground:Landroid/util/SparseBooleanArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation
.end field

.field private final mWaitingFor:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/util/function/BooleanSupplier;",
            "Ljava/util/concurrent/CountDownLatch;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$1141mqPXqA39gHvm8k1RvJok8ag(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$new$10(Lcom/android/server/am/BroadcastRecord;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Bc8YQEzHy12PudGIqUb_so0wc1k(Lcom/android/server/am/BroadcastQueueModernImpl;Landroid/content/Intent;Ljava/io/PrintWriter;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$waitForDispatched$21(Landroid/content/Intent;Ljava/io/PrintWriter;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$C5RJ8WS4-ph6TqpxWqRwmpRZYbM(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$static$9(Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Dbt5aj6m8YHI6z5vlbGzKx59iPU(Ljava/lang/String;Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$forceDelayBroadcastDelivery$23(Ljava/lang/String;Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$FwqxGeB13BtXI6tLilOP1YIci7s(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$waitForBarrier$20(Lcom/android/server/am/BroadcastProcessQueue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IA0U1TDYlMnhLy7gkIvyunwabTM(ILcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$cleanupDisabledPackageReceiversLocked$4(ILcom/android/server/am/BroadcastProcessQueue;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Jn-NgBKzxDmskII2bQFmleNAZaE(Lcom/android/server/am/BroadcastQueueModernImpl;JLjava/io/PrintWriter;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$waitForBarrier$19(JLjava/io/PrintWriter;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$N57OdIm--GFn45qEJb2p5M2c1j0(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$new$13(Lcom/android/server/am/BroadcastRecord;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$X83-5tXIY98nMlF3g1gaJ2ADxoM(Ljava/lang/String;Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$cleanupDisabledPackageReceiversLocked$6(Ljava/lang/String;Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$XfkV9LwUrXbMSXZ_yM6OxtAr1eQ(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$onApplicationCleanupLocked$1(Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_JqvQNX1XA8-KIIiUDefslI4BAk(Ljava/lang/String;Ljava/util/Set;Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$cleanupDisabledPackageReceiversLocked$5(Ljava/lang/String;Ljava/util/Set;Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$aKH6W89CmxpQmizYQp2JUZ6wn24(Lcom/android/server/am/BroadcastQueueModernImpl;Ljava/io/PrintWriter;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$waitForIdle$17(Ljava/io/PrintWriter;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$b4MnKJc-PS-dLlqKVSaxrizBeok(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;Landroid/os/BundleMerger;Lcom/android/server/am/BroadcastRecord;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$applyDeliveryGroupPolicy$2(Lcom/android/server/am/BroadcastRecord;Landroid/os/BundleMerger;Lcom/android/server/am/BroadcastRecord;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$d79aYiK04-SKNC9AXzRIc2ug0aQ(Lcom/android/server/am/BroadcastQueueModernImpl;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$new$0(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$dClEKqxFKJnbi1qh2wjbJB8LAWE(Landroid/content/Intent;Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$isDispatchedLocked$16(Landroid/content/Intent;Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$e8id_ODzsrGaHviXqkfUDpIVDZk(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$new$12(Lcom/android/server/am/BroadcastRecord;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hPIdd26uRdf2eZATmbOexHo1U30(Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$static$8(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$iMV30Exe2X2No64mUUsPPvg246Q(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$new$11(Lcom/android/server/am/BroadcastRecord;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$lnfdCht-7M9OTTQZBmWtsZyivrk(JLcom/android/server/am/BroadcastProcessQueue;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$forceDelayBroadcastDelivery$24(JLcom/android/server/am/BroadcastProcessQueue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$m8c61l981NqLdMyDrO3feOrQq_g(Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$isIdleLocked$14(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$oxpvpWm-a6-oSXTSm241ERfkGfM(JLcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$isBeyondBarrierLocked$15(JLcom/android/server/am/BroadcastProcessQueue;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ps3EsWEGtlnO4L52xRdwgD57-P4(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$waitForBarrier$18(Lcom/android/server/am/BroadcastProcessQueue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rzjNo2dDpVbgGXmx82sNJMyz2tg(Landroid/util/Pair;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$checkAndRemoveWaitingFor$22(Landroid/util/Pair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$w4vRoBy95o0W_49O1EgNsjfs3-Y(ILcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$cleanupDisabledPackageReceiversLocked$7(ILcom/android/server/am/BroadcastProcessQueue;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$wimp7yt_FsAyLko1-wOxiCNCaqo(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;Landroid/util/ArrayMap;Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/am/BroadcastQueueModernImpl;->lambda$applyDeliveryGroupPolicy$3(Lcom/android/server/am/BroadcastRecord;Landroid/util/ArrayMap;Lcom/android/server/am/BroadcastRecord;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalHandler(Lcom/android/server/am/BroadcastQueueModernImpl;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 1674
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda6;-><init>()V

    sput-object v0, Lcom/android/server/am/BroadcastQueueModernImpl;->QUEUE_PREDICATE_ANY:Ljava/util/function/Predicate;

    .line 1676
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda7;-><init>()V

    sput-object v0, Lcom/android/server/am/BroadcastQueueModernImpl;->BROADCAST_PREDICATE_ANY:Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;

    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Landroid/os/Handler;Lcom/android/server/am/BroadcastConstants;Lcom/android/server/am/BroadcastConstants;)V
    .registers 12
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "fgConstants"    # Lcom/android/server/am/BroadcastConstants;
    .param p4, "bgConstants"    # Lcom/android/server/am/BroadcastConstants;

    .line 143
    new-instance v5, Lcom/android/server/am/BroadcastSkipPolicy;

    invoke-direct {v5, p1}, Lcom/android/server/am/BroadcastSkipPolicy;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    new-instance v6, Lcom/android/server/am/BroadcastHistory;

    invoke-direct {v6, p3}, Lcom/android/server/am/BroadcastHistory;-><init>(Lcom/android/server/am/BroadcastConstants;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/server/am/BroadcastQueueModernImpl;-><init>(Lcom/android/server/am/ActivityManagerService;Landroid/os/Handler;Lcom/android/server/am/BroadcastConstants;Lcom/android/server/am/BroadcastConstants;Lcom/android/server/am/BroadcastSkipPolicy;Lcom/android/server/am/BroadcastHistory;)V

    .line 145
    return-void
.end method

.method constructor <init>(Lcom/android/server/am/ActivityManagerService;Landroid/os/Handler;Lcom/android/server/am/BroadcastConstants;Lcom/android/server/am/BroadcastConstants;Lcom/android/server/am/BroadcastSkipPolicy;Lcom/android/server/am/BroadcastHistory;)V
    .registers 13
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "fgConstants"    # Lcom/android/server/am/BroadcastConstants;
    .param p4, "bgConstants"    # Lcom/android/server/am/BroadcastConstants;
    .param p5, "skipPolicy"    # Lcom/android/server/am/BroadcastSkipPolicy;
    .param p6, "history"    # Lcom/android/server/am/BroadcastHistory;

    .line 150
    const-string/jumbo v3, "modern"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/android/server/am/BroadcastQueue;-><init>(Lcom/android/server/am/ActivityManagerService;Landroid/os/Handler;Ljava/lang/String;Lcom/android/server/am/BroadcastSkipPolicy;Lcom/android/server/am/BroadcastHistory;)V

    .line 174
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    .line 185
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mWaitingFor:Ljava/util/ArrayList;

    .line 231
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mReplacedBroadcastsCache:Ljava/util/concurrent/atomic/AtomicReference;

    .line 238
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRecordsLookupCache:Ljava/util/concurrent/atomic/AtomicReference;

    .line 246
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mMatchingRecordsCache:Ljava/util/concurrent/atomic/AtomicReference;

    .line 258
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mUidForeground:Landroid/util/SparseBooleanArray;

    .line 296
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalCallback:Landroid/os/Handler$Callback;

    .line 1683
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerSkip:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    .line 1693
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerSkipAndCanceled:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    .line 1702
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerDeferApply:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    .line 1709
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerDeferClear:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    .line 1716
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastRecordConsumerEnqueue:Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;

    .line 153
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p3

    check-cast v0, Lcom/android/server/am/BroadcastConstants;

    iput-object p3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    .line 154
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p3

    check-cast v0, Lcom/android/server/am/BroadcastConstants;

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mFgConstants:Lcom/android/server/am/BroadcastConstants;

    .line 155
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p4

    check-cast v0, Lcom/android/server/am/BroadcastConstants;

    iput-object p4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBgConstants:Lcom/android/server/am/BroadcastConstants;

    .line 157
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalCallback:Landroid/os/Handler$Callback;

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    .line 161
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastConstants;->getMaxRunningQueues()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/am/BroadcastProcessQueue;

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    .line 163
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    .line 164
    return-void
.end method

.method private applyDeliveryGroupPolicy(Lcom/android/server/am/BroadcastRecord;)V
    .registers 8
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 884
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->shouldIgnoreDeliveryGroupPolicy(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 885
    return-void

    .line 887
    :cond_f
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupPolicy()I

    move-result v0

    .line 889
    .local v0, "policy":I
    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_60

    .line 913
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown delivery group policy: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 914
    return-void

    .line 898
    :pswitch_2c
    iget-object v2, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_35

    .line 899
    return-void

    .line 901
    :cond_35
    iget-object v2, p1, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->getDeliveryGroupExtrasMerger()Landroid/os/BundleMerger;

    move-result-object v2

    .line 902
    .local v2, "extrasMerger":Landroid/os/BundleMerger;
    if-nez v2, :cond_3e

    .line 905
    return-void

    .line 907
    :cond_3e
    new-instance v3, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, p1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;Landroid/os/BundleMerger;)V

    .line 911
    .local v3, "broadcastConsumer":Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    goto :goto_47

    .line 894
    .end local v2    # "extrasMerger":Landroid/os/BundleMerger;
    .end local v3    # "broadcastConsumer":Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    :pswitch_44
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerSkipAndCanceled:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    .line 895
    .restart local v3    # "broadcastConsumer":Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    nop

    .line 916
    :goto_47
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRecordsLookupCache()Landroid/util/ArrayMap;

    move-result-object v2

    .line 917
    .local v2, "recordsLookupCache":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    sget-object v4, Lcom/android/server/am/BroadcastQueueModernImpl;->QUEUE_PREDICATE_ANY:Ljava/util/function/Predicate;

    new-instance v5, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda22;

    invoke-direct {v5, p0, p1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;Lcom/android/server/am/BroadcastRecord;Landroid/util/ArrayMap;)V

    invoke-direct {p0, v4, v5, v3, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->forEachMatchingBroadcast(Ljava/util/function/Predicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    .line 942
    invoke-virtual {v2}, Landroid/util/ArrayMap;->clear()V

    .line 943
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRecordsLookupCache:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 944
    return-void

    .line 892
    .end local v2    # "recordsLookupCache":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    .end local v3    # "broadcastConsumer":Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
    :pswitch_5f
    return-void

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_5f
        :pswitch_44
        :pswitch_2c
    .end packed-switch
.end method

.method private cancelDeliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 4
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1302
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    invoke-virtual {v0, p1}, Lcom/android/server/utils/AnrTimer;->cancel(Ljava/lang/Object;)Z

    .line 1303
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    invoke-virtual {v0}, Lcom/android/server/utils/AnrTimer;->serviceEnabled()Z

    move-result v0

    if-nez v0, :cond_14

    .line 1304
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1306
    :cond_14
    return-void
.end method

.method private checkAndRemoveWaitingFor()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1894
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mWaitingFor:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    .line 1895
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mWaitingFor:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 1904
    :cond_12
    return-void
.end method

.method private checkHealth()V
    .registers 3

    .line 1929
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1930
    :try_start_6
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->checkHealthLocked()V

    .line 1931
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1932
    return-void

    .line 1931
    :catchall_e
    move-exception v1

    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private checkHealthLocked()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1937
    :try_start_0
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->assertHealthLocked()V

    .line 1940
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    .line 1948
    goto :goto_1a

    .line 1943
    :catch_d
    move-exception v0

    .line 1946
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "BroadcastQueue"

    invoke-static {v1, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1947
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/am/BroadcastQueue;->dumpToDropBoxLocked(Ljava/lang/String;)V

    .line 1949
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1a
    return-void
.end method

.method private checkPendingColdStartValidityLocked()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 620
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-nez v0, :cond_5

    .line 621
    return-void

    .line 623
    :cond_5
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->isPendingColdStartValid()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 624
    iget-boolean v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mCheckPendingColdStartQueued:Z

    if-nez v0, :cond_20

    .line 625
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v1, v1, Lcom/android/server/am/BroadcastConstants;->PENDING_COLD_START_CHECK_INTERVAL_MILLIS:J

    const/4 v3, 0x5

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 627
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mCheckPendingColdStartQueued:Z

    goto :goto_20

    .line 630
    :cond_1d
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->clearInvalidPendingColdStart()V

    .line 632
    :cond_20
    :goto_20
    return-void
.end method

.method private cleanupUserStateLocked(Landroid/util/SparseBooleanArray;I)V
    .registers 6
    .param p1, "uidState"    # Landroid/util/SparseBooleanArray;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1666
    invoke-virtual {p1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_18

    .line 1667
    invoke-virtual {p1, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v1

    .line 1668
    .local v1, "uid":I
    invoke-static {v1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    if-ne v2, p2, :cond_15

    .line 1669
    invoke-virtual {p1, v0}, Landroid/util/SparseBooleanArray;->removeAt(I)V

    .line 1666
    .end local v1    # "uid":I
    :cond_15
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_18
    nop

    .line 1672
    .end local v0    # "i":I
    return-void
.end method

.method private clearInvalidPendingColdStart()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 601
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Clearing invalid pending cold start: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 602
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->wasActiveBroadcastReEnqueued()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 603
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    const/4 v1, 0x5

    const-string/jumbo v2, "invalid start with re-enqueued broadcast"

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    goto :goto_2d

    .line 606
    :cond_28
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->reEnqueueActiveBroadcast()V

    .line 608
    :goto_2d
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 609
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->clearRunningColdStart()V

    .line 610
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 611
    return-void
.end method

.method private clearRunningColdStart()V
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 753
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->traceProcessEnd()V

    .line 757
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    .line 760
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 761
    return-void
.end method

.method private containsAllReceivers(Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastRecord;Landroid/util/ArrayMap;)Z
    .registers 7
    .param p1, "record"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "testRecord"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/util/ArrayMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/BroadcastRecord;",
            "Lcom/android/server/am/BroadcastRecord;",
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/am/BroadcastRecord;",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 961
    .local p3, "recordsLookupCache":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    invoke-virtual {p3, p2}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v0

    .line 962
    .local v0, "idx":I
    if-lez v0, :cond_11

    .line 963
    invoke-virtual {p3, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 965
    :cond_11
    iget-object v1, p2, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-virtual {p1, v1}, Lcom/android/server/am/BroadcastRecord;->containsAllReceivers(Ljava/util/List;)Z

    move-result v1

    .line 966
    .local v1, "containsAll":Z
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p3, p2, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 967
    return v1
.end method

.method private deliveryTimeout(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 5
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1326
    const-string v0, "deliveryTimeout"

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceBegin(Ljava/lang/String;)I

    move-result v0

    .line 1327
    .local v0, "cookie":I
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1

    .line 1328
    :try_start_c
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->deliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1329
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_17

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1330
    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 1331
    return-void

    .line 1329
    :catchall_17
    move-exception v2

    :try_start_18
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v2
.end method

.method private deliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 4
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1335
    const/4 v0, 0x3

    const-string v1, "deliveryTimeoutLocked"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1337
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1338
    return-void
.end method

.method private deliveryTimeoutSoftLocked(Lcom/android/server/am/BroadcastProcessQueue;I)V
    .registers 13
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "softTimeoutMillis"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1313
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-eqz v0, :cond_1b

    .line 1317
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getCpuDelayTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/android/server/am/BroadcastProcessQueue;->lastCpuDelayTime:J

    sub-long/2addr v0, v2

    .line 1318
    .local v0, "cpuDelayTime":J
    const-wide/16 v6, 0x0

    int-to-long v8, p2

    move-wide v4, v0

    invoke-static/range {v4 .. v9}, Landroid/util/MathUtils;->constrain(JJJ)J

    move-result-wide v2

    .line 1319
    .local v2, "hardTimeoutMillis":J
    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    invoke-virtual {v4, p1, v2, v3}, Lcom/android/server/utils/AnrTimer;->start(Ljava/lang/Object;J)V

    .line 1320
    .end local v0    # "cpuDelayTime":J
    .end local v2    # "hardTimeoutMillis":J
    goto :goto_1e

    .line 1321
    :cond_1b
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->deliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1323
    :goto_1e
    return-void
.end method

.method private demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 6
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1521
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring demoteFromRunning; no active broadcast for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 1523
    return-void

    .line 1526
    :cond_1b
    const-string v0, "demoteFromRunning"

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceBegin(Ljava/lang/String;)I

    move-result v0

    .line 1528
    .local v0, "cookie":I
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->makeActiveIdle()V

    .line 1529
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->traceProcessEnd()V

    .line 1531
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningIndexOf(Lcom/android/server/am/BroadcastProcessQueue;)I

    move-result v1

    .line 1532
    .local v1, "queueIndex":I
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    const/4 v3, 0x0

    aput-object v3, v2, v1

    .line 1533
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1534
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 1538
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyStoppedRunning(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1539
    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 1540
    return-void
.end method

.method private dispatchReceivers(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 34
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "index"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/am/BroadcastRetryException;
        }
    .end annotation

    .line 1144
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    iget-object v12, v10, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    .line 1145
    .local v12, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v0, v11, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    move/from16 v13, p3

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 1149
    .local v14, "receiver":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p3}, Lcom/android/server/am/BroadcastRecord;->isAssumedDelivered(I)Z

    move-result v28

    .line 1150
    .local v28, "assumeDelivered":Z
    iget-object v0, v9, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-boolean v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessesReady:Z

    const/4 v15, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_39

    iget-boolean v0, v11, Lcom/android/server/am/BroadcastRecord;->timeoutExempt:Z

    if-nez v0, :cond_39

    if-nez v28, :cond_39

    .line 1151
    invoke-virtual {v10, v8}, Lcom/android/server/am/BroadcastProcessQueue;->setTimeoutScheduled(Z)V

    .line 1152
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/BroadcastRecord;->isForeground()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, v9, Lcom/android/server/am/BroadcastQueueModernImpl;->mFgConstants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v0, v0, Lcom/android/server/am/BroadcastConstants;->TIMEOUT:J

    goto :goto_34

    .line 1153
    :cond_30
    iget-object v0, v9, Lcom/android/server/am/BroadcastQueueModernImpl;->mBgConstants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v0, v0, Lcom/android/server/am/BroadcastConstants;->TIMEOUT:J

    :goto_34
    long-to-int v0, v0

    .line 1154
    .local v0, "softTimeoutMillis":I
    invoke-direct {v9, v10, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->startDeliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;I)V

    .line 1155
    .end local v0    # "softTimeoutMillis":I
    goto :goto_3c

    .line 1156
    :cond_39
    invoke-virtual {v10, v15}, Lcom/android/server/am/BroadcastProcessQueue;->setTimeoutScheduled(Z)V

    .line 1159
    :goto_3c
    iget-object v0, v11, Lcom/android/server/am/BroadcastRecord;->mBackgroundStartPrivileges:Landroid/app/BackgroundStartPrivileges;

    invoke-virtual {v0}, Landroid/app/BackgroundStartPrivileges;->allowsAny()Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_6d

    .line 1160
    iget-object v0, v11, Lcom/android/server/am/BroadcastRecord;->mBackgroundStartPrivileges:Landroid/app/BackgroundStartPrivileges;

    invoke-virtual {v12, v11, v0}, Lcom/android/server/am/ProcessRecord;->addOrUpdateBackgroundStartPrivileges(Landroid/os/Binder;Landroid/app/BackgroundStartPrivileges;)V

    .line 1162
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/BroadcastRecord;->isForeground()Z

    move-result v0

    if-eqz v0, :cond_55

    iget-object v0, v9, Lcom/android/server/am/BroadcastQueueModernImpl;->mFgConstants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v0, Lcom/android/server/am/BroadcastConstants;->ALLOW_BG_ACTIVITY_START_TIMEOUT:J

    goto :goto_59

    .line 1163
    :cond_55
    iget-object v0, v9, Lcom/android/server/am/BroadcastQueueModernImpl;->mBgConstants:Lcom/android/server/am/BroadcastConstants;

    iget-wide v2, v0, Lcom/android/server/am/BroadcastConstants;->ALLOW_BG_ACTIVITY_START_TIMEOUT:J

    :goto_59
    nop

    .line 1164
    .local v2, "timeout":J
    invoke-static {}, Lcom/android/internal/os/SomeArgs;->obtain()Lcom/android/internal/os/SomeArgs;

    move-result-object v0

    .line 1165
    .local v0, "args":Lcom/android/internal/os/SomeArgs;
    iput-object v12, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    .line 1166
    iput-object v11, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    .line 1167
    iget-object v4, v9, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    iget-object v5, v9, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    .line 1168
    invoke-static {v5, v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 1167
    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1170
    .end local v0    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "timeout":J
    :cond_6d
    iget-object v0, v11, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    if-eqz v0, :cond_bb

    iget-object v0, v11, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistDuration()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_bb

    .line 1171
    iget-object v0, v11, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v0}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_96

    .line 1175
    iget-object v0, v9, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v0, v0, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    iget-object v2, v11, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    .line 1177
    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistDuration()J

    move-result-wide v2

    .line 1175
    invoke-virtual {v0, v12, v1, v2, v3}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeTemporarily(Lcom/android/server/am/ProcessRecord;IJ)V

    goto :goto_bb

    .line 1179
    :cond_96
    iget-object v0, v9, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget v1, v10, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    iget-object v2, v11, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    .line 1180
    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistDuration()J

    move-result-wide v18

    iget-object v2, v11, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    .line 1181
    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistReasonCode()I

    move-result v20

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/am/BroadcastRecord;->toShortString()Ljava/lang/String;

    move-result-object v21

    iget-object v2, v11, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    .line 1182
    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistType()I

    move-result v22

    iget v2, v11, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    .line 1179
    move-object/from16 v16, v0

    move/from16 v17, v1

    move/from16 v23, v2

    invoke-virtual/range {v16 .. v23}, Lcom/android/server/am/ActivityManagerService;->tempAllowlistUidLocked(IJILjava/lang/String;II)V

    .line 1186
    :cond_bb
    :goto_bb
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-eqz v0, :cond_db

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Scheduling "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to warm "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->logv(Ljava/lang/String;)V

    .line 1187
    :cond_db
    const/4 v7, 0x4

    const-string/jumbo v0, "scheduleReceiverWarmLocked"

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v12

    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object v6, v14

    move v13, v8

    move-object v8, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 1190
    invoke-virtual {v11, v14}, Lcom/android/server/am/BroadcastRecord;->getReceiverIntent(Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v1

    .line 1191
    .local v1, "receiverIntent":Landroid/content/Intent;
    invoke-virtual {v12}, Lcom/android/server/am/ProcessRecord;->getOnewayThread()Landroid/app/IApplicationThread;

    move-result-object v2

    .line 1192
    .local v2, "thread":Landroid/app/IApplicationThread;
    if-eqz v2, :cond_21c

    .line 1194
    :try_start_f8
    iget-boolean v0, v11, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v0, :cond_11f

    .line 1195
    iget-object v0, v9, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget v4, v11, Lcom/android/server/am/BroadcastRecord;->userId:I

    iget-object v5, v11, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    iget v6, v12, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 1196
    invoke-static {v6}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v19

    iget v6, v11, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    .line 1195
    const/16 v21, 0x1

    move-object/from16 v16, v0

    move/from16 v17, v4

    move-object/from16 v18, v5

    move/from16 v20, v6

    invoke-virtual/range {v16 .. v21}, Landroid/content/pm/PackageManagerInternal;->grantImplicitAccess(ILandroid/content/Intent;IIZ)V

    goto :goto_11f

    .line 1225
    :catch_11a
    move-exception v0

    move/from16 v29, v15

    goto/16 :goto_1d1

    .line 1198
    :cond_11f
    :goto_11f
    iget-object v0, v12, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessStateRecord;->getCurProcState()I

    move-result v0

    iput v0, v10, Lcom/android/server/am/BroadcastProcessQueue;->lastProcessState:I

    .line 1199
    instance-of v0, v14, Lcom/android/server/am/BroadcastFilter;

    if-eqz v0, :cond_187

    .line 1200
    move-object v0, v14

    check-cast v0, Lcom/android/server/am/BroadcastFilter;

    invoke-direct {v9, v12, v11, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyScheduleRegisteredReceiver(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastFilter;)V

    .line 1201
    move-object v0, v14

    check-cast v0, Lcom/android/server/am/BroadcastFilter;

    iget-object v0, v0, Lcom/android/server/am/BroadcastFilter;->receiverList:Lcom/android/server/am/ReceiverList;

    iget-object v0, v0, Lcom/android/server/am/ReceiverList;->receiver:Landroid/content/IIntentReceiver;

    iget v6, v11, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    iget-object v7, v11, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    iget-object v8, v11, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    iget-boolean v4, v11, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    iget-boolean v5, v11, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    iget v3, v11, Lcom/android/server/am/BroadcastRecord;->userId:I
    :try_end_144
    .catch Landroid/os/RemoteException; {:try_start_f8 .. :try_end_144} :catch_11a

    :try_start_144
    iget-object v15, v12, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1205
    invoke-virtual {v15}, Lcom/android/server/am/ProcessStateRecord;->getReportedProcState()I

    move-result v25

    .line 1206
    iget-boolean v15, v11, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v15, :cond_158

    iget v15, v11, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    move/from16 v26, v15

    goto :goto_15a

    .line 1225
    :catch_153
    move-exception v0

    const/16 v29, 0x0

    goto/16 :goto_1d1

    .line 1206
    :cond_158
    const/16 v26, -0x1

    .line 1207
    :goto_15a
    iget-boolean v15, v11, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v15, :cond_163

    iget-object v15, v11, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;
    :try_end_160
    .catch Landroid/os/RemoteException; {:try_start_144 .. :try_end_160} :catch_153

    move-object/from16 v27, v15

    goto :goto_165

    :cond_163
    const/16 v27, 0x0

    .line 1201
    :goto_165
    const/16 v29, 0x0

    move-object v15, v2

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move/from16 v21, v4

    move/from16 v22, v5

    move/from16 v23, v28

    move/from16 v24, v3

    :try_start_17a
    invoke-interface/range {v15 .. v27}, Landroid/app/IApplicationThread;->scheduleRegisteredReceiver(Landroid/content/IIntentReceiver;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;ZZZIIILjava/lang/String;)V

    .line 1210
    if-eqz v28, :cond_1d0

    .line 1211
    const-string v0, "assuming delivered"

    invoke-direct {v9, v10, v13, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1213
    return v29

    .line 1225
    :catch_185
    move-exception v0

    goto :goto_1d1

    .line 1216
    :cond_187
    move/from16 v29, v15

    move-object v0, v14

    check-cast v0, Landroid/content/pm/ResolveInfo;

    invoke-direct {v9, v12, v11, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyScheduleReceiver(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;Landroid/content/pm/ResolveInfo;)V

    .line 1217
    move-object v0, v14

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget v3, v11, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    iget-object v4, v11, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    iget-object v5, v11, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    iget-boolean v6, v11, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    iget v7, v11, Lcom/android/server/am/BroadcastRecord;->userId:I

    iget-object v8, v12, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1220
    invoke-virtual {v8}, Lcom/android/server/am/ProcessStateRecord;->getReportedProcState()I

    move-result v25

    .line 1221
    iget-boolean v8, v11, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v8, :cond_1ad

    iget v8, v11, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    move/from16 v26, v8

    goto :goto_1af

    :cond_1ad
    const/16 v26, -0x1

    .line 1222
    :goto_1af
    iget-boolean v8, v11, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v8, :cond_1b8

    iget-object v8, v11, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    move-object/from16 v27, v8

    goto :goto_1ba

    :cond_1b8
    const/16 v27, 0x0

    .line 1217
    :goto_1ba
    const/16 v18, 0x0

    move-object v15, v2

    move-object/from16 v16, v1

    move-object/from16 v17, v0

    move/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    move/from16 v22, v6

    move/from16 v23, v28

    move/from16 v24, v7

    invoke-interface/range {v15 .. v27}, Landroid/app/IApplicationThread;->scheduleReceiver(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Landroid/content/res/CompatibilityInfo;ILjava/lang/String;Landroid/os/Bundle;ZZIIILjava/lang/String;)V
    :try_end_1d0
    .catch Landroid/os/RemoteException; {:try_start_17a .. :try_end_1d0} :catch_185

    .line 1224
    :cond_1d0
    return v13

    .line 1225
    :goto_1d1
    nop

    .line 1226
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to schedule "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " via "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1228
    .local v3, "msg":Ljava/lang/String;
    invoke-static {v3}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 1229
    const/16 v4, 0xd

    const/16 v5, 0x1a

    const-string v6, "Can\'t deliver broadcast"

    invoke-virtual {v12, v6, v4, v5, v13}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    .line 1233
    instance-of v4, v14, Landroid/content/pm/ResolveInfo;

    if-nez v4, :cond_213

    .line 1237
    const-string/jumbo v4, "remote app"

    const/4 v5, 0x5

    invoke-direct {v9, v10, v5, v4}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1239
    return v29

    .line 1234
    :cond_213
    invoke-direct/range {p0 .. p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->cancelDeliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1235
    new-instance v4, Lcom/android/server/am/BroadcastRetryException;

    invoke-direct {v4, v0}, Lcom/android/server/am/BroadcastRetryException;-><init>(Ljava/lang/Exception;)V

    throw v4

    .line 1242
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v3    # "msg":Ljava/lang/String;
    :cond_21c
    move/from16 v29, v15

    const/4 v5, 0x5

    const-string/jumbo v0, "missing IApplicationThread"

    invoke-direct {v9, v10, v5, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1244
    return v29
.end method

.method private enqueueUpdateRunningList()V
    .registers 3

    .line 290
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 291
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 292
    return-void
.end method

.method private finishOrReEnqueueActiveBroadcast(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 12
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 636
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    const-string/jumbo v1, "isActive"

    invoke-static {v0, v1}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 638
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->wasActiveBroadcastReEnqueued()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 641
    const/4 v0, 0x5

    const-string/jumbo v1, "re-enqueued broadcast delivery failed"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    goto :goto_36

    .line 644
    :cond_18
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActive()Lcom/android/server/am/BroadcastRecord;

    move-result-object v0

    .line 645
    .local v0, "record":Lcom/android/server/am/BroadcastRecord;
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveIndex()I

    move-result v1

    .line 646
    .local v1, "index":I
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    iget-object v2, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x0

    const-string/jumbo v9, "reEnqueueActiveBroadcast"

    move-object v2, p0

    move-object v3, p1

    move-object v5, v0

    move v6, v1

    invoke-direct/range {v2 .. v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 648
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->reEnqueueActiveBroadcast()V

    .line 650
    .end local v0    # "record":Lcom/android/server/am/BroadcastRecord;
    .end local v1    # "index":I
    :goto_36
    return-void
.end method

.method private finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V
    .registers 19
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "deliveryState"    # I
    .param p3, "reason"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1446
    move-object v8, p0

    move-object/from16 v9, p1

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 1447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring finishReceiverActiveLocked; no active broadcast for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 1448
    return-void

    .line 1451
    :cond_1e
    const-string v0, "finishReceiver"

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceBegin(Ljava/lang/String;)I

    move-result v10

    .line 1452
    .local v10, "cookie":I
    iget-object v11, v9, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    .line 1453
    .local v11, "app":Lcom/android/server/am/ProcessRecord;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActive()Lcom/android/server/am/BroadcastRecord;

    move-result-object v12

    .line 1454
    .local v12, "r":Lcom/android/server/am/BroadcastRecord;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveIndex()I

    move-result v13

    .line 1455
    .local v13, "index":I
    iget-object v0, v12, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 1457
    .local v14, "receiver":Ljava/lang/Object;
    move-object v0, p0

    move-object/from16 v1, p1

    move-object v2, v11

    move-object v3, v12

    move v4, v13

    move-object v5, v14

    move/from16 v6, p2

    move-object/from16 v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 1459
    const/4 v0, 0x3

    move/from16 v1, p2

    if-ne v1, v0, :cond_7b

    .line 1460
    iget v0, v12, Lcom/android/server/am/BroadcastRecord;->anrCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v12, Lcom/android/server/am/BroadcastRecord;->anrCount:I

    .line 1461
    if-eqz v11, :cond_75

    invoke-virtual {v11}, Lcom/android/server/am/ProcessRecord;->isDebugging()Z

    move-result v0

    if-nez v0, :cond_75

    .line 1462
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    invoke-virtual {v0, v9}, Lcom/android/server/utils/AnrTimer;->accept(Ljava/lang/Object;)Lcom/android/server/utils/AnrTimer$TimerLock;

    move-result-object v0

    .line 1463
    .local v0, "timer":Ljava/lang/AutoCloseable;
    invoke-static {v14}, Lcom/android/server/am/BroadcastRecord;->getReceiverPackageName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1464
    .local v2, "packageName":Ljava/lang/String;
    invoke-static {v14}, Lcom/android/server/am/BroadcastRecord;->getReceiverClassName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1465
    .local v3, "className":Ljava/lang/String;
    iget-object v4, v12, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-static {v4, v2, v3}, Lcom/android/internal/os/TimeoutRecord;->forBroadcastReceiver(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/os/TimeoutRecord;

    move-result-object v4

    .line 1466
    invoke-virtual {v4, v0}, Lcom/android/internal/os/TimeoutRecord;->setExpiredTimer(Ljava/lang/AutoCloseable;)Lcom/android/internal/os/TimeoutRecord;

    move-result-object v4

    .line 1467
    .local v4, "tr":Lcom/android/internal/os/TimeoutRecord;
    iget-object v5, v8, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v9, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v5, v6, v4}, Lcom/android/server/am/ActivityManagerService;->appNotResponding(Lcom/android/server/am/ProcessRecord;Lcom/android/internal/os/TimeoutRecord;)V

    .line 1468
    .end local v0    # "timer":Ljava/lang/AutoCloseable;
    .end local v2    # "packageName":Ljava/lang/String;
    .end local v3    # "className":Ljava/lang/String;
    .end local v4    # "tr":Lcom/android/internal/os/TimeoutRecord;
    goto :goto_84

    .line 1469
    :cond_75
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    invoke-virtual {v0, v9}, Lcom/android/server/utils/AnrTimer;->discard(Ljava/lang/Object;)Z

    goto :goto_84

    .line 1471
    :cond_7b
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->timeoutScheduled()Z

    move-result v0

    if-eqz v0, :cond_84

    .line 1472
    invoke-direct/range {p0 .. p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->cancelDeliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1476
    :cond_84
    :goto_84
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->checkAndRemoveWaitingFor()V

    .line 1478
    invoke-static {v10}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 1479
    return-void
.end method

.method private forEachMatchingBroadcast(Ljava/util/function/Predicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z
    .registers 9
    .param p1    # Ljava/util/function/Predicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "broadcastPredicate"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "broadcastConsumer"    # Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "andRemove"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/android/server/am/BroadcastProcessQueue;",
            ">;",
            "Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;",
            "Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;",
            "Z)Z"
        }
    .end annotation

    .line 1752
    .local p1, "queuePredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/am/BroadcastProcessQueue;>;"
    const/4 v0, 0x0

    .line 1753
    .local v0, "didSomething":Z
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_9
    if-ltz v1, :cond_2c

    .line 1754
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/BroadcastProcessQueue;

    .line 1755
    .local v2, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_13
    if-eqz v2, :cond_28

    .line 1756
    invoke-interface {p1, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 1757
    invoke-virtual {v2, p2, p3, p4}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcast(Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 1759
    invoke-direct {p0, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1760
    const/4 v0, 0x1

    .line 1763
    :cond_25
    iget-object v2, v2, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_13

    .line 1755
    :cond_28
    nop

    .line 1753
    .end local v2    # "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    :cond_2c
    nop

    .line 1766
    .end local v1    # "i":I
    if-eqz v0, :cond_32

    .line 1767
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 1769
    :cond_32
    return v0
.end method

.method private forEachMatchingQueue(Ljava/util/function/Predicate;Ljava/util/function/Consumer;)Z
    .registers 7
    .param p1    # Ljava/util/function/Predicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/android/server/am/BroadcastProcessQueue;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/am/BroadcastProcessQueue;",
            ">;)Z"
        }
    .end annotation

    .line 1776
    .local p1, "queuePredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/am/BroadcastProcessQueue;>;"
    .local p2, "queueConsumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/am/BroadcastProcessQueue;>;"
    const/4 v0, 0x0

    .line 1777
    .local v0, "didSomething":Z
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_9
    if-ltz v1, :cond_29

    .line 1778
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/BroadcastProcessQueue;

    .line 1779
    .local v2, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_13
    if-eqz v2, :cond_25

    .line 1780
    invoke-interface {p1, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 1781
    invoke-interface {p2, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 1782
    invoke-direct {p0, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1783
    const/4 v0, 0x1

    .line 1785
    :cond_22
    iget-object v2, v2, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_13

    .line 1779
    :cond_25
    nop

    .line 1777
    .end local v2    # "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    :cond_29
    nop

    .line 1788
    .end local v1    # "i":I
    if-eqz v0, :cond_2f

    .line 1789
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 1791
    :cond_2f
    return v0
.end method

.method private getDeliveryState(Lcom/android/server/am/BroadcastRecord;I)I
    .registers 4
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "index"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1614
    invoke-virtual {p1, p2}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v0

    return v0
.end method

.method private getRecordsLookupCache()Landroid/util/ArrayMap;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/am/BroadcastRecord;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 949
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRecordsLookupCache:Ljava/util/concurrent/atomic/AtomicReference;

    .line 950
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 951
    .local v0, "recordsLookupCache":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    if-nez v0, :cond_11

    .line 952
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    move-object v0, v1

    .line 954
    :cond_11
    return-object v0
.end method

.method private getRunningIndexOf(Lcom/android/server/am/BroadcastProcessQueue;)I
    .registers 4
    .param p1, "test"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 390
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    array-length v1, v1

    if-ge v0, v1, :cond_10

    .line 391
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_d

    return v0

    .line 390
    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    nop

    .line 393
    .end local v0    # "i":I
    const/4 v0, -0x1

    return v0
.end method

.method private getRunningSize()I
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 363
    const/4 v0, 0x0

    .line 364
    .local v0, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    array-length v2, v2

    if-ge v1, v2, :cond_12

    .line 365
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    aget-object v2, v2, v1

    if-eqz v2, :cond_f

    add-int/lit8 v0, v0, 0x1

    .line 364
    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_12
    nop

    .line 367
    .end local v1    # "i":I
    return v0
.end method

.method private getRunningUrgentCount()I
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 375
    const/4 v0, 0x0

    .line 376
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    array-length v2, v2

    if-ge v1, v2, :cond_20

    .line 377
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    aget-object v2, v2, v1

    if-eqz v2, :cond_1d

    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/server/am/BroadcastProcessQueue;->getActive()Lcom/android/server/am/BroadcastRecord;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/am/BroadcastRecord;->isUrgent()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 378
    add-int/lit8 v0, v0, 0x1

    .line 376
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_20
    nop

    .line 381
    .end local v1    # "i":I
    return v0
.end method

.method private handleProcessFreezableChanged(Lcom/android/server/am/ProcessRecord;)V
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2054
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 2055
    :try_start_6
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v2, p1, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {p0, v1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->getProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v1

    .line 2056
    .local v1, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    if-eqz v1, :cond_20

    iget-object v2, v1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-eqz v2, :cond_20

    iget-object v2, v1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v2

    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v3

    if-eq v2, v3, :cond_21

    :cond_20
    goto :goto_37

    .line 2059
    :cond_21
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->isProcessFreezable(Lcom/android/server/am/ProcessRecord;)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 2060
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastRecordConsumerEnqueue:Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;

    invoke-virtual {v1, v2}, Lcom/android/server/am/BroadcastProcessQueue;->enqueueOutgoingBroadcasts(Lcom/android/server/am/BroadcastProcessQueue$BroadcastRecordConsumer;)V

    goto :goto_2f

    .line 2063
    .end local v1    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :catchall_2d
    move-exception v1

    goto :goto_3c

    .line 2062
    .restart local v1    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :cond_2f
    :goto_2f
    invoke-direct {p0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->refreshProcessQueueLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 2063
    .end local v1    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_6 .. :try_end_33} :catchall_2d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 2064
    return-void

    .line 2057
    .restart local v1    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_37
    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_2d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 2063
    .end local v1    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_3c
    :try_start_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_2d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private isPendingColdStartValid()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 590
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    iget-object v0, v0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    if-lez v0, :cond_15

    .line 592
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    iget-object v0, v0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isKilled()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 595
    :cond_15
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    iget-object v0, v0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->isPendingStart()Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$applyDeliveryGroupPolicy$2(Lcom/android/server/am/BroadcastRecord;Landroid/os/BundleMerger;Lcom/android/server/am/BroadcastRecord;I)V
    .registers 7
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "extrasMerger"    # Landroid/os/BundleMerger;
    .param p3, "record"    # Lcom/android/server/am/BroadcastRecord;
    .param p4, "recordIndex"    # I

    .line 908
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    iget-object v1, p3, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->mergeExtras(Landroid/content/Intent;Landroid/os/BundleMerger;)V

    .line 909
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerSkipAndCanceled:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    invoke-interface {v0, p3, p4}, Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;->accept(Lcom/android/server/am/BroadcastRecord;I)V

    .line 910
    return-void
.end method

.method private synthetic lambda$applyDeliveryGroupPolicy$3(Lcom/android/server/am/BroadcastRecord;Landroid/util/ArrayMap;Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 8
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "recordsLookupCache"    # Landroid/util/ArrayMap;
    .param p3, "testRecord"    # Lcom/android/server/am/BroadcastRecord;
    .param p4, "testIndex"    # I

    .line 919
    invoke-virtual {p3, p4}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 920
    return v1

    .line 923
    :cond_c
    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    iget v2, p3, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    if-ne v0, v2, :cond_53

    iget v0, p1, Lcom/android/server/am/BroadcastRecord;->userId:I

    iget v2, p3, Lcom/android/server/am/BroadcastRecord;->userId:I

    if-ne v0, v2, :cond_53

    .line 925
    invoke-virtual {p1, p3}, Lcom/android/server/am/BroadcastRecord;->matchesDeliveryGroup(Lcom/android/server/am/BroadcastRecord;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto :goto_53

    .line 932
    :cond_1f
    iget-boolean v0, p3, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-nez v0, :cond_27

    iget-boolean v0, p3, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    if-eqz v0, :cond_28

    :cond_27
    goto :goto_4e

    .line 934
    :cond_28
    iget-object v0, p3, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-eqz v0, :cond_43

    .line 935
    invoke-virtual {p3, p4}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_3e

    .line 936
    iget-object v0, p3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/am/BroadcastRecord;->containsReceiver(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_42

    .line 937
    :cond_3e
    invoke-direct {p0, p1, p3, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->containsAllReceivers(Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastRecord;Landroid/util/ArrayMap;)Z

    move-result v0

    .line 935
    :goto_42
    return v0

    .line 939
    :cond_43
    iget-object v0, p3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/am/BroadcastRecord;->containsReceiver(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 933
    :goto_4e
    invoke-direct {p0, p1, p3, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->containsAllReceivers(Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastRecord;Landroid/util/ArrayMap;)Z

    move-result v0

    return v0

    .line 926
    :cond_53
    :goto_53
    return v1
.end method

.method private static synthetic lambda$checkAndRemoveWaitingFor$22(Landroid/util/Pair;)Z
    .registers 2
    .param p0, "pair"    # Landroid/util/Pair;

    .line 1896
    iget-object v0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/BooleanSupplier;

    invoke-interface {v0}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1897
    iget-object v0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1898
    const/4 v0, 0x1

    return v0

    .line 1900
    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method private static synthetic lambda$cleanupDisabledPackageReceiversLocked$4(ILcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 3
    .param p0, "uid"    # I
    .param p1, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1629
    iget v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    if-ne v0, p0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private static synthetic lambda$cleanupDisabledPackageReceiversLocked$5(Ljava/lang/String;Ljava/util/Set;Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 8
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "filterByClasses"    # Ljava/util/Set;
    .param p2, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p3, "i"    # I

    .line 1636
    iget-object v0, p2, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 1637
    .local v0, "receiver":Ljava/lang/Object;
    instance-of v1, v0, Landroid/content/pm/ResolveInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_25

    .line 1638
    move-object v1, v0

    check-cast v1, Landroid/content/pm/ResolveInfo;

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 1639
    .local v1, "info":Landroid/content/pm/ActivityInfo;
    iget-object v3, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    nop

    if-eqz v3, :cond_23

    iget-object v3, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 1640
    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    const/4 v2, 0x1

    goto :goto_24

    :cond_23
    nop

    .line 1639
    :goto_24
    return v2

    .line 1642
    .end local v1    # "info":Landroid/content/pm/ActivityInfo;
    :cond_25
    return v2
.end method

.method private static synthetic lambda$cleanupDisabledPackageReceiversLocked$6(Ljava/lang/String;Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 5
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "i"    # I

    .line 1647
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 1648
    .local v0, "receiver":Ljava/lang/Object;
    invoke-static {v0}, Lcom/android/server/am/BroadcastRecord;->getReceiverPackageName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method private static synthetic lambda$cleanupDisabledPackageReceiversLocked$7(ILcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 3
    .param p0, "userId"    # I
    .param p1, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1654
    iget v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    if-ne v0, p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private static synthetic lambda$forceDelayBroadcastDelivery$23(Ljava/lang/String;Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 3
    .param p0, "targetPackage"    # Ljava/lang/String;
    .param p1, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1911
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$forceDelayBroadcastDelivery$24(JLcom/android/server/am/BroadcastProcessQueue;)V
    .registers 3
    .param p0, "delayedDurationMs"    # J
    .param p2, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1912
    invoke-virtual {p2, p0, p1}, Lcom/android/server/am/BroadcastProcessQueue;->forceDelayBroadcastDelivery(J)Z

    return-void
.end method

.method private static synthetic lambda$isBeyondBarrierLocked$15(JLcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 4
    .param p0, "barrierTime"    # J
    .param p2, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1835
    invoke-virtual {p2, p0, p1}, Lcom/android/server/am/BroadcastProcessQueue;->isBeyondBarrierLocked(J)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$isDispatchedLocked$16(Landroid/content/Intent;Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 3
    .param p0, "intent"    # Landroid/content/Intent;
    .param p1, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1846
    invoke-virtual {p1, p0}, Lcom/android/server/am/BroadcastProcessQueue;->isDispatched(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$isIdleLocked$14(Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 2
    .param p0, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1823
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->isIdle()Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$new$0(Landroid/os/Message;)Z
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 297
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_a0

    .line 354
    return v1

    .line 305
    :pswitch_8
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 306
    :try_start_e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/am/BroadcastProcessQueue;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v1, v3}, Lcom/android/server/am/BroadcastQueueModernImpl;->deliveryTimeoutSoftLocked(Lcom/android/server/am/BroadcastProcessQueue;I)V

    .line 307
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_1c

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return v2

    .line 308
    :catchall_1c
    move-exception v1

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1

    .line 341
    :pswitch_22
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 342
    .local v0, "uid":I
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 343
    .local v1, "procState":I
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v3

    .line 344
    const/4 v4, 0x2

    if-ne v1, v4, :cond_3d

    .line 345
    :try_start_35
    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mUidForeground:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, v0, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_42

    .line 350
    :catchall_3b
    move-exception v2

    goto :goto_4a

    .line 347
    :cond_3d
    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mUidForeground:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 349
    :goto_42
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->refreshProcessQueuesLocked(I)V

    .line 350
    monitor-exit v3
    :try_end_46
    .catchall {:try_start_35 .. :try_end_46} :catchall_3b

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 351
    return v2

    .line 350
    :goto_4a
    :try_start_4a
    monitor-exit v3
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_3b

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v2

    .line 337
    .end local v0    # "uid":I
    .end local v1    # "procState":I
    :pswitch_4f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->handleProcessFreezableChanged(Lcom/android/server/am/ProcessRecord;)V

    .line 338
    return v2

    .line 329
    :pswitch_57
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 331
    :try_start_5d
    iput-boolean v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mCheckPendingColdStartQueued:Z

    .line 332
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->checkPendingColdStartValidityLocked()V

    .line 333
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_5d .. :try_end_63} :catchall_67

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 334
    return v2

    .line 333
    :catchall_67
    move-exception v1

    :try_start_68
    monitor-exit v0
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1

    .line 325
    :pswitch_6d
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->checkHealth()V

    .line 326
    return v2

    .line 315
    :pswitch_71
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 316
    :try_start_77
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 317
    .local v1, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v3, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/am/ProcessRecord;

    .line 318
    .local v3, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v4, v1, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/am/BroadcastRecord;

    .line 319
    .local v4, "r":Lcom/android/server/am/BroadcastRecord;
    invoke-virtual {v1}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 320
    invoke-virtual {v3, v4}, Lcom/android/server/am/ProcessRecord;->removeBackgroundStartPrivileges(Landroid/os/Binder;)V

    .line 321
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v3    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "r":Lcom/android/server/am/BroadcastRecord;
    monitor-exit v0
    :try_end_8a
    .catchall {:try_start_77 .. :try_end_8a} :catchall_8e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 322
    return v2

    .line 321
    :catchall_8e
    move-exception v1

    :try_start_8f
    monitor-exit v0
    :try_end_90
    .catchall {:try_start_8f .. :try_end_90} :catchall_8e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1

    .line 311
    :pswitch_94
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/am/BroadcastProcessQueue;

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->deliveryTimeout(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 312
    return v2

    .line 299
    :pswitch_9c
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunningList()V

    .line 300
    return v2

    :pswitch_data_a0
    .packed-switch 0x1
        :pswitch_9c
        :pswitch_94
        :pswitch_71
        :pswitch_6d
        :pswitch_57
        :pswitch_4f
        :pswitch_22
        :pswitch_8
    .end packed-switch
.end method

.method private synthetic lambda$new$10(Lcom/android/server/am/BroadcastRecord;I)V
    .registers 12
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "i"    # I

    .line 1685
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x2

    const-string/jumbo v8, "mBroadcastConsumerSkip"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v1 .. v8}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 1687
    return-void
.end method

.method private synthetic lambda$new$11(Lcom/android/server/am/BroadcastRecord;I)V
    .registers 12
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "i"    # I

    .line 1695
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x2

    const-string/jumbo v8, "mBroadcastConsumerSkipAndCanceled"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v1 .. v8}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 1697
    const/4 v0, 0x0

    iput v0, p1, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    .line 1698
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    .line 1699
    iput-object v0, p1, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    .line 1700
    return-void
.end method

.method private synthetic lambda$new$12(Lcom/android/server/am/BroadcastRecord;I)V
    .registers 12
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "i"    # I

    .line 1705
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x6

    const-string/jumbo v8, "mBroadcastConsumerDeferApply"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v1 .. v8}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 1707
    return-void
.end method

.method private synthetic lambda$new$13(Lcom/android/server/am/BroadcastRecord;I)V
    .registers 12
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p2, "i"    # I

    .line 1712
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    const-string/jumbo v8, "mBroadcastConsumerDeferClear"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v1 .. v8}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 1714
    return-void
.end method

.method private static synthetic lambda$onApplicationCleanupLocked$1(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 3
    .param p0, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p1, "i"    # I

    .line 742
    iget-object v0, p0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/server/am/BroadcastFilter;

    return v0
.end method

.method private static synthetic lambda$static$8(Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 2
    .param p0, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1675
    const/4 v0, 0x1

    return v0
.end method

.method private static synthetic lambda$static$9(Lcom/android/server/am/BroadcastRecord;I)Z
    .registers 3
    .param p0, "r"    # Lcom/android/server/am/BroadcastRecord;
    .param p1, "i"    # I

    .line 1677
    const/4 v0, 0x1

    return v0
.end method

.method private static synthetic lambda$waitForBarrier$18(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 1
    .param p0, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1861
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->addPrioritizeEarliestRequest()Z

    return-void
.end method

.method private synthetic lambda$waitForBarrier$19(JLjava/io/PrintWriter;)Z
    .registers 5
    .param p1, "now"    # J
    .param p3, "pw"    # Ljava/io/PrintWriter;

    .line 1864
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->isBeyondBarrierLocked(JLjava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$waitForBarrier$20(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 1
    .param p0, "q"    # Lcom/android/server/am/BroadcastProcessQueue;

    .line 1868
    invoke-virtual {p0}, Lcom/android/server/am/BroadcastProcessQueue;->removePrioritizeEarliestRequest()Z

    return-void
.end method

.method private synthetic lambda$waitForDispatched$21(Landroid/content/Intent;Ljava/io/PrintWriter;)Z
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 1876
    invoke-virtual {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->isDispatchedLocked(Landroid/content/Intent;Ljava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$waitForIdle$17(Ljava/io/PrintWriter;)Z
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 1853
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->isIdleLocked(Ljava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method private logBootCompletedBroadcastCompletionLatencyIfPossible(Lcom/android/server/am/BroadcastRecord;)V
    .registers 21
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2358
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 2359
    .local v1, "numReceivers":I
    :goto_e
    iget v2, v0, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    if-ge v2, v1, :cond_13

    .line 2360
    return-void

    .line 2362
    :cond_13
    iget-object v2, v0, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 2363
    .local v2, "action":Ljava/lang/String;
    const/4 v3, 0x0

    .line 2364
    .local v3, "event":I
    const-string v4, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    .line 2365
    const/4 v3, 0x1

    goto :goto_2d

    .line 2366
    :cond_24
    const-string v4, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 2367
    const/4 v3, 0x2

    .line 2369
    :cond_2d
    :goto_2d
    if-eqz v3, :cond_d8

    .line 2370
    iget-wide v4, v0, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    iget-wide v6, v0, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    sub-long/2addr v4, v6

    long-to-int v12, v4

    .line 2371
    .local v12, "dispatchLatency":I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, v0, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    sub-long/2addr v4, v6

    long-to-int v13, v4

    .line 2372
    .local v13, "completeLatency":I
    iget-wide v4, v0, Lcom/android/server/am/BroadcastRecord;->dispatchRealTime:J

    iget-wide v6, v0, Lcom/android/server/am/BroadcastRecord;->enqueueRealTime:J

    sub-long/2addr v4, v6

    long-to-int v14, v4

    .line 2374
    .local v14, "dispatchRealLatency":I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, v0, Lcom/android/server/am/BroadcastRecord;->enqueueRealTime:J

    sub-long/2addr v4, v6

    long-to-int v15, v4

    .line 2375
    .local v15, "completeRealLatency":I
    const/4 v4, 0x0

    .line 2379
    .local v4, "userType":I
    const-class v5, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v5}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Lcom/android/server/pm/UserManagerInternal;

    .line 2382
    .local v11, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    const/4 v5, 0x0

    if-eqz v11, :cond_5f

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->userId:I

    invoke-virtual {v11, v6}, Lcom/android/server/pm/UserManagerInternal;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v6

    goto :goto_60

    :cond_5f
    move-object v6, v5

    :goto_60
    move-object v10, v6

    .line 2383
    .local v10, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v10, :cond_6c

    .line 2384
    iget-object v6, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-static {v6}, Lcom/android/server/pm/UserJourneyLogger;->getUserTypeForStatsd(Ljava/lang/String;)I

    move-result v4

    move/from16 v16, v4

    goto :goto_6e

    .line 2383
    :cond_6c
    move/from16 v16, v4

    .line 2386
    .end local v4    # "userType":I
    .local v16, "userType":I
    :goto_6e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "BOOT_COMPLETED_BROADCAST_COMPLETION_LATENCY_REPORTED action:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " dispatchLatency:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " completeLatency:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " dispatchRealLatency:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " completeRealLatency:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " receiversSize:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " userId:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/server/am/BroadcastRecord;->userId:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " userType:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2394
    if-eqz v10, :cond_b6

    iget-object v5, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    :cond_b6
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2386
    const-string v5, "BroadcastQueue"

    invoke-static {v5, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2395
    const/16 v4, 0x1b5

    iget v9, v0, Lcom/android/server/am/BroadcastRecord;->userId:I

    move v5, v3

    move v6, v12

    move v7, v13

    move v8, v14

    move/from16 v17, v9

    move v9, v15

    move-object/from16 v18, v10

    .end local v10    # "userInfo":Landroid/content/pm/UserInfo;
    .local v18, "userInfo":Landroid/content/pm/UserInfo;
    move/from16 v10, v17

    move-object/from16 v17, v11

    .end local v11    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .local v17, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    move/from16 v11, v16

    invoke-static/range {v4 .. v11}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIIIII)V

    .line 2405
    .end local v12    # "dispatchLatency":I
    .end local v13    # "completeLatency":I
    .end local v14    # "dispatchRealLatency":I
    .end local v15    # "completeRealLatency":I
    .end local v16    # "userType":I
    .end local v17    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v18    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_d8
    return-void
.end method

.method private logBroadcastDeliveryEventReported(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;)V
    .registers 43
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "index"    # I
    .param p5, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2198
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-static/range {p5 .. p5}, Lcom/android/server/am/BroadcastRecord;->getReceiverUid(Ljava/lang/Object;)I

    move-result v27

    .line 2199
    .local v27, "uid":I
    iget v3, v2, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_13

    const/16 v3, 0x3e8

    :goto_11
    move v5, v3

    goto :goto_16

    :cond_13
    iget v3, v2, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    goto :goto_11

    .line 2200
    .local v5, "senderUid":I
    :goto_16
    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v28

    .line 2201
    .local v28, "actionName":Ljava/lang/String;
    move-object/from16 v13, p5

    instance-of v3, v13, Lcom/android/server/am/BroadcastFilter;

    const/4 v4, 0x2

    const/4 v6, 0x1

    if-eqz v3, :cond_26

    .line 2202
    move v7, v6

    goto :goto_27

    .line 2203
    :cond_26
    move v7, v4

    :goto_27
    nop

    .line 2206
    .local v7, "receiverType":I
    if-nez v0, :cond_31

    .line 2207
    const/4 v3, 0x0

    .line 2208
    .local v3, "type":I
    const/4 v8, -0x1

    move/from16 v29, v3

    move/from16 v30, v8

    .local v8, "receiverProcessState":I
    goto :goto_46

    .line 2209
    .end local v3    # "type":I
    .end local v8    # "receiverProcessState":I
    :cond_31
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveViaColdStart()Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 2210
    const/4 v3, 0x3

    .line 2211
    .restart local v3    # "type":I
    const/16 v8, 0x14

    move/from16 v29, v3

    move/from16 v30, v8

    .restart local v8    # "receiverProcessState":I
    goto :goto_46

    .line 2213
    .end local v3    # "type":I
    .end local v8    # "receiverProcessState":I
    :cond_3f
    const/4 v3, 0x1

    .line 2214
    .restart local v3    # "type":I
    iget v8, v0, Lcom/android/server/am/BroadcastProcessQueue;->lastProcessState:I

    move/from16 v29, v3

    move/from16 v30, v8

    .line 2218
    .end local v3    # "type":I
    .local v29, "type":I
    .local v30, "receiverProcessState":I
    :goto_46
    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    aget-wide v8, v3, p4

    iget-wide v10, v2, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    sub-long v31, v8, v10

    .line 2219
    .local v31, "dispatchDelay":J
    const-wide/16 v33, 0x0

    .line 2220
    .local v33, "receiveDelay":J
    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->terminalTime:[J

    aget-wide v8, v3, p4

    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->scheduledTime:[J

    aget-wide v10, v3, p4

    sub-long v35, v8, v10

    .line 2221
    .local v35, "finishDelay":J
    sget-boolean v3, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESSES:Z

    if-eqz v3, :cond_95

    .line 2222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Logging broadcast for "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2223
    if-eqz v1, :cond_6f

    iget-object v8, v1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_71

    :cond_6f
    const-string v8, "<null>"

    :goto_71
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", stopped="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2224
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveWasStopped()Z

    move-result v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", firstLaunch="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2225
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveFirstLaunch()Z

    move-result v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2222
    const-string v8, "BroadcastQueue"

    invoke-static {v8, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2227
    :cond_95
    if-eqz v0, :cond_e7

    .line 2228
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveWasStopped()Z

    move-result v3

    if-eqz v3, :cond_9f

    .line 2229
    move v15, v4

    goto :goto_a0

    .line 2230
    :cond_9f
    move v15, v6

    :goto_a0
    nop

    .line 2231
    .local v15, "packageState":I
    nop

    .line 2233
    if-eqz v1, :cond_ab

    iget-object v3, v1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    :goto_a8
    move-object/from16 v16, v3

    goto :goto_ad

    :cond_ab
    const/4 v3, 0x0

    goto :goto_a8

    :goto_ad
    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    move-object/from16 v17, v3

    .line 2234
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/am/BroadcastRecord;->calculateTypeForLogging()I

    move-result v18

    invoke-virtual/range {p3 .. p3}, Lcom/android/server/am/BroadcastRecord;->getDeliveryGroupPolicy()I

    move-result v19

    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getFlags()I

    move-result v20

    .line 2235
    invoke-static/range {p5 .. p5}, Lcom/android/server/am/BroadcastRecord;->getReceiverPriority(Ljava/lang/Object;)I

    move-result v21

    iget v3, v2, Lcom/android/server/am/BroadcastRecord;->callerProcState:I

    move/from16 v22, v3

    .line 2236
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveFirstLaunch()Z

    move-result v24

    .line 2231
    const/16 v3, 0x1db

    const-wide/16 v11, 0x0

    const-wide/16 v25, 0x0

    move/from16 v4, v27

    move-object/from16 v6, v28

    move/from16 v8, v29

    move-wide/from16 v9, v31

    move-wide/from16 v13, v35

    move/from16 v23, v30

    invoke-static/range {v3 .. v26}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIILjava/lang/String;IIJJJILjava/lang/String;Ljava/lang/String;IIIIIIZJ)V

    .line 2239
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/android/server/am/BroadcastProcessQueue;->setActiveFirstLaunch(Z)V

    .line 2240
    invoke-virtual {v0, v3}, Lcom/android/server/am/BroadcastProcessQueue;->setActiveWasStopped(Z)V

    .line 2242
    .end local v15    # "packageState":I
    :cond_e7
    return-void
.end method

.method private notifyFinishBroadcast(Lcom/android/server/am/BroadcastRecord;)V
    .registers 14
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2246
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0, p1}, Lcom/android/server/am/ActivityManagerService;->notifyBroadcastFinishedLocked(Lcom/android/server/am/BroadcastRecord;)V

    .line 2247
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/server/am/BroadcastRecord;->finishTime:J

    .line 2248
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p1, Lcom/android/server/am/BroadcastRecord;->nextReceiver:I

    .line 2249
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mHistory:Lcom/android/server/am/BroadcastHistory;

    invoke-virtual {v0, p1}, Lcom/android/server/am/BroadcastHistory;->onBroadcastFinishedLocked(Lcom/android/server/am/BroadcastRecord;)V

    .line 2251
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->logBootCompletedBroadcastCompletionLatencyIfPossible(Lcom/android/server/am/BroadcastRecord;)V

    .line 2253
    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_72

    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_72

    iget-object v0, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    .line 2254
    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v0, v1

    if-nez v0, :cond_72

    .line 2255
    const/4 v0, 0x0

    .line 2256
    .local v0, "manifestCount":I
    const/4 v1, 0x0

    .line 2257
    .local v1, "manifestSkipCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_39
    iget-object v3, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_59

    .line 2258
    iget-object v3, p1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Landroid/content/pm/ResolveInfo;

    if-eqz v3, :cond_56

    .line 2259
    add-int/lit8 v0, v0, 0x1

    .line 2260
    iget-object v3, p1, Lcom/android/server/am/BroadcastRecord;->delivery:[I

    aget v3, v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_56

    .line 2261
    add-int/lit8 v1, v1, 0x1

    .line 2257
    :cond_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_39

    :cond_59
    nop

    .line 2266
    .end local v2    # "i":I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p1, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    sub-long v10, v2, v4

    .line 2267
    .local v10, "dispatchTime":J
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, p1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    move v6, v0

    move v7, v1

    move-wide v8, v10

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/am/ActivityManagerService;->addBroadcastStatLocked(Ljava/lang/String;Ljava/lang/String;IIJ)V

    .line 2270
    .end local v0    # "manifestCount":I
    .end local v1    # "manifestSkipCount":I
    .end local v10    # "dispatchTime":J
    :cond_72
    return-void
.end method

.method private notifyFinishReceiver(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;)V
    .registers 8
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "index"    # I
    .param p5, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2183
    invoke-virtual {p3, p4}, Lcom/android/server/am/BroadcastRecord;->wasDeliveryAttempted(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2184
    invoke-direct/range {p0 .. p5}, Lcom/android/server/am/BroadcastQueueModernImpl;->logBroadcastDeliveryEventReported(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;)V

    .line 2187
    :cond_9
    iget v0, p3, Lcom/android/server/am/BroadcastRecord;->terminalCount:I

    iget-object v1, p3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    .line 2188
    .local v0, "recordFinished":Z
    :goto_16
    if-eqz v0, :cond_1b

    .line 2189
    invoke-direct {p0, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyFinishBroadcast(Lcom/android/server/am/BroadcastRecord;)V

    .line 2191
    :cond_1b
    return-void
.end method

.method private notifyScheduleReceiver(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;Landroid/content/pm/ResolveInfo;)V
    .registers 11
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "receiver"    # Landroid/content/pm/ResolveInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2133
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->reportUsageStatsBroadcastDispatched(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;)V

    .line 2135
    iget-object v0, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 2136
    .local v0, "receiverPackageName":Ljava/lang/String;
    iget-object v1, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-wide v1, v1, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mProcessStats:Lcom/android/server/am/ProcessStatsService;

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/android/server/am/ProcessRecord;->addPackage(Ljava/lang/String;JLcom/android/server/am/ProcessStatsService;)Z

    .line 2139
    iget-object v1, p2, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    .line 2140
    .local v1, "targetedBroadcast":Z
    :goto_1f
    iget-object v2, p2, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    .line 2141
    .local v2, "targetedSelf":Z
    if-eqz v1, :cond_34

    if-nez v2, :cond_34

    .line 2142
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    iget v4, p2, Lcom/android/server/am/BroadcastRecord;->userId:I

    const/16 v5, 0x1f

    invoke-virtual {v3, v0, v4, v5}, Landroid/app/usage/UsageStatsManagerInternal;->reportEvent(Ljava/lang/String;II)V

    .line 2146
    :cond_34
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    const/4 v4, 0x3

    invoke-virtual {v3, v0, v4}, Lcom/android/server/am/ActivityManagerService;->notifyPackageUse(Ljava/lang/String;I)V

    .line 2149
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget v4, p2, Lcom/android/server/am/BroadcastRecord;->userId:I

    iget-object v5, p2, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    .line 2150
    invoke-virtual {p2}, Lcom/android/server/am/BroadcastRecord;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2149
    invoke-virtual {v3, v0, v4, v5, v6}, Landroid/content/pm/PackageManagerInternal;->notifyComponentUsed(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 2151
    return-void
.end method

.method private notifyScheduleRegisteredReceiver(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;Lcom/android/server/am/BroadcastFilter;)V
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "receiver"    # Lcom/android/server/am/BroadcastFilter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2123
    invoke-direct {p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->reportUsageStatsBroadcastDispatched(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;)V

    .line 2124
    return-void
.end method

.method private notifyStartedRunning(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 6
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2082
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-eqz v0, :cond_40

    .line 2083
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mReceivers:Lcom/android/server/am/ProcessReceiverRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessReceiverRecord;->incrementCurReceivers()V

    .line 2086
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mInternal:Landroid/app/ActivityManagerInternal;

    iget v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    invoke-virtual {v0, v1}, Landroid/app/ActivityManagerInternal;->getRestrictionLevel(I)I

    move-result v0

    const/16 v1, 0x28

    if-ge v0, v1, :cond_22

    .line 2088
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/am/ActivityManagerService;->updateLruProcessLocked(Lcom/android/server/am/ProcessRecord;ZLcom/android/server/am/ProcessRecord;)V

    .line 2091
    :cond_22
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/OomAdjuster;->unfreezeTemporarily(Lcom/android/server/am/ProcessRecord;I)V

    .line 2094
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runningOomAdjusted:Z

    if-eqz v0, :cond_40

    .line 2095
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/android/server/am/ProcessStateRecord;->forceProcessStateUpTo(I)V

    .line 2096
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->enqueueOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 2099
    :cond_40
    return-void
.end method

.method private notifyStoppedRunning(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 4
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2107
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-eqz v0, :cond_16

    .line 2108
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    iget-object v0, v0, Lcom/android/server/am/ProcessRecord;->mReceivers:Lcom/android/server/am/ProcessReceiverRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessReceiverRecord;->decrementCurReceivers()V

    .line 2110
    iget-boolean v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->runningOomAdjusted:Z

    if-eqz v0, :cond_16

    .line 2111
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0, v1}, Lcom/android/server/am/ActivityManagerService;->enqueueOomAdjTargetLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 2114
    :cond_16
    return-void
.end method

.method private promoteToRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 5
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1487
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningIndexOf(Lcom/android/server/am/BroadcastProcessQueue;)I

    move-result v0

    .line 1488
    .local v0, "queueIndex":I
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    aput-object p1, v1, v0

    .line 1491
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-static {v1, p1}, Lcom/android/server/am/BroadcastProcessQueue;->removeFromRunnableList(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastProcessQueue;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1494
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BroadcastQueue.mRunning["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->runningTraceTrackName:Ljava/lang/String;

    .line 1495
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isPendingManifest()Z

    move-result v1

    if-nez v1, :cond_3e

    .line 1496
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isPendingOrdered()Z

    move-result v1

    if-nez v1, :cond_3e

    .line 1497
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isPendingResultTo()Z

    move-result v1

    if-eqz v1, :cond_3c

    goto :goto_3e

    :cond_3c
    const/4 v1, 0x0

    goto :goto_3f

    :cond_3e
    :goto_3e
    const/4 v1, 0x1

    :goto_3f
    iput-boolean v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->runningOomAdjusted:Z

    .line 1501
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isProcessWarm()Z

    move-result v1

    .line 1502
    .local v1, "processWarm":Z
    if-eqz v1, :cond_4a

    .line 1503
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyStartedRunning(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1508
    :cond_4a
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->makeActiveNextPending()V

    .line 1509
    if-eqz v1, :cond_53

    .line 1510
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->traceProcessRunningBegin()V

    goto :goto_56

    .line 1512
    :cond_53
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->traceProcessStartingBegin()V

    .line 1514
    :goto_56
    return-void
.end method

.method private refreshProcessQueueLocked(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 3
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2072
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-direct {p0, p1, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->setQueueProcess(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;)V

    .line 2073
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 2074
    return-void
.end method

.method private refreshProcessQueuesLocked(I)V
    .registers 4
    .param p1, "uid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2043
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/BroadcastProcessQueue;

    .line 2044
    .local v0, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_8
    if-eqz v0, :cond_12

    .line 2047
    iget-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-direct {p0, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->setQueueProcess(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;)V

    .line 2048
    iget-object v0, v0, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_8

    .line 2050
    :cond_12
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 2051
    return-void
.end method

.method private reportUsageStatsBroadcastDispatched(Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;)V
    .registers 19
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2156
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v1, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_11

    .line 2157
    iget-object v2, v1, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    invoke-virtual {v2}, Landroid/app/BroadcastOptions;->getIdForResponseEvent()J

    move-result-wide v5

    goto :goto_12

    :cond_11
    move-wide v5, v3

    .line 2158
    .local v5, "idForResponseEvent":J
    :goto_12
    cmp-long v2, v5, v3

    if-gtz v2, :cond_17

    return-void

    .line 2161
    :cond_17
    iget-object v2, v1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_26

    .line 2162
    iget-object v2, v1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v2

    .local v2, "targetPackage":Ljava/lang/String;
    goto :goto_3a

    .line 2163
    .end local v2    # "targetPackage":Ljava/lang/String;
    :cond_26
    iget-object v2, v1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 2164
    iget-object v2, v1, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .restart local v2    # "targetPackage":Ljava/lang/String;
    goto :goto_3a

    .line 2166
    .end local v2    # "targetPackage":Ljava/lang/String;
    :cond_39
    const/4 v2, 0x0

    .line 2168
    .restart local v2    # "targetPackage":Ljava/lang/String;
    :goto_3a
    if-nez v2, :cond_3d

    return-void

    .line 2170
    :cond_3d
    iget-object v3, v0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v7, v3, Lcom/android/server/am/ActivityManagerService;->mUsageStatsService:Landroid/app/usage/UsageStatsManagerInternal;

    iget v8, v1, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    iget v3, v1, Lcom/android/server/am/BroadcastRecord;->userId:I

    .line 2171
    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v10

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iget-object v3, v0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    move-object/from16 v4, p1

    iget v9, v4, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 2172
    invoke-virtual {v3, v9}, Lcom/android/server/am/ActivityManagerService;->getUidStateLocked(I)I

    move-result v15

    .line 2170
    move-object v9, v2

    move-wide v11, v5

    invoke-virtual/range {v7 .. v15}, Landroid/app/usage/UsageStatsManagerInternal;->reportBroadcastDispatched(ILjava/lang/String;Landroid/os/UserHandle;JJI)V

    .line 2173
    return-void
.end method

.method private scheduleReceiverColdLocked(Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 34
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 981
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v2

    const-string/jumbo v3, "isActive"

    invoke-static {v2, v3}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 984
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/server/am/BroadcastProcessQueue;->setActiveViaColdStart(Z)V

    .line 986
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActive()Lcom/android/server/am/BroadcastRecord;

    move-result-object v3

    .line 987
    .local v3, "r":Lcom/android/server/am/BroadcastRecord;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveIndex()I

    move-result v4

    .line 988
    .local v4, "index":I
    iget-object v5, v3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 991
    .local v5, "receiver":Ljava/lang/Object;
    instance-of v6, v5, Lcom/android/server/am/BroadcastFilter;

    const/4 v7, 0x2

    const/4 v8, 0x0

    if-eqz v6, :cond_2e

    .line 992
    iput-object v8, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    .line 993
    const-string v6, "BroadcastFilter for cold app"

    invoke-direct {v0, v1, v7, v6}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 995
    return v2

    .line 998
    :cond_2e
    invoke-direct {v0, v1, v3, v4}, Lcom/android/server/am/BroadcastQueueModernImpl;->shouldSkipReceiver(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastRecord;I)Ljava/lang/String;

    move-result-object v6

    .line 999
    .local v6, "skipReason":Ljava/lang/String;
    if-eqz v6, :cond_3a

    .line 1000
    iput-object v8, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1001
    invoke-direct {v0, v1, v7, v6}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1002
    return v2

    .line 1005
    :cond_3a
    move-object v7, v5

    check-cast v7, Landroid/content/pm/ResolveInfo;

    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 1006
    .local v7, "info":Landroid/content/pm/ApplicationInfo;
    move-object v9, v5

    check-cast v9, Landroid/content/pm/ResolveInfo;

    iget-object v9, v9, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v9}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v14

    .line 1008
    .local v14, "component":Landroid/content/ComponentName;
    iget v9, v7, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v10, 0x200000

    and-int/2addr v9, v10

    if-eqz v9, :cond_54

    .line 1009
    invoke-virtual {v1, v2}, Lcom/android/server/am/BroadcastProcessQueue;->setActiveWasStopped(Z)V

    .line 1011
    :cond_54
    iget-object v9, v3, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getFlags()I

    move-result v9

    or-int/lit8 v18, v9, 0x4

    .line 1012
    .local v18, "intentFlags":I
    iget-object v9, v0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v10, v7, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget v11, v3, Lcom/android/server/am/BroadcastRecord;->userId:I

    invoke-virtual {v9, v10, v11}, Lcom/android/server/am/ActivityManagerService;->wasPackageEverLaunched(Ljava/lang/String;I)Z

    move-result v9

    xor-int/2addr v9, v2

    move v13, v9

    .line 1013
    .local v13, "firstLaunch":Z
    invoke-virtual {v1, v13}, Lcom/android/server/am/BroadcastProcessQueue;->setActiveFirstLaunch(Z)V

    .line 1015
    new-instance v9, Lcom/android/server/am/HostingRecord;

    iget-object v10, v3, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    .line 1016
    invoke-virtual {v10}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3}, Lcom/android/server/am/BroadcastRecord;->getHostingRecordTriggerType()Ljava/lang/String;

    move-result-object v11

    const-string v12, "broadcast"

    invoke-direct {v9, v12, v14, v10, v11}, Lcom/android/server/am/HostingRecord;-><init>(Ljava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;)V

    move-object v12, v9

    .line 1019
    .local v12, "hostingRecord":Lcom/android/server/am/HostingRecord;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "caller:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v3, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v3, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v9}, Lcom/android/server/am/HostingRecord;->setExtraInfo(Ljava/lang/String;)V

    .line 1021
    iget-object v9, v3, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    const/16 v19, 0x0

    nop

    if-eqz v9, :cond_b2

    iget-object v9, v3, Lcom/android/server/am/BroadcastRecord;->options:Landroid/app/BroadcastOptions;

    .line 1022
    invoke-virtual {v9}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistDuration()J

    move-result-wide v9

    const-wide/16 v15, 0x0

    cmp-long v9, v9, v15

    if-lez v9, :cond_b2

    move v9, v2

    goto :goto_b4

    :cond_b2
    move/from16 v9, v19

    :goto_b4
    move/from16 v20, v9

    .line 1023
    .local v20, "isActivityCapable":Z
    if-eqz v20, :cond_ba

    move v15, v2

    goto :goto_bc

    .line 1024
    :cond_ba
    move/from16 v15, v19

    :goto_bc
    nop

    .line 1025
    .local v15, "zygotePolicyFlags":I
    iget-object v9, v3, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getFlags()I

    move-result v9

    const/high16 v10, 0x2000000

    and-int/2addr v9, v10

    if-eqz v9, :cond_cb

    move/from16 v16, v2

    goto :goto_cd

    :cond_cb
    move/from16 v16, v19

    .line 1028
    .local v16, "allowWhileBooting":Z
    :goto_cd
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v27

    .line 1029
    .local v27, "startTimeNs":J
    sget-boolean v9, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-eqz v9, :cond_f1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Scheduling "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " to cold "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/android/server/am/BroadcastQueue;->logv(Ljava/lang/String;)V

    .line 1030
    :cond_f1
    iget-object v9, v0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v10, v1, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    const/16 v17, 0x1

    const/16 v21, 0x0

    move-object v11, v7

    move-object/from16 v29, v12

    .end local v12    # "hostingRecord":Lcom/android/server/am/HostingRecord;
    .local v29, "hostingRecord":Lcom/android/server/am/HostingRecord;
    move/from16 v12, v17

    move/from16 v30, v13

    .end local v13    # "firstLaunch":Z
    .local v30, "firstLaunch":Z
    move/from16 v13, v18

    move-object/from16 v31, v14

    .end local v14    # "component":Landroid/content/ComponentName;
    .local v31, "component":Landroid/content/ComponentName;
    move-object/from16 v14, v29

    move/from16 v17, v21

    invoke-virtual/range {v9 .. v17}, Lcom/android/server/am/ActivityManagerService;->startProcessLocked(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;ZILcom/android/server/am/HostingRecord;IZZ)Lcom/android/server/am/ProcessRecord;

    move-result-object v9

    iput-object v9, v1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    .line 1032
    iget-object v9, v1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-nez v9, :cond_11c

    .line 1033
    iput-object v8, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1034
    const/4 v8, 0x5

    const-string/jumbo v9, "startProcessLocked failed"

    invoke-direct {v0, v1, v8, v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1036
    return v2

    .line 1039
    :cond_11c
    iget-object v2, v0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessList;->getAppStartInfoTracker()Lcom/android/server/am/AppStartInfoTracker;

    move-result-object v21

    iget-object v2, v1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    .line 1040
    invoke-virtual {v3, v5}, Lcom/android/server/am/BroadcastRecord;->getReceiverIntent(Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v25

    iget-boolean v8, v3, Lcom/android/server/am/BroadcastRecord;->alarm:Z

    .line 1039
    move-wide/from16 v22, v27

    move-object/from16 v24, v2

    move/from16 v26, v8

    invoke-virtual/range {v21 .. v26}, Lcom/android/server/am/AppStartInfoTracker;->handleProcessBroadcastStart(JLcom/android/server/am/ProcessRecord;Landroid/content/Intent;Z)V

    .line 1041
    return v19
.end method

.method private scheduleReceiverWarmLocked(Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 8
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/am/BroadcastRetryException;
        }
    .end annotation

    .line 1060
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v0

    const-string/jumbo v1, "isActive"

    invoke-static {v0, v1}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 1062
    const-string/jumbo v0, "scheduleReceiverWarmLocked"

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceBegin(Ljava/lang/String;)I

    move-result v0

    .line 1063
    .local v0, "cookie":I
    :goto_11
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v1

    if-eqz v1, :cond_57

    .line 1064
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActive()Lcom/android/server/am/BroadcastRecord;

    move-result-object v1

    .line 1065
    .local v1, "r":Lcom/android/server/am/BroadcastRecord;
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveIndex()I

    move-result v2

    .line 1067
    .local v2, "index":I
    iget v3, v1, Lcom/android/server/am/BroadcastRecord;->terminalCount:I

    if-nez v3, :cond_35

    .line 1068
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/android/server/am/BroadcastRecord;->dispatchTime:J

    .line 1069
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/android/server/am/BroadcastRecord;->dispatchRealTime:J

    .line 1070
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/android/server/am/BroadcastRecord;->dispatchClockTime:J

    .line 1073
    :cond_35
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->shouldSkipReceiver(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastRecord;I)Ljava/lang/String;

    move-result-object v3

    .line 1074
    .local v3, "skipReason":Ljava/lang/String;
    if-nez v3, :cond_48

    .line 1075
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->dispatchReceivers(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastRecord;I)Z

    move-result v4

    .line 1076
    .local v4, "isBlockingDispatch":Z
    if-eqz v4, :cond_46

    .line 1077
    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 1078
    const/4 v5, 0x0

    return v5

    .line 1076
    :cond_46
    nop

    .line 1080
    .end local v4    # "isBlockingDispatch":Z
    goto :goto_4c

    .line 1081
    :cond_48
    const/4 v4, 0x2

    invoke-direct {p0, p1, v4, v3}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1084
    :goto_4c
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->shouldRetire(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result v4

    if-eqz v4, :cond_53

    .line 1085
    goto :goto_57

    .line 1089
    :cond_53
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->makeActiveNextPending()V

    .line 1090
    .end local v1    # "r":Lcom/android/server/am/BroadcastRecord;
    .end local v2    # "index":I
    .end local v3    # "skipReason":Ljava/lang/String;
    goto :goto_11

    .line 1091
    :cond_57
    :goto_57
    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 1092
    const/4 v1, 0x1

    return v1
.end method

.method private scheduleResultTo(Lcom/android/server/am/BroadcastRecord;)V
    .registers 21
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1254
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v2, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    if-nez v0, :cond_9

    return-void

    .line 1255
    :cond_9
    iget-object v3, v2, Lcom/android/server/am/BroadcastRecord;->resultToApp:Lcom/android/server/am/ProcessRecord;

    .line 1256
    .local v3, "app":Lcom/android/server/am/ProcessRecord;
    const/4 v4, 0x0

    if-eqz v3, :cond_13

    invoke-virtual {v3}, Lcom/android/server/am/ProcessRecord;->getOnewayThread()Landroid/app/IApplicationThread;

    move-result-object v0

    goto :goto_14

    :cond_13
    move-object v0, v4

    :goto_14
    move-object/from16 v18, v0

    .line 1257
    .local v18, "thread":Landroid/app/IApplicationThread;
    if-eqz v18, :cond_a2

    .line 1258
    iget-object v0, v1, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    const/4 v5, 0x2

    invoke-virtual {v0, v3, v5}, Lcom/android/server/am/OomAdjuster;->unfreezeTemporarily(Lcom/android/server/am/ProcessRecord;I)V

    .line 1260
    iget-boolean v0, v2, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v0, :cond_3e

    iget v0, v3, Lcom/android/server/am/ProcessRecord;->uid:I

    iget v5, v2, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    if-eq v0, v5, :cond_3e

    .line 1261
    iget-object v0, v1, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v0, Lcom/android/server/am/ActivityManagerService;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    iget v6, v2, Lcom/android/server/am/BroadcastRecord;->userId:I

    iget-object v7, v2, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    iget v0, v3, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 1262
    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v8

    iget v9, v2, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    .line 1261
    const/4 v10, 0x1

    invoke-virtual/range {v5 .. v10}, Landroid/content/pm/PackageManagerInternal;->grantImplicitAccess(ILandroid/content/Intent;IIZ)V

    .line 1265
    :cond_3e
    const/4 v0, 0x1

    .line 1266
    .local v0, "assumeDelivered":Z
    :try_start_3f
    iget-object v6, v2, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    iget-object v7, v2, Lcom/android/server/am/BroadcastRecord;->intent:Landroid/content/Intent;

    iget v8, v2, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    iget-object v9, v2, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    iget-object v10, v2, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    iget-boolean v12, v2, Lcom/android/server/am/BroadcastRecord;->initialSticky:Z

    iget v14, v2, Lcom/android/server/am/BroadcastRecord;->userId:I

    iget-object v5, v3, Lcom/android/server/am/ProcessRecord;->mState:Lcom/android/server/am/ProcessStateRecord;

    .line 1270
    invoke-virtual {v5}, Lcom/android/server/am/ProcessStateRecord;->getReportedProcState()I

    move-result v15

    .line 1271
    iget-boolean v5, v2, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v5, :cond_5e

    iget v5, v2, Lcom/android/server/am/BroadcastRecord;->callingUid:I

    :goto_59
    move/from16 v16, v5

    goto :goto_60

    .line 1273
    .end local v0    # "assumeDelivered":Z
    :catch_5c
    move-exception v0

    goto :goto_73

    .line 1271
    .restart local v0    # "assumeDelivered":Z
    :cond_5e
    const/4 v5, -0x1

    goto :goto_59

    .line 1272
    :goto_60
    iget-boolean v5, v2, Lcom/android/server/am/BroadcastRecord;->shareIdentity:Z

    if-eqz v5, :cond_69

    iget-object v5, v2, Lcom/android/server/am/BroadcastRecord;->callerPackage:Ljava/lang/String;

    move-object/from16 v17, v5

    goto :goto_6b

    :cond_69
    move-object/from16 v17, v4

    .line 1266
    :goto_6b
    const/4 v11, 0x0

    const/4 v13, 0x1

    move-object/from16 v5, v18

    invoke-interface/range {v5 .. v17}, Landroid/app/IApplicationThread;->scheduleRegisteredReceiver(Landroid/content/IIntentReceiver;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;ZZZIIILjava/lang/String;)V
    :try_end_72
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_72} :catch_5c

    .line 1278
    .end local v0    # "assumeDelivered":Z
    goto :goto_a2

    .line 1273
    :goto_73
    nop

    .line 1274
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to schedule result of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " via "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1275
    .local v5, "msg":Ljava/lang/String;
    invoke-static {v5}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 1276
    const/16 v6, 0x1a

    const/4 v7, 0x1

    const-string v8, "Can\'t deliver broadcast"

    const/16 v9, 0xd

    invoke-virtual {v3, v8, v9, v6, v7}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    .line 1281
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v5    # "msg":Ljava/lang/String;
    :cond_a2
    :goto_a2
    iput-object v4, v2, Lcom/android/server/am/BroadcastRecord;->resultTo:Landroid/content/IIntentReceiver;

    .line 1282
    return-void
.end method

.method private setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V
    .registers 15
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "index"    # I
    .param p5, "receiver"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "newDeliveryState"    # I
    .param p7, "reason"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1551
    const-string/jumbo v0, "setDeliveryState"

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceBegin(Ljava/lang/String;)I

    move-result v0

    .line 1554
    .local v0, "cookie":I
    invoke-direct {p0, p3, p4}, Lcom/android/server/am/BroadcastQueueModernImpl;->getDeliveryState(Lcom/android/server/am/BroadcastRecord;I)I

    move-result v1

    .line 1555
    .local v1, "oldDeliveryState":I
    invoke-virtual {p3, p4, p6, p7}, Lcom/android/server/am/BroadcastRecord;->setDeliveryState(IILjava/lang/String;)Z

    move-result v2

    .line 1559
    .local v2, "beyondCountChanged":Z
    if-eqz p1, :cond_23

    .line 1560
    const/4 v3, 0x4

    if-ne p6, v3, :cond_18

    .line 1561
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->traceActiveBegin()V

    goto :goto_23

    .line 1562
    :cond_18
    if-ne v1, v3, :cond_23

    .line 1563
    invoke-static {p6}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 1564
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->traceActiveEnd()V

    .line 1570
    :cond_23
    :goto_23
    invoke-static {v1}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v3

    if-nez v3, :cond_7b

    .line 1571
    invoke-static {p6}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 1572
    sget-boolean v3, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-eqz v3, :cond_78

    const/4 v3, 0x1

    if-eq p6, v3, :cond_78

    .line 1574
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Delivery state of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " via "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " changed from "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1576
    invoke-static {v1}, Lcom/android/server/am/BroadcastRecord;->deliveryStateToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1577
    invoke-static {p6}, Lcom/android/server/am/BroadcastRecord;->deliveryStateToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " because "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1574
    invoke-static {v3}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 1580
    :cond_78
    invoke-direct/range {p0 .. p5}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyFinishReceiver(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;)V

    .line 1585
    :cond_7b
    if-eqz v2, :cond_c9

    .line 1586
    iget v3, p3, Lcom/android/server/am/BroadcastRecord;->beyondCount:I

    iget-object v4, p3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_8a

    .line 1587
    invoke-direct {p0, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->scheduleResultTo(Lcom/android/server/am/BroadcastRecord;)V

    .line 1592
    :cond_8a
    iget-boolean v3, p3, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-nez v3, :cond_92

    iget-boolean v3, p3, Lcom/android/server/am/BroadcastRecord;->prioritized:Z

    if-eqz v3, :cond_c9

    .line 1593
    :cond_92
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_93
    iget-object v4, p3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_c5

    .line 1594
    invoke-direct {p0, p3, v3}, Lcom/android/server/am/BroadcastQueueModernImpl;->getDeliveryState(Lcom/android/server/am/BroadcastRecord;I)I

    move-result v4

    invoke-static {v4}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v4

    if-eqz v4, :cond_a7

    if-ne v3, p4, :cond_c2

    .line 1595
    :cond_a7
    iget-object v4, p3, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 1596
    .local v4, "otherReceiver":Ljava/lang/Object;
    nop

    .line 1597
    invoke-static {v4}, Lcom/android/server/am/BroadcastRecord;->getReceiverProcessName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 1598
    invoke-static {v4}, Lcom/android/server/am/BroadcastRecord;->getReceiverUid(Ljava/lang/Object;)I

    move-result v6

    .line 1596
    invoke-virtual {p0, v5, v6}, Lcom/android/server/am/BroadcastQueueModernImpl;->getProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v5

    .line 1599
    .local v5, "otherQueue":Lcom/android/server/am/BroadcastProcessQueue;
    if-eqz v5, :cond_c2

    .line 1600
    invoke-virtual {v5}, Lcom/android/server/am/BroadcastProcessQueue;->invalidateRunnableAt()V

    .line 1601
    invoke-direct {p0, v5}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1593
    .end local v4    # "otherReceiver":Ljava/lang/Object;
    .end local v5    # "otherQueue":Lcom/android/server/am/BroadcastProcessQueue;
    :cond_c2
    add-int/lit8 v3, v3, 0x1

    goto :goto_93

    :cond_c5
    nop

    .line 1605
    .end local v3    # "i":I
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 1609
    :cond_c9
    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 1610
    return-void
.end method

.method private setQueueProcess(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;)V
    .registers 6
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 2020
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mUidForeground:Landroid/util/SparseBooleanArray;

    iget v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v0

    .line 2021
    invoke-virtual {p0, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->isProcessFreezable(Lcom/android/server/am/ProcessRecord;)Z

    move-result v1

    .line 2020
    invoke-virtual {p1, p2, v0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessAndUidState(Lcom/android/server/am/ProcessRecord;ZZ)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 2022
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 2024
    :cond_16
    return-void
.end method

.method private shouldRetire(Lcom/android/server/am/BroadcastProcessQueue;)Z
    .registers 7
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1425
    iget v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->isCore(I)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_29

    .line 1426
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveAssumedDeliveryCountSinceIdle()I

    move-result v0

    .line 1427
    .local v0, "nonBlockingDeliveryCount":I
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveCountSinceIdle()I

    move-result v3

    .line 1428
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveAssumedDeliveryCountSinceIdle()I

    move-result v4

    sub-int/2addr v3, v4

    .line 1429
    .local v3, "blockingDeliveryCount":I
    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    iget v4, v4, Lcom/android/server/am/BroadcastConstants;->MAX_CORE_RUNNING_BLOCKING_BROADCASTS:I

    if-ge v3, v4, :cond_23

    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    iget v4, v4, Lcom/android/server/am/BroadcastConstants;->MAX_CORE_RUNNING_NON_BLOCKING_BROADCASTS:I

    if-lt v0, v4, :cond_24

    :cond_23
    goto :goto_26

    :cond_24
    move v4, v2

    goto :goto_27

    :goto_26
    move v4, v1

    :goto_27
    move v0, v4

    .line 1432
    .end local v3    # "blockingDeliveryCount":I
    .local v0, "shouldRetire":Z
    goto :goto_37

    .line 1433
    .end local v0    # "shouldRetire":Z
    :cond_29
    nop

    .line 1434
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveCountSinceIdle()I

    move-result v0

    iget-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    iget v3, v3, Lcom/android/server/am/BroadcastConstants;->MAX_RUNNING_ACTIVE_BROADCASTS:I

    if-lt v0, v3, :cond_36

    move v0, v1

    goto :goto_37

    :cond_36
    move v0, v2

    .line 1437
    .restart local v0    # "shouldRetire":Z
    :goto_37
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isRunnable()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isProcessWarm()Z

    move-result v3

    if-eqz v3, :cond_45

    if-eqz v0, :cond_46

    :cond_45
    goto :goto_47

    :cond_46
    move v1, v2

    :goto_47
    return v1
.end method

.method private shouldSkipReceiver(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastRecord;I)Ljava/lang/String;
    .registers 11
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "index"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1102
    invoke-direct {p0, p2, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->getDeliveryState(Lcom/android/server/am/BroadcastRecord;I)I

    move-result v0

    .line 1103
    .local v0, "oldDeliveryState":I
    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    .line 1104
    .local v1, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v2, p2, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 1107
    .local v2, "receiver":Ljava/lang/Object;
    invoke-static {v0}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 1108
    const-string v3, "already terminal state"

    return-object v3

    .line 1112
    :cond_15
    if-eqz v1, :cond_21

    invoke-virtual {v1}, Lcom/android/server/am/ProcessRecord;->isInFullBackup()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 1113
    const-string/jumbo v3, "isInFullBackup"

    return-object v3

    .line 1115
    :cond_21
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mSkipPolicy:Lcom/android/server/am/BroadcastSkipPolicy;

    invoke-virtual {v3, p2, v2}, Lcom/android/server/am/BroadcastSkipPolicy;->shouldSkipMessage(Lcom/android/server/am/BroadcastRecord;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1116
    .local v3, "skipReason":Ljava/lang/String;
    if-eqz v3, :cond_2a

    .line 1117
    return-object v3

    .line 1119
    :cond_2a
    invoke-virtual {p2, v2}, Lcom/android/server/am/BroadcastRecord;->getReceiverIntent(Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v4

    .line 1120
    .local v4, "receiverIntent":Landroid/content/Intent;
    if-nez v4, :cond_34

    .line 1121
    const-string/jumbo v5, "getReceiverIntent"

    return-object v5

    .line 1125
    :cond_34
    instance-of v5, v2, Lcom/android/server/am/BroadcastFilter;

    nop

    if-eqz v5, :cond_49

    move-object v5, v2

    check-cast v5, Lcom/android/server/am/BroadcastFilter;

    iget-object v5, v5, Lcom/android/server/am/BroadcastFilter;->receiverList:Lcom/android/server/am/ReceiverList;

    iget v5, v5, Lcom/android/server/am/ReceiverList;->pid:I

    .line 1126
    invoke-virtual {v1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v6

    if-eq v5, v6, :cond_49

    .line 1127
    const-string v5, "BroadcastFilter for mismatched PID"

    return-object v5

    .line 1130
    :cond_49
    const/4 v5, 0x0

    return-object v5
.end method

.method private skipAndCancelReplacedBroadcasts(Landroid/util/ArraySet;)V
    .registers 6
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/BroadcastRecord;",
            ">;)V"
        }
    .end annotation

    .line 871
    .local p1, "replacedBroadcasts":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/BroadcastRecord;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 872
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/BroadcastRecord;

    .line 874
    .local v1, "r":Lcom/android/server/am/BroadcastRecord;
    const/4 v2, 0x0

    .local v2, "rcvrIdx":I
    :goto_e
    iget-object v3, v1, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_28

    .line 875
    invoke-virtual {v1, v2}, Lcom/android/server/am/BroadcastRecord;->getDeliveryState(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/server/am/BroadcastRecord;->isDeliveryStateTerminal(I)Z

    move-result v3

    if-nez v3, :cond_25

    .line 876
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerSkipAndCanceled:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    invoke-interface {v3, v1, v2}, Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;->accept(Lcom/android/server/am/BroadcastRecord;I)V

    .line 874
    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_28
    nop

    .line 871
    .end local v1    # "r":Lcom/android/server/am/BroadcastRecord;
    .end local v2    # "rcvrIdx":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2c
    nop

    .line 880
    .end local v0    # "i":I
    return-void
.end method

.method private startDeliveryTimeoutLocked(Lcom/android/server/am/BroadcastProcessQueue;I)V
    .registers 7
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "softTimeoutMillis"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1289
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    invoke-virtual {v0}, Lcom/android/server/utils/AnrTimer;->serviceEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1290
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mAnrTimer:Lcom/android/server/am/BroadcastQueueModernImpl$BroadcastAnrTimer;

    int-to-long v1, p2

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/server/utils/AnrTimer;->start(Ljava/lang/Object;J)V

    goto :goto_26

    .line 1292
    :cond_f
    iget-object v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getCpuDelayTime()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/server/am/BroadcastProcessQueue;->lastCpuDelayTime:J

    .line 1293
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    const/16 v2, 0x8

    const/4 v3, 0x0

    invoke-static {v1, v2, p2, v3, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    int-to-long v2, p2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1296
    :goto_26
    return-void
.end method

.method private testAllProcessQueues(Ljava/util/function/Predicate;Ljava/lang/String;Ljava/io/PrintWriter;)Z
    .registers 13
    .param p1    # Ljava/util/function/Predicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "label"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/android/server/am/BroadcastProcessQueue;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/io/PrintWriter;",
            ")Z"
        }
    .end annotation

    .line 1726
    .local p1, "test":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/am/BroadcastProcessQueue;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const-string v2, "Test "

    if-ge v0, v1, :cond_60

    .line 1727
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/BroadcastProcessQueue;

    .line 1728
    .local v1, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_13
    if-eqz v1, :cond_5c

    .line 1729
    invoke-interface {p1, v1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_59

    .line 1730
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 1731
    .local v3, "now":J
    iget-wide v5, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLastTestFailureTime:J

    const-wide/16 v7, 0x3e8

    add-long/2addr v5, v7

    cmp-long v5, v3, v5

    if-lez v5, :cond_57

    .line 1732
    iput-wide v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLastTestFailureTime:J

    .line 1733
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " failed due to "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/android/server/am/BroadcastProcessQueue;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1734
    invoke-virtual {v1}, Lcom/android/server/am/BroadcastProcessQueue;->describeStateLocked()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1733
    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1735
    invoke-virtual {p3}, Ljava/io/PrintWriter;->flush()V

    .line 1737
    :cond_57
    const/4 v2, 0x0

    return v2

    .line 1739
    .end local v3    # "now":J
    :cond_59
    iget-object v1, v1, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_13

    .line 1728
    :cond_5c
    nop

    .line 1726
    .end local v1    # "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_60
    nop

    .line 1742
    .end local v0    # "i":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " passed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1743
    invoke-virtual {p3}, Ljava/io/PrintWriter;->flush()V

    .line 1744
    const/4 v0, 0x1

    return v0
.end method

.method private updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 11
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 406
    invoke-direct {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningIndexOf(Lcom/android/server/am/BroadcastProcessQueue;)I

    move-result v0

    if-ltz v0, :cond_7

    .line 409
    return-void

    .line 415
    :cond_7
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerDeferApply:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerDeferClear:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    invoke-virtual {p1, v0, v1}, Lcom/android/server/am/BroadcastProcessQueue;->updateDeferredStates(Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;)V

    .line 416
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->updateRunnableAt()V

    .line 418
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isRunnable()Z

    move-result v0

    .line 419
    .local v0, "wantQueue":Z
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p1, v1, :cond_23

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    if-nez v1, :cond_23

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v1, :cond_24

    :cond_23
    goto :goto_26

    :cond_24
    move v1, v2

    goto :goto_27

    :goto_26
    move v1, v3

    .line 421
    .local v1, "inQueue":Z
    :goto_27
    if-eqz v0, :cond_71

    .line 422
    if-eqz v1, :cond_68

    .line 425
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v4, :cond_3d

    .line 426
    iget-object v4, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v4}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v4

    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-gtz v4, :cond_3f

    :cond_3d
    move v4, v3

    goto :goto_40

    :cond_3f
    move v4, v2

    .line 427
    .local v4, "prevLower":Z
    :goto_40
    iget-object v5, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v5, :cond_52

    .line 428
    iget-object v5, p1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v5}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v5

    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-ltz v5, :cond_53

    :cond_52
    move v2, v3

    .line 429
    .local v2, "nextHigher":Z
    :cond_53
    if-eqz v4, :cond_57

    if-nez v2, :cond_67

    .line 430
    :cond_57
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-static {v3, p1}, Lcom/android/server/am/BroadcastProcessQueue;->removeFromRunnableList(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastProcessQueue;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    .line 431
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-static {v3, p1}, Lcom/android/server/am/BroadcastProcessQueue;->insertIntoRunnableList(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastProcessQueue;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    .line 433
    .end local v2    # "nextHigher":Z
    .end local v4    # "prevLower":Z
    :cond_67
    goto :goto_7b

    .line 434
    :cond_68
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-static {v2, p1}, Lcom/android/server/am/BroadcastProcessQueue;->insertIntoRunnableList(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastProcessQueue;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_7b

    .line 436
    :cond_71
    if-eqz v1, :cond_7b

    .line 437
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-static {v2, p1}, Lcom/android/server/am/BroadcastProcessQueue;->removeFromRunnableList(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/BroadcastProcessQueue;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    .line 441
    :cond_7b
    :goto_7b
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9a

    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isOutgoingEmpty()Z

    move-result v2

    if-eqz v2, :cond_9a

    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v2

    if-nez v2, :cond_9a

    .line 442
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isProcessWarm()Z

    move-result v2

    if-nez v2, :cond_9a

    .line 443
    iget-object v2, p1, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    iget v3, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    invoke-virtual {p0, v2, v3}, Lcom/android/server/am/BroadcastQueueModernImpl;->removeProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;

    .line 445
    :cond_9a
    return-void
.end method

.method private updateRunningList()V
    .registers 3

    .line 448
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 449
    :try_start_6
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunningListLocked()V

    .line 450
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 451
    return-void

    .line 450
    :catchall_e
    move-exception v1

    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private updateRunningListLocked()V
    .registers 18
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 468
    move-object/from16 v1, p0

    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningUrgentCount()I

    move-result v0

    iget-object v2, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    iget v2, v2, Lcom/android/server/am/BroadcastConstants;->EXTRA_RUNNING_URGENT_PROCESS_QUEUES:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 470
    .local v2, "usedExtra":I
    iget-object v0, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    array-length v0, v0

    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningSize()I

    move-result v3

    sub-int/2addr v0, v3

    sub-int/2addr v0, v2

    .line 471
    .local v0, "avail":I
    if-nez v0, :cond_1a

    return-void

    .line 473
    :cond_1a
    const-string/jumbo v3, "updateRunningList"

    invoke-static {v3}, Lcom/android/server/am/BroadcastQueue;->traceBegin(Ljava/lang/String;)I

    move-result v3

    .line 474
    .local v3, "cookie":I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 477
    .local v4, "now":J
    iget-object v6, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mWaitingFor:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    const/4 v7, 0x1

    xor-int/2addr v6, v7

    .line 481
    .local v6, "waitingFor":Z
    iget-object v8, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    invoke-virtual {v8, v7}, Landroid/os/Handler;->removeMessages(I)V

    .line 483
    const/4 v8, 0x0

    .line 484
    .local v8, "updateOomAdj":Z
    iget-object v9, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    move/from16 v16, v8

    move v8, v0

    move/from16 v0, v16

    .line 485
    .local v0, "updateOomAdj":Z
    .local v8, "avail":I
    .local v9, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_3a
    const/4 v10, 0x3

    if-eqz v9, :cond_f0

    if-lez v8, :cond_f0

    .line 486
    iget-object v11, v9, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 487
    .local v11, "nextQueue":Lcom/android/server/am/BroadcastProcessQueue;
    invoke-virtual {v9}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v12

    .line 491
    .local v12, "runnableAt":J
    invoke-virtual {v9}, Lcom/android/server/am/BroadcastProcessQueue;->isRunnable()Z

    move-result v14

    if-nez v14, :cond_4d

    .line 492
    move-object v9, v11

    .line 493
    goto :goto_3a

    .line 498
    :cond_4d
    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningSize()I

    move-result v14

    iget-object v15, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    iget v15, v15, Lcom/android/server/am/BroadcastConstants;->MAX_RUNNING_PROCESS_QUEUES:I

    if-lt v14, v15, :cond_5f

    .line 499
    invoke-virtual {v9}, Lcom/android/server/am/BroadcastProcessQueue;->isPendingUrgent()Z

    move-result v14

    if-nez v14, :cond_5f

    .line 500
    move-object v9, v11

    .line 501
    goto :goto_3a

    .line 507
    :cond_5f
    cmp-long v14, v12, v4

    if-lez v14, :cond_6c

    if-nez v6, :cond_6c

    .line 508
    iget-object v14, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    invoke-virtual {v14, v7, v12, v13}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    .line 509
    goto/16 :goto_f0

    .line 514
    :cond_6c
    iget-object v14, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerDeferClear:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    invoke-virtual {v9, v14}, Lcom/android/server/am/BroadcastProcessQueue;->clearDeferredStates(Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;)V

    .line 518
    invoke-direct {v1, v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateWarmProcess(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 520
    invoke-virtual {v9}, Lcom/android/server/am/BroadcastProcessQueue;->isProcessWarm()Z

    move-result v14

    .line 521
    .local v14, "processWarm":Z
    if-eqz v14, :cond_8f

    .line 522
    iget-object v15, v1, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v15, v15, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v7, v9, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v15, v7, v10}, Lcom/android/server/am/OomAdjuster;->unfreezeTemporarily(Lcom/android/server/am/ProcessRecord;I)V

    .line 526
    invoke-virtual {v9}, Lcom/android/server/am/BroadcastProcessQueue;->isProcessWarm()Z

    move-result v7

    if-nez v7, :cond_a4

    .line 527
    move-object v9, v11

    .line 528
    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 529
    const/4 v7, 0x1

    goto :goto_3a

    .line 535
    :cond_8f
    iget-object v7, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-nez v7, :cond_96

    .line 536
    iput-object v9, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_a4

    .line 537
    :cond_96
    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->isPendingColdStartValid()Z

    move-result v7

    if-eqz v7, :cond_9f

    .line 539
    move-object v9, v11

    .line 540
    const/4 v7, 0x1

    goto :goto_3a

    .line 543
    :cond_9f
    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->clearInvalidPendingColdStart()V

    .line 544
    iput-object v9, v1, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    .line 548
    :cond_a4
    :goto_a4
    sget-boolean v7, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-eqz v7, :cond_c6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Promoting "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " from runnable to running; process is "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v9, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/am/BroadcastQueue;->logv(Ljava/lang/String;)V

    .line 550
    :cond_c6
    invoke-direct {v1, v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->promoteToRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 552
    if-eqz v14, :cond_db

    .line 553
    iget-boolean v7, v9, Lcom/android/server/am/BroadcastProcessQueue;->runningOomAdjusted:Z

    or-int/2addr v7, v0

    .line 555
    .end local v0    # "updateOomAdj":Z
    .local v7, "updateOomAdj":Z
    :try_start_ce
    invoke-direct {v1, v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->scheduleReceiverWarmLocked(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result v0
    :try_end_d2
    .catch Lcom/android/server/am/BroadcastRetryException; {:try_start_ce .. :try_end_d2} :catch_d3

    .line 559
    .local v0, "completed":Z
    :goto_d2
    goto :goto_e4

    .line 556
    .end local v0    # "completed":Z
    :catch_d3
    move-exception v0

    move-object v10, v0

    move-object v0, v10

    .line 557
    .local v0, "e":Lcom/android/server/am/BroadcastRetryException;
    invoke-direct {v1, v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishOrReEnqueueActiveBroadcast(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 558
    const/4 v0, 0x1

    .local v0, "completed":Z
    goto :goto_d2

    .line 561
    .end local v7    # "updateOomAdj":Z
    .local v0, "updateOomAdj":Z
    :cond_db
    invoke-direct {v1, v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->scheduleReceiverColdLocked(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result v7

    move/from16 v16, v7

    move v7, v0

    move/from16 v0, v16

    .line 565
    .local v0, "completed":Z
    .restart local v7    # "updateOomAdj":Z
    :goto_e4
    if-eqz v0, :cond_e9

    .line 566
    invoke-direct {v1, v9}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 570
    :cond_e9
    add-int/lit8 v8, v8, -0x1

    .line 573
    move-object v9, v11

    .line 574
    .end local v0    # "completed":Z
    .end local v11    # "nextQueue":Lcom/android/server/am/BroadcastProcessQueue;
    .end local v12    # "runnableAt":J
    .end local v14    # "processWarm":Z
    move v0, v7

    const/4 v7, 0x1

    goto/16 :goto_3a

    .line 578
    .end local v7    # "updateOomAdj":Z
    .local v0, "updateOomAdj":Z
    :cond_f0
    :goto_f0
    if-eqz v0, :cond_f7

    .line 579
    iget-object v7, v1, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v7, v10}, Lcom/android/server/am/ActivityManagerService;->updateOomAdjPendingTargetsLocked(I)V

    .line 582
    :cond_f7
    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->checkPendingColdStartValidityLocked()V

    .line 583
    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->checkAndRemoveWaitingFor()V

    .line 585
    invoke-static {v3}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 586
    return-void
.end method

.method private updateWarmProcess(Lcom/android/server/am/BroadcastProcessQueue;)V
    .registers 6
    .param p1, "queue"    # Lcom/android/server/am/BroadcastProcessQueue;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1999
    invoke-virtual {p1}, Lcom/android/server/am/BroadcastProcessQueue;->isProcessWarm()Z

    move-result v0

    if-nez v0, :cond_20

    .line 2006
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, p1, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    iget v2, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    invoke-virtual {v0, v1, v2}, Lcom/android/server/am/ActivityManagerService;->getProcessRecordLocked(Ljava/lang/String;I)Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    .line 2007
    .local v0, "app":Lcom/android/server/am/ProcessRecord;
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mUidForeground:Landroid/util/SparseBooleanArray;

    iget v2, p1, Lcom/android/server/am/BroadcastProcessQueue;->uid:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v1

    .line 2008
    invoke-virtual {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->isProcessFreezable(Lcom/android/server/am/ProcessRecord;)Z

    move-result v2

    .line 2007
    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/am/BroadcastProcessQueue;->setProcessAndUidState(Lcom/android/server/am/ProcessRecord;ZZ)Z

    .line 2010
    .end local v0    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_20
    return-void
.end method

.method private waitFor(Ljava/util/function/BooleanSupplier;)V
    .registers 6
    .param p1, "condition"    # Ljava/util/function/BooleanSupplier;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1880
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1881
    .local v0, "latch":Ljava/util/concurrent/CountDownLatch;
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1

    .line 1882
    :try_start_c
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mWaitingFor:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1883
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_28

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1884
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 1886
    :try_start_1c
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_21

    .line 1889
    nop

    .line 1890
    return-void

    .line 1887
    :catch_21
    move-exception v1

    .line 1888
    .local v1, "e":Ljava/lang/InterruptedException;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 1883
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catchall_28
    move-exception v2

    :try_start_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v2
.end method


# virtual methods
.method assertHealthLocked()V
    .registers 12
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1960
    const/4 v0, 0x0

    .line 1961
    .local v0, "prev":Lcom/android/server/am/BroadcastProcessQueue;
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    .line 1962
    .local v1, "next":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_3
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_5d

    .line 1963
    iget-object v4, v1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtPrev:Lcom/android/server/am/BroadcastProcessQueue;

    if-ne v4, v0, :cond_d

    move v4, v3

    goto :goto_e

    :cond_d
    move v4, v2

    :goto_e
    const-string/jumbo v5, "runnableAtPrev"

    invoke-static {v4, v5}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 1964
    invoke-virtual {v1}, Lcom/android/server/am/BroadcastProcessQueue;->isRunnable()Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "isRunnable "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 1965
    if-eqz v0, :cond_59

    .line 1966
    invoke-virtual {v1}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v4

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-ltz v4, :cond_3c

    move v2, v3

    :cond_3c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "getRunnableAt "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " vs "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 1969
    :cond_59
    move-object v0, v1

    .line 1970
    iget-object v1, v1, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_3

    .line 1974
    :cond_5d
    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    array-length v5, v4

    move v6, v2

    :goto_61
    if-ge v6, v5, :cond_83

    aget-object v7, v4, v6

    .line 1975
    .local v7, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    if-eqz v7, :cond_80

    .line 1976
    invoke-virtual {v7}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "isActive "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 1974
    .end local v7    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :cond_80
    add-int/lit8 v6, v6, 0x1

    goto :goto_61

    .line 1981
    :cond_83
    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v4, :cond_a7

    .line 1982
    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-direct {p0, v4}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningIndexOf(Lcom/android/server/am/BroadcastProcessQueue;)I

    move-result v4

    if-ltz v4, :cond_90

    move v2, v3

    :cond_90
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "isOrphaned "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/am/BroadcastQueue;->checkState(ZLjava/lang/String;)V

    .line 1987
    :cond_a7
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a8
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_c4

    .line 1988
    iget-object v3, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/BroadcastProcessQueue;

    .line 1989
    .local v3, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_b8
    if-eqz v3, :cond_c0

    .line 1990
    invoke-virtual {v3}, Lcom/android/server/am/BroadcastProcessQueue;->assertHealthLocked()V

    .line 1991
    iget-object v3, v3, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_b8

    .line 1989
    :cond_c0
    nop

    .line 1987
    .end local v3    # "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    add-int/lit8 v2, v2, 0x1

    goto :goto_a8

    :cond_c4
    nop

    .line 1994
    .end local v2    # "i":I
    return-void
.end method

.method public backgroundServicesFinishedLocked(I)V
    .registers 2
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1926
    return-void
.end method

.method public cleanupDisabledPackageReceiversLocked(Ljava/lang/String;Ljava/util/Set;I)Z
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/util/Set;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    .line 1623
    .local p2, "filterByClasses":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz p1, :cond_1f

    .line 1626
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    const-wide/16 v1, 0x2000

    invoke-virtual {v0, p1, v1, v2, p3}, Landroid/content/pm/PackageManagerInternal;->getPackageUid(Ljava/lang/String;JI)I

    move-result v0

    .line 1628
    .local v0, "uid":I
    new-instance v1, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda2;-><init>(I)V

    .line 1634
    .local v1, "queuePredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/am/BroadcastProcessQueue;>;"
    if-eqz p2, :cond_19

    .line 1635
    new-instance v2, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda3;

    invoke-direct {v2, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    .local v2, "broadcastPredicate":Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
    goto :goto_1e

    .line 1646
    .end local v2    # "broadcastPredicate":Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
    :cond_19
    new-instance v2, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda4;

    invoke-direct {v2, p1}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    .line 1651
    .end local v0    # "uid":I
    .restart local v2    # "broadcastPredicate":Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
    :goto_1e
    goto :goto_2c

    .line 1653
    .end local v1    # "queuePredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/am/BroadcastProcessQueue;>;"
    .end local v2    # "broadcastPredicate":Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
    :cond_1f
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda5;

    invoke-direct {v0, p3}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda5;-><init>(I)V

    move-object v1, v0

    .line 1656
    .restart local v1    # "queuePredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/am/BroadcastProcessQueue;>;"
    sget-object v2, Lcom/android/server/am/BroadcastQueueModernImpl;->BROADCAST_PREDICATE_ANY:Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;

    .line 1658
    .restart local v2    # "broadcastPredicate":Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mUidForeground:Landroid/util/SparseBooleanArray;

    invoke-direct {p0, v0, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->cleanupUserStateLocked(Landroid/util/SparseBooleanArray;I)V

    .line 1660
    :goto_2c
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerSkip:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v0, v3}, Lcom/android/server/am/BroadcastQueueModernImpl;->forEachMatchingBroadcast(Ljava/util/function/Predicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    move-result v0

    return v0
.end method

.method public describeStateLocked()Ljava/lang/String;
    .registers 3

    .line 1918
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " running"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 9
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fieldId"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 2411
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 2412
    .local v0, "token":J
    const-wide v2, 0x10900000001L

    iget-object v4, p0, Lcom/android/server/am/BroadcastQueue;->mQueueName:Ljava/lang/String;

    invoke-virtual {p1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2413
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueue;->mHistory:Lcom/android/server/am/BroadcastHistory;

    invoke-virtual {v2, p1}, Lcom/android/server/am/BroadcastHistory;->dumpDebug(Landroid/util/proto/ProtoOutputStream;)V

    .line 2414
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2415
    return-void
.end method

.method public dumpLocked(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;IZZZLjava/lang/String;Z)Z
    .registers 22
    .param p1, "fd"    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "args"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "opti"    # I
    .param p5, "dumpConstants"    # Z
    .param p6, "dumpHistory"    # Z
    .param p7, "dumpAll"    # Z
    .param p8, "dumpPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p9, "needSep"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/NeverCompile;
    .end annotation

    .line 2423
    move-object v0, p0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 2424
    .local v1, "now":J
    new-instance v3, Landroid/util/IndentingPrintWriter;

    move-object v4, p2

    invoke-direct {v3, p2}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;)V

    .line 2425
    .local v3, "ipw":Landroid/util/IndentingPrintWriter;
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2426
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 2428
    const-string/jumbo v5, "\ud83d\udccb Per-process queues:"

    invoke-virtual {v3, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2429
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2430
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1b
    iget-object v6, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-ge v5, v6, :cond_37

    .line 2431
    iget-object v6, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/am/BroadcastProcessQueue;

    .line 2432
    .local v6, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_2b
    if-eqz v6, :cond_33

    .line 2433
    invoke-virtual {v6, v1, v2, v3}, Lcom/android/server/am/BroadcastProcessQueue;->dumpLocked(JLandroid/util/IndentingPrintWriter;)V

    .line 2434
    iget-object v6, v6, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_2b

    .line 2432
    :cond_33
    nop

    .line 2430
    .end local v6    # "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    :cond_37
    nop

    .line 2437
    .end local v5    # "i":I
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2438
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 2440
    const-string/jumbo v5, "\ud83e\uddcd Runnable:"

    invoke-virtual {v3, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2441
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2442
    iget-object v5, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    const-string v6, "(none)"

    if-nez v5, :cond_51

    .line 2443
    invoke-virtual {v3, v6}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto :goto_7c

    .line 2445
    :cond_51
    iget-object v5, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunnableHead:Lcom/android/server/am/BroadcastProcessQueue;

    .line 2446
    .local v5, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_53
    if-eqz v5, :cond_7c

    .line 2447
    invoke-virtual {v5}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAt()J

    move-result-wide v7

    invoke-static {v7, v8, v1, v2, v3}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 2448
    const/16 v7, 0x20

    invoke-virtual {v3, v7}, Landroid/util/IndentingPrintWriter;->print(C)V

    .line 2449
    invoke-virtual {v5}, Lcom/android/server/am/BroadcastProcessQueue;->getRunnableAtReason()I

    move-result v8

    invoke-static {v8}, Lcom/android/server/am/BroadcastProcessQueue;->reasonToString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 2450
    invoke-virtual {v3, v7}, Landroid/util/IndentingPrintWriter;->print(C)V

    .line 2451
    invoke-virtual {v5}, Lcom/android/server/am/BroadcastProcessQueue;->toShortString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 2452
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 2453
    iget-object v5, v5, Lcom/android/server/am/BroadcastProcessQueue;->runnableAtNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_53

    .line 2456
    .end local v5    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :cond_7c
    :goto_7c
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2457
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 2459
    const-string/jumbo v5, "\ud83c\udfc3 Running:"

    invoke-virtual {v3, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2460
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2461
    iget-object v5, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunning:[Lcom/android/server/am/BroadcastProcessQueue;

    array-length v7, v5

    const/4 v8, 0x0

    :goto_8f
    if-ge v8, v7, :cond_b6

    aget-object v9, v5, v8

    .line 2462
    .local v9, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    if-eqz v9, :cond_a0

    iget-object v10, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-ne v9, v10, :cond_a0

    .line 2463
    const-string/jumbo v10, "\ud83e\udd76 "

    invoke-virtual {v3, v10}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    goto :goto_a6

    .line 2465
    :cond_a0
    const-string/jumbo v10, "\u3000 "

    invoke-virtual {v3, v10}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 2467
    :goto_a6
    if-eqz v9, :cond_b0

    .line 2468
    invoke-virtual {v9}, Lcom/android/server/am/BroadcastProcessQueue;->toShortString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto :goto_b3

    .line 2470
    :cond_b0
    invoke-virtual {v3, v6}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2461
    .end local v9    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_b3
    add-int/lit8 v8, v8, 0x1

    goto :goto_8f

    .line 2473
    :cond_b6
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2474
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 2476
    const-string v5, "Broadcasts with ignored delivery group policies:"

    invoke-virtual {v3, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2477
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2478
    iget-object v5, v0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v5, v3}, Lcom/android/server/am/ActivityManagerService;->dumpDeliveryGroupPolicyIgnoredActions(Landroid/util/IndentingPrintWriter;)V

    .line 2479
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2480
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 2482
    const-string v5, "Foreground UIDs:"

    invoke-virtual {v3, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2483
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2484
    iget-object v5, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mUidForeground:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/Object;)V

    .line 2485
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2486
    invoke-virtual {v3}, Landroid/util/IndentingPrintWriter;->println()V

    .line 2488
    if-eqz p5, :cond_e9

    .line 2489
    iget-object v5, v0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    invoke-virtual {v5, v3}, Lcom/android/server/am/BroadcastConstants;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 2492
    :cond_e9
    if-eqz p6, :cond_103

    .line 2493
    new-instance v9, Ljava/text/SimpleDateFormat;

    const-string/jumbo v5, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v9, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 2494
    .local v9, "sdf":Ljava/text/SimpleDateFormat;
    iget-object v5, v0, Lcom/android/server/am/BroadcastQueue;->mHistory:Lcom/android/server/am/BroadcastHistory;

    iget-object v8, v0, Lcom/android/server/am/BroadcastQueue;->mQueueName:Ljava/lang/String;

    move-object v6, v3

    move-object/from16 v7, p8

    move/from16 v10, p7

    move/from16 v11, p9

    invoke-virtual/range {v5 .. v11}, Lcom/android/server/am/BroadcastHistory;->dumpLocked(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Ljava/text/SimpleDateFormat;ZZ)Z

    move-result v5

    .end local p9    # "needSep":Z
    .local v5, "needSep":Z
    goto :goto_105

    .line 2492
    .end local v5    # "needSep":Z
    .end local v9    # "sdf":Ljava/text/SimpleDateFormat;
    .restart local p9    # "needSep":Z
    :cond_103
    move/from16 v5, p9

    .line 2496
    .end local p9    # "needSep":Z
    .restart local v5    # "needSep":Z
    :goto_105
    return v5
.end method

.method public enqueueBroadcastLocked(Lcom/android/server/am/BroadcastRecord;)V
    .registers 21
    .param p1, "r"    # Lcom/android/server/am/BroadcastRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 786
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-static {}, Lcom/android/server/am/Flags;->deferOutgoingBroadcasts()Z

    .line 801
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-eqz v0, :cond_32

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Enqueuing "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v9, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " receivers"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->logv(Ljava/lang/String;)V

    .line 803
    :cond_32
    const-string v0, "enqueueBroadcast"

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->traceBegin(Ljava/lang/String;)I

    move-result v10

    .line 804
    .local v10, "cookie":I
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v9, v0}, Lcom/android/server/am/BroadcastRecord;->applySingletonPolicy(Lcom/android/server/am/ActivityManagerService;)V

    .line 806
    invoke-direct/range {p0 .. p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->applyDeliveryGroupPolicy(Lcom/android/server/am/BroadcastRecord;)V

    .line 808
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, v9, Lcom/android/server/am/BroadcastRecord;->enqueueTime:J

    .line 809
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, v9, Lcom/android/server/am/BroadcastRecord;->enqueueRealTime:J

    .line 810
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v9, Lcom/android/server/am/BroadcastRecord;->enqueueClockTime:J

    .line 811
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueue;->mHistory:Lcom/android/server/am/BroadcastHistory;

    invoke-virtual {v0, v9}, Lcom/android/server/am/BroadcastHistory;->onBroadcastEnqueuedLocked(Lcom/android/server/am/BroadcastRecord;)V

    .line 813
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueueModernImpl;->mReplacedBroadcastsCache:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArraySet;

    .line 814
    .local v0, "replacedBroadcasts":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/BroadcastRecord;>;"
    if-nez v0, :cond_6a

    .line 815
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object v0, v1

    move-object v12, v0

    goto :goto_6b

    .line 814
    :cond_6a
    move-object v12, v0

    .line 817
    .end local v0    # "replacedBroadcasts":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/BroadcastRecord;>;"
    .local v12, "replacedBroadcasts":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/am/BroadcastRecord;>;"
    :goto_6b
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueueModernImpl;->mMatchingRecordsCache:Ljava/util/concurrent/atomic/AtomicReference;

    .line 818
    invoke-virtual {v0, v11}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 819
    .local v0, "matchingBroadcasts":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    if-nez v0, :cond_7d

    .line 820
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    move-object v0, v1

    move-object v13, v0

    goto :goto_7e

    .line 819
    :cond_7d
    move-object v13, v0

    .line 822
    .end local v0    # "matchingBroadcasts":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    .local v13, "matchingBroadcasts":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Lcom/android/server/am/BroadcastRecord;Ljava/lang/Boolean;>;"
    :goto_7e
    invoke-virtual {v9, v13}, Lcom/android/server/am/BroadcastRecord;->setMatchingRecordsCache(Landroid/util/ArrayMap;)V

    .line 823
    const/4 v0, 0x0

    .line 825
    .local v0, "enqueuedBroadcast":Z
    const/4 v1, 0x0

    move v14, v0

    move v15, v1

    .end local v0    # "enqueuedBroadcast":Z
    .local v14, "enqueuedBroadcast":Z
    .local v15, "i":I
    :goto_85
    iget-object v0, v9, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v15, v0, :cond_ed

    .line 826
    iget-object v0, v9, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 827
    .local v7, "receiver":Ljava/lang/Object;
    nop

    .line 828
    invoke-static {v7}, Lcom/android/server/am/BroadcastRecord;->getReceiverProcessName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v7}, Lcom/android/server/am/BroadcastRecord;->getReceiverUid(Ljava/lang/Object;)I

    move-result v1

    .line 827
    invoke-virtual {v8, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getOrCreateProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v6

    .line 832
    .local v6, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueue;->mSkipPolicy:Lcom/android/server/am/BroadcastSkipPolicy;

    invoke-virtual {v0, v9, v7}, Lcom/android/server/am/BroadcastSkipPolicy;->shouldSkipMessage(Lcom/android/server/am/BroadcastRecord;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 833
    .local v5, "skipReason":Ljava/lang/String;
    if-eqz v5, :cond_d1

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "skipped by policy at enqueue: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v17, 0x2

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move v4, v15

    move-object/from16 v18, v5

    .end local v5    # "skipReason":Ljava/lang/String;
    .local v18, "skipReason":Ljava/lang/String;
    move-object v5, v7

    move-object v11, v6

    .end local v6    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    .local v11, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    move/from16 v6, v17

    move-object/from16 v17, v7

    .end local v7    # "receiver":Ljava/lang/Object;
    .local v17, "receiver":Ljava/lang/Object;
    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 836
    goto :goto_e9

    .line 839
    .end local v11    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    .end local v17    # "receiver":Ljava/lang/Object;
    .end local v18    # "skipReason":Ljava/lang/String;
    .restart local v5    # "skipReason":Ljava/lang/String;
    .restart local v6    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    .restart local v7    # "receiver":Ljava/lang/Object;
    :cond_d1
    move-object/from16 v18, v5

    move-object v11, v6

    move-object/from16 v17, v7

    .end local v5    # "skipReason":Ljava/lang/String;
    .end local v6    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    .end local v7    # "receiver":Ljava/lang/Object;
    .restart local v11    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    .restart local v17    # "receiver":Ljava/lang/Object;
    .restart local v18    # "skipReason":Ljava/lang/String;
    const/4 v0, 0x1

    .line 840
    .end local v14    # "enqueuedBroadcast":Z
    .restart local v0    # "enqueuedBroadcast":Z
    iget-object v1, v8, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerDeferApply:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    invoke-virtual {v11, v9, v15, v1}, Lcom/android/server/am/BroadcastProcessQueue;->enqueueOrReplaceBroadcast(Lcom/android/server/am/BroadcastRecord;ILcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;)Lcom/android/server/am/BroadcastRecord;

    move-result-object v1

    .line 842
    .local v1, "replacedBroadcast":Lcom/android/server/am/BroadcastRecord;
    if-eqz v1, :cond_e2

    .line 843
    invoke-virtual {v12, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 845
    :cond_e2
    invoke-direct {v8, v11}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 846
    invoke-direct/range {p0 .. p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    move v14, v0

    .line 825
    .end local v0    # "enqueuedBroadcast":Z
    .end local v1    # "replacedBroadcast":Lcom/android/server/am/BroadcastRecord;
    .end local v11    # "queue":Lcom/android/server/am/BroadcastProcessQueue;
    .end local v17    # "receiver":Ljava/lang/Object;
    .end local v18    # "skipReason":Ljava/lang/String;
    .restart local v14    # "enqueuedBroadcast":Z
    :goto_e9
    add-int/lit8 v15, v15, 0x1

    const/4 v11, 0x0

    goto :goto_85

    :cond_ed
    nop

    .line 853
    .end local v15    # "i":I
    invoke-direct {v8, v12}, Lcom/android/server/am/BroadcastQueueModernImpl;->skipAndCancelReplacedBroadcasts(Landroid/util/ArraySet;)V

    .line 854
    invoke-virtual {v12}, Landroid/util/ArraySet;->clear()V

    .line 855
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueueModernImpl;->mReplacedBroadcastsCache:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v12}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 856
    invoke-virtual {v13}, Landroid/util/ArrayMap;->clear()V

    .line 857
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/BroadcastRecord;->clearMatchingRecordsCache()V

    .line 858
    iget-object v0, v8, Lcom/android/server/am/BroadcastQueueModernImpl;->mMatchingRecordsCache:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v1, v13}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 861
    iget-object v0, v9, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10f

    if-nez v14, :cond_115

    .line 862
    :cond_10f
    invoke-direct/range {p0 .. p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->scheduleResultTo(Lcom/android/server/am/BroadcastRecord;)V

    .line 863
    invoke-direct/range {p0 .. p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyFinishBroadcast(Lcom/android/server/am/BroadcastRecord;)V

    .line 866
    :cond_115
    invoke-static {v10}, Lcom/android/server/am/BroadcastQueue;->traceEnd(I)V

    .line 867
    return-void
.end method

.method public finishReceiverLocked(Lcom/android/server/am/ProcessRecord;ILjava/lang/String;Landroid/os/Bundle;ZZ)Z
    .registers 27
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "resultCode"    # I
    .param p3, "resultData"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "resultExtras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "resultAbort"    # Z
    .param p6, "waitForServices"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1363
    move-object/from16 v9, p0

    invoke-virtual/range {p0 .. p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getProcessQueue(Lcom/android/server/am/ProcessRecord;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v10

    .line 1364
    .local v10, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    const/4 v0, 0x0

    if-eqz v10, :cond_aa

    invoke-virtual {v10}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v1

    if-nez v1, :cond_17

    move/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    goto/16 :goto_b0

    .line 1369
    :cond_17
    invoke-virtual {v10}, Lcom/android/server/am/BroadcastProcessQueue;->getActive()Lcom/android/server/am/BroadcastRecord;

    move-result-object v11

    .line 1370
    .local v11, "r":Lcom/android/server/am/BroadcastRecord;
    invoke-virtual {v10}, Lcom/android/server/am/BroadcastProcessQueue;->getActiveIndex()I

    move-result v12

    .line 1371
    .local v12, "index":I
    iget-boolean v1, v11, Lcom/android/server/am/BroadcastRecord;->ordered:Z

    if-eqz v1, :cond_3d

    .line 1372
    move/from16 v13, p2

    iput v13, v11, Lcom/android/server/am/BroadcastRecord;->resultCode:I

    .line 1373
    move-object/from16 v14, p3

    iput-object v14, v11, Lcom/android/server/am/BroadcastRecord;->resultData:Ljava/lang/String;

    .line 1374
    move-object/from16 v15, p4

    iput-object v15, v11, Lcom/android/server/am/BroadcastRecord;->resultExtras:Landroid/os/Bundle;

    .line 1375
    invoke-virtual {v11}, Lcom/android/server/am/BroadcastRecord;->isNoAbort()Z

    move-result v1

    if-nez v1, :cond_3a

    .line 1376
    move/from16 v8, p5

    iput-boolean v8, v11, Lcom/android/server/am/BroadcastRecord;->resultAbort:Z

    goto :goto_45

    .line 1375
    :cond_3a
    move/from16 v8, p5

    goto :goto_45

    .line 1371
    :cond_3d
    move/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move/from16 v8, p5

    .line 1383
    :goto_45
    const-string/jumbo v1, "remote app"

    const/4 v7, 0x1

    invoke-direct {v9, v10, v7, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 1388
    iget-boolean v1, v11, Lcom/android/server/am/BroadcastRecord;->resultAbort:Z

    if-eqz v1, :cond_85

    .line 1389
    add-int/lit8 v1, v12, 0x1

    move v6, v1

    .local v6, "i":I
    :goto_53
    iget-object v1, v11, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v6, v1, :cond_80

    .line 1390
    iget-object v1, v11, Lcom/android/server/am/BroadcastRecord;->receivers:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    const/16 v17, 0x2

    const-string/jumbo v18, "resultAbort"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p0

    move-object v4, v11

    move v5, v6

    move/from16 v19, v6

    .end local v6    # "i":I
    .local v19, "i":I
    move-object/from16 v6, v16

    move/from16 v16, v7

    move/from16 v7, v17

    move-object/from16 v8, v18

    invoke-direct/range {v1 .. v8}, Lcom/android/server/am/BroadcastQueueModernImpl;->setDeliveryState(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;Lcom/android/server/am/BroadcastRecord;ILjava/lang/Object;ILjava/lang/String;)V

    .line 1389
    add-int/lit8 v6, v19, 0x1

    move/from16 v8, p5

    move/from16 v7, v16

    .end local v19    # "i":I
    .restart local v6    # "i":I
    goto :goto_53

    :cond_80
    move/from16 v19, v6

    move/from16 v16, v7

    .end local v6    # "i":I
    .restart local v19    # "i":I
    goto :goto_87

    .line 1388
    .end local v19    # "i":I
    :cond_85
    move/from16 v16, v7

    .line 1395
    :goto_87
    invoke-direct {v9, v10}, Lcom/android/server/am/BroadcastQueueModernImpl;->shouldRetire(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result v1

    if-eqz v1, :cond_91

    .line 1396
    invoke-direct {v9, v10}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1397
    return v16

    .line 1401
    :cond_91
    invoke-virtual {v10}, Lcom/android/server/am/BroadcastProcessQueue;->makeActiveNextPending()V

    .line 1403
    :try_start_94
    invoke-direct {v9, v10}, Lcom/android/server/am/BroadcastQueueModernImpl;->scheduleReceiverWarmLocked(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result v1

    if-eqz v1, :cond_a0

    .line 1404
    invoke-direct {v9, v10}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V
    :try_end_9d
    .catch Lcom/android/server/am/BroadcastRetryException; {:try_start_94 .. :try_end_9d} :catch_9e

    .line 1405
    return v16

    .line 1407
    :catch_9e
    move-exception v0

    goto :goto_a2

    .line 1411
    :cond_a0
    nop

    .line 1413
    return v0

    .line 1407
    :goto_a2
    nop

    .line 1408
    .local v0, "e":Lcom/android/server/am/BroadcastRetryException;
    invoke-direct {v9, v10}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishOrReEnqueueActiveBroadcast(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1409
    invoke-direct {v9, v10}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 1410
    return v16

    .line 1364
    .end local v0    # "e":Lcom/android/server/am/BroadcastRetryException;
    .end local v11    # "r":Lcom/android/server/am/BroadcastRecord;
    .end local v12    # "index":I
    :cond_aa
    move/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    .line 1365
    :goto_b0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring finishReceiverLocked; no active broadcast for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/am/BroadcastQueue;->logw(Ljava/lang/String;)V

    .line 1366
    return v0
.end method

.method public forceDelayBroadcastDelivery(Ljava/lang/String;J)V
    .registers 7
    .param p1, "targetPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "delayedDurationMs"    # J

    .line 1909
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1910
    :try_start_6
    new-instance v1, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda12;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda13;

    invoke-direct {v2, p2, p3}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda13;-><init>(J)V

    invoke-direct {p0, v1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->forEachMatchingQueue(Ljava/util/function/Predicate;Ljava/util/function/Consumer;)Z

    .line 1913
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_18

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1914
    return-void

    .line 1913
    :catchall_18
    move-exception v1

    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method getOrCreateProcessQueue(Lcom/android/server/am/ProcessRecord;)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2275
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {p0, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getOrCreateProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v0

    return-object v0
.end method

.method getOrCreateProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 6
    .param p1, "processName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2282
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/BroadcastProcessQueue;

    .line 2283
    .local v0, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_8
    if-eqz v0, :cond_1b

    .line 2284
    iget-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 2285
    return-object v0

    .line 2286
    :cond_13
    iget-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    if-nez v1, :cond_18

    .line 2287
    goto :goto_1b

    .line 2289
    :cond_18
    iget-object v0, v0, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_8

    .line 2292
    :cond_1b
    :goto_1b
    new-instance v1, Lcom/android/server/am/BroadcastProcessQueue;

    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mConstants:Lcom/android/server/am/BroadcastConstants;

    invoke-direct {v1, v2, p1, p2}, Lcom/android/server/am/BroadcastProcessQueue;-><init>(Lcom/android/server/am/BroadcastConstants;Ljava/lang/String;I)V

    .line 2293
    .local v1, "created":Lcom/android/server/am/BroadcastProcessQueue;
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v2, p1, p2}, Lcom/android/server/am/ActivityManagerService;->getProcessRecordLocked(Ljava/lang/String;I)Lcom/android/server/am/ProcessRecord;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->setQueueProcess(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;)V

    .line 2295
    if-nez v0, :cond_33

    .line 2296
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v2, p2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_35

    .line 2298
    :cond_33
    iput-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    .line 2300
    :goto_35
    return-object v1
.end method

.method public getPreferredSchedulingGroupLocked(Lcom/android/server/am/ProcessRecord;)I
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 773
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getProcessQueue(Lcom/android/server/am/ProcessRecord;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v0

    .line 774
    .local v0, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    if-eqz v0, :cond_11

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->getRunningIndexOf(Lcom/android/server/am/BroadcastProcessQueue;)I

    move-result v1

    if-ltz v1, :cond_11

    .line 775
    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->getPreferredSchedulingGroupLocked()I

    move-result v1

    return v1

    .line 777
    :cond_11
    const/high16 v1, -0x80000000

    return v1
.end method

.method getProcessQueue(Lcom/android/server/am/ProcessRecord;)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2306
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {p0, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v0

    return-object v0
.end method

.method getProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 5
    .param p1, "processName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2312
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/BroadcastProcessQueue;

    .line 2313
    .local v0, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_8
    if-eqz v0, :cond_16

    .line 2314
    iget-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 2315
    return-object v0

    .line 2317
    :cond_13
    iget-object v0, v0, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_8

    .line 2319
    :cond_16
    const/4 v1, 0x0

    return-object v1
.end method

.method public isBeyondBarrierLocked(J)Z
    .registers 4
    .param p1, "barrierTime"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1829
    sget-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->LOG_WRITER_INFO:Ljava/io/PrintWriter;

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->isBeyondBarrierLocked(JLjava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method public isBeyondBarrierLocked(JLjava/io/PrintWriter;)Z
    .registers 6
    .param p1, "barrierTime"    # J
    .param p3, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1835
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda14;

    invoke-direct {v0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda14;-><init>(J)V

    const-string v1, "barrier"

    invoke-direct {p0, v0, v1, p3}, Lcom/android/server/am/BroadcastQueueModernImpl;->testAllProcessQueues(Ljava/util/function/Predicate;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method public isDispatchedLocked(Landroid/content/Intent;)Z
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1841
    sget-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->LOG_WRITER_INFO:Ljava/io/PrintWriter;

    invoke-virtual {p0, p1, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->isDispatchedLocked(Landroid/content/Intent;Ljava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method public isDispatchedLocked(Landroid/content/Intent;Ljava/io/PrintWriter;)Z
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1846
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda11;-><init>(Landroid/content/Intent;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dispatch of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl;->testAllProcessQueues(Ljava/util/function/Predicate;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method public isIdleLocked()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1818
    sget-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->LOG_WRITER_INFO:Ljava/io/PrintWriter;

    invoke-virtual {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->isIdleLocked(Ljava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method public isIdleLocked(Ljava/io/PrintWriter;)Z
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1823
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda9;-><init>()V

    const-string/jumbo v1, "idle"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->testAllProcessQueues(Ljava/util/function/Predicate;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    return v0
.end method

.method isProcessFreezable(Lcom/android/server/am/ProcessRecord;)Z
    .registers 5
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2029
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 2030
    return v0

    .line 2032
    :cond_4
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v1

    .line 2033
    :try_start_c
    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isPendingFreeze()Z

    move-result v2

    if-nez v2, :cond_1c

    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->mOptRecord:Lcom/android/server/am/ProcessCachedOptimizerRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessCachedOptimizerRecord;->isFrozen()Z

    move-result v2

    if-eqz v2, :cond_20

    :cond_1c
    goto :goto_1f

    .line 2034
    :catchall_1d
    move-exception v0

    goto :goto_25

    .line 2033
    :goto_1f
    const/4 v0, 0x1

    :cond_20
    monitor-exit v1
    :try_end_21
    .catchall {:try_start_c .. :try_end_21} :catchall_1d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    return v0

    .line 2034
    :goto_25
    :try_start_25
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_1d

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v0
.end method

.method public onApplicationAttachedLocked(Lcom/android/server/am/ProcessRecord;)Z
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/am/BroadcastRetryException;
        }
    .end annotation

    .line 656
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-eqz v0, :cond_1d

    .line 657
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Process "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is attached"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->logv(Ljava/lang/String;)V

    .line 661
    :cond_1d
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getProcessQueue(Lcom/android/server/am/ProcessRecord;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v0

    .line 662
    .local v0, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    if-eqz v0, :cond_29

    .line 663
    invoke-direct {p0, v0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->setQueueProcess(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;)V

    .line 667
    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->clearOutgoingBroadcasts()V

    .line 670
    :cond_29
    const/4 v1, 0x0

    .line 671
    .local v1, "didSomething":Z
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v2, :cond_5e

    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-ne v2, v0, :cond_5e

    .line 674
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    .line 678
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->notifyStartedRunning(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 679
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lcom/android/server/am/ActivityManagerService;->updateOomAdjPendingTargetsLocked(I)V

    .line 681
    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->traceProcessEnd()V

    .line 682
    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->traceProcessRunningBegin()V

    .line 684
    :try_start_44
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->scheduleReceiverWarmLocked(Lcom/android/server/am/BroadcastProcessQueue;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 685
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V
    :try_end_4d
    .catch Lcom/android/server/am/BroadcastRetryException; {:try_start_44 .. :try_end_4d} :catch_4e

    goto :goto_50

    .line 687
    :catch_4e
    move-exception v2

    goto :goto_56

    .line 691
    :cond_50
    :goto_50
    nop

    .line 694
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 695
    const/4 v1, 0x1

    goto :goto_5e

    .line 687
    :goto_56
    nop

    .line 688
    .local v2, "e":Lcom/android/server/am/BroadcastRetryException;
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishOrReEnqueueActiveBroadcast(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 689
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 690
    throw v2

    .line 697
    .end local v2    # "e":Lcom/android/server/am/BroadcastRetryException;
    :cond_5e
    :goto_5e
    return v1
.end method

.method public onApplicationCleanupLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 6
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 715
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-eqz v0, :cond_1d

    .line 716
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Process "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is cleaned up"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/am/BroadcastQueue;->logv(Ljava/lang/String;)V

    .line 721
    :cond_1d
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->getProcessQueue(Lcom/android/server/am/ProcessRecord;)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v0

    .line 722
    .local v0, "queue":Lcom/android/server/am/BroadcastProcessQueue;
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    if-ne v1, v0, :cond_32

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mRunningColdStart:Lcom/android/server/am/BroadcastProcessQueue;

    iget-object v1, v1, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-ne v1, p1, :cond_32

    .line 724
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->clearRunningColdStart()V

    .line 727
    :cond_32
    if-eqz v0, :cond_69

    iget-object v1, v0, Lcom/android/server/am/BroadcastProcessQueue;->app:Lcom/android/server/am/ProcessRecord;

    if-ne v1, p1, :cond_69

    .line 728
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->setQueueProcess(Lcom/android/server/am/BroadcastProcessQueue;Lcom/android/server/am/ProcessRecord;)V

    .line 731
    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->isActive()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 732
    const/4 v1, 0x5

    const-string/jumbo v2, "onApplicationCleanupLocked"

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->finishReceiverActiveLocked(Lcom/android/server/am/BroadcastProcessQueue;ILjava/lang/String;)V

    .line 734
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->demoteFromRunningLocked(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 737
    :cond_4c
    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->clearOutgoingBroadcasts()V

    .line 741
    new-instance v1, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda8;-><init>()V

    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBroadcastConsumerSkip:Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/am/BroadcastProcessQueue;->forEachMatchingBroadcast(Lcom/android/server/am/BroadcastProcessQueue$BroadcastPredicate;Lcom/android/server/am/BroadcastProcessQueue$BroadcastConsumer;Z)Z

    move-result v1

    .line 744
    .local v1, "didSomething":Z
    if-nez v1, :cond_63

    invoke-virtual {v0}, Lcom/android/server/am/BroadcastProcessQueue;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 745
    :cond_63
    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->updateRunnableList(Lcom/android/server/am/BroadcastProcessQueue;)V

    .line 746
    invoke-direct {p0}, Lcom/android/server/am/BroadcastQueueModernImpl;->enqueueUpdateRunningList()V

    .line 749
    .end local v1    # "didSomething":Z
    :cond_69
    return-void
.end method

.method public onApplicationProblemLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 2
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 709
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->onApplicationCleanupLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 710
    return-void
.end method

.method public onApplicationTimeoutLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 2
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 703
    invoke-virtual {p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl;->onApplicationCleanupLocked(Lcom/android/server/am/ProcessRecord;)V

    .line 704
    return-void
.end method

.method public onProcessFreezableChangedLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 766
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 767
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 768
    return-void
.end method

.method removeProcessQueue(Lcom/android/server/am/ProcessRecord;)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 4
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2325
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {p0, v0, v1}, Lcom/android/server/am/BroadcastQueueModernImpl;->removeProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;

    move-result-object v0

    return-object v0
.end method

.method removeProcessQueue(Ljava/lang/String;I)Lcom/android/server/am/BroadcastProcessQueue;
    .registers 7
    .param p1, "processName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2332
    const/4 v0, 0x0

    .line 2333
    .local v0, "prev":Lcom/android/server/am/BroadcastProcessQueue;
    iget-object v1, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/BroadcastProcessQueue;

    .line 2334
    .local v1, "leaf":Lcom/android/server/am/BroadcastProcessQueue;
    :goto_9
    if-eqz v1, :cond_30

    .line 2335
    iget-object v2, v1, Lcom/android/server/am/BroadcastProcessQueue;->processName:Ljava/lang/String;

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 2336
    if-eqz v0, :cond_1a

    .line 2337
    iget-object v2, v1, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    iput-object v2, v0, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_2b

    .line 2339
    :cond_1a
    iget-object v2, v1, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    if-eqz v2, :cond_26

    .line 2340
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    iget-object v3, v1, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    invoke-virtual {v2, p2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_2b

    .line 2342
    :cond_26
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mProcessQueues:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->remove(I)V

    .line 2345
    :goto_2b
    return-object v1

    .line 2347
    :cond_2c
    move-object v0, v1

    .line 2348
    iget-object v1, v1, Lcom/android/server/am/BroadcastProcessQueue;->processNameNext:Lcom/android/server/am/BroadcastProcessQueue;

    goto :goto_9

    .line 2350
    :cond_30
    const/4 v2, 0x0

    return-object v2
.end method

.method public start(Landroid/content/ContentResolver;)V
    .registers 7
    .param p1, "resolver"    # Landroid/content/ContentResolver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1797
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mFgConstants:Lcom/android/server/am/BroadcastConstants;

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueue;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/am/BroadcastConstants;->startObserving(Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 1798
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mBgConstants:Lcom/android/server/am/BroadcastConstants;

    iget-object v1, p0, Lcom/android/server/am/BroadcastQueue;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/am/BroadcastConstants;->startObserving(Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 1800
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    new-instance v1, Lcom/android/server/am/BroadcastQueueModernImpl$1;

    invoke-direct {v1, p0}, Lcom/android/server/am/BroadcastQueueModernImpl$1;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;)V

    const/4 v2, 0x2

    const-string v3, "android"

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/android/server/am/ActivityManagerService;->registerUidObserver(Landroid/app/IUidObserver;IILjava/lang/String;)V

    .line 1812
    iget-object v0, p0, Lcom/android/server/am/BroadcastQueueModernImpl;->mLocalHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1813
    return-void
.end method

.method public waitForBarrier(Ljava/io/PrintWriter;)V
    .registers 8
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1858
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1859
    .local v0, "now":J
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v2

    .line 1860
    :try_start_a
    sget-object v3, Lcom/android/server/am/BroadcastQueueModernImpl;->QUEUE_PREDICATE_ANY:Ljava/util/function/Predicate;

    new-instance v4, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda23;

    invoke-direct {v4}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda23;-><init>()V

    invoke-direct {p0, v3, v4}, Lcom/android/server/am/BroadcastQueueModernImpl;->forEachMatchingQueue(Ljava/util/function/Predicate;Ljava/util/function/Consumer;)Z

    .line 1862
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_58

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1864
    :try_start_18
    new-instance v2, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;JLjava/io/PrintWriter;)V

    invoke-direct {p0, v2}, Lcom/android/server/am/BroadcastQueueModernImpl;->waitFor(Ljava/util/function/BooleanSupplier;)V
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_3c

    .line 1866
    iget-object v2, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v2

    .line 1867
    :try_start_26
    sget-object v3, Lcom/android/server/am/BroadcastQueueModernImpl;->QUEUE_PREDICATE_ANY:Ljava/util/function/Predicate;

    new-instance v4, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda25;

    invoke-direct {v4}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda25;-><init>()V

    invoke-direct {p0, v3, v4}, Lcom/android/server/am/BroadcastQueueModernImpl;->forEachMatchingQueue(Ljava/util/function/Predicate;Ljava/util/function/Consumer;)Z

    .line 1869
    monitor-exit v2
    :try_end_31
    .catchall {:try_start_26 .. :try_end_31} :catchall_36

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1870
    nop

    .line 1871
    return-void

    .line 1869
    :catchall_36
    move-exception v3

    :try_start_37
    monitor-exit v2
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v3

    .line 1866
    :catchall_3c
    move-exception v2

    iget-object v3, p0, Lcom/android/server/am/BroadcastQueue;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v3

    .line 1867
    :try_start_43
    sget-object v4, Lcom/android/server/am/BroadcastQueueModernImpl;->QUEUE_PREDICATE_ANY:Ljava/util/function/Predicate;

    new-instance v5, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda25;

    invoke-direct {v5}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda25;-><init>()V

    invoke-direct {p0, v4, v5}, Lcom/android/server/am/BroadcastQueueModernImpl;->forEachMatchingQueue(Ljava/util/function/Predicate;Ljava/util/function/Consumer;)Z

    .line 1869
    monitor-exit v3
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_52

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 1870
    throw v2

    .line 1869
    :catchall_52
    move-exception v2

    :try_start_53
    monitor-exit v3
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_52

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v2

    .line 1862
    :catchall_58
    move-exception v3

    :try_start_59
    monitor-exit v2
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_58

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v3
.end method

.method public waitForDispatched(Landroid/content/Intent;Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1876
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;Landroid/content/Intent;Ljava/io/PrintWriter;)V

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->waitFor(Ljava/util/function/BooleanSupplier;)V

    .line 1877
    return-void
.end method

.method public waitForIdle(Ljava/io/PrintWriter;)V
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 1853
    new-instance v0, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/am/BroadcastQueueModernImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/am/BroadcastQueueModernImpl;Ljava/io/PrintWriter;)V

    invoke-direct {p0, v0}, Lcom/android/server/am/BroadcastQueueModernImpl;->waitFor(Ljava/util/function/BooleanSupplier;)V

    .line 1854
    return-void
.end method
