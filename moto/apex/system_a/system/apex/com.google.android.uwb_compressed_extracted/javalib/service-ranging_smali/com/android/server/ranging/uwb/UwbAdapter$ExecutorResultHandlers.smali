.class Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;
.super Ljava/lang/Object;
.source "UwbAdapter.java"


# instance fields
.field public final startRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

.field public final stopRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

.field final synthetic this$0:Lcom/android/server/ranging/uwb/UwbAdapter;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V
    .registers 2

    .line 529
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 530
    new-instance p1, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$1;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$1;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;)V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->startRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    .line 547
    new-instance p1, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$2;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$2;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;)V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->stopRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter;Lcom/android/server/ranging/uwb/UwbAdapter-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;-><init>(Lcom/android/server/ranging/uwb/UwbAdapter;)V

    return-void
.end method
