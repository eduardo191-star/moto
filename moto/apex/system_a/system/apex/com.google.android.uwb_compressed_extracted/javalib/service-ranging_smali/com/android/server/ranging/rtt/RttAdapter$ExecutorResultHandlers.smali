.class Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;
.super Ljava/lang/Object;
.source "RttAdapter.java"


# instance fields
.field public final startRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

.field public final stopRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

.field final synthetic this$0:Lcom/android/server/ranging/rtt/RttAdapter;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/rtt/RttAdapter;)V
    .registers 2

    .line 357
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 358
    new-instance p1, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$1;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$1;-><init>(Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;)V

    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;->startRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    .line 371
    new-instance p1, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$2;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$2;-><init>(Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;)V

    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;->stopRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/rtt/RttAdapter;Lcom/android/server/ranging/rtt/RttAdapter-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;-><init>(Lcom/android/server/ranging/rtt/RttAdapter;)V

    return-void
.end method
