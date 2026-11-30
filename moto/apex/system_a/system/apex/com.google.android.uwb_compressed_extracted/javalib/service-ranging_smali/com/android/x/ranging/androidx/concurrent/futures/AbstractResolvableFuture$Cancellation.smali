.class final Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;
.super Ljava/lang/Object;
.source "AbstractResolvableFuture.java"


# static fields
.field static final CAUSELESS_CANCELLED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

.field static final CAUSELESS_INTERRUPTED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;


# instance fields
.field final cause:Ljava/lang/Throwable;

.field final wasInterrupted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 242
    sget-boolean v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->GENERATE_CANCELLATION_CAUSES:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 243
    sput-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->CAUSELESS_CANCELLED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    .line 244
    sput-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->CAUSELESS_INTERRUPTED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    return-void

    .line 246
    :cond_a
    new-instance v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;-><init>(ZLjava/lang/Throwable;)V

    sput-object v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->CAUSELESS_CANCELLED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    .line 247
    new-instance v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;-><init>(ZLjava/lang/Throwable;)V

    sput-object v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->CAUSELESS_INTERRUPTED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    return-void
.end method

.method constructor <init>(ZLjava/lang/Throwable;)V
    .registers 3

    .line 255
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    iput-boolean p1, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->wasInterrupted:Z

    .line 257
    iput-object p2, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->cause:Ljava/lang/Throwable;

    return-void
.end method
