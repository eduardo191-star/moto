.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
.super Ljava/lang/Object;
.source "AbstractFuture.java"


# static fields
.field static final TOMBSTONE:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;


# instance fields
.field final executor:Ljava/util/concurrent/Executor;

.field next:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

.field final task:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 278
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;->TOMBSTONE:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 293
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;->task:Ljava/lang/Runnable;

    .line 294
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method constructor <init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;->task:Ljava/lang/Runnable;

    .line 289
    iput-object p2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method
