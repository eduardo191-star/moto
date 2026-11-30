.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SetFuture;
.super Ljava/lang/Object;
.source "AbstractFuture.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final future:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

.field final owner:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)V
    .registers 3

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 349
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SetFuture;->owner:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;

    .line 350
    iput-object p2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SetFuture;->future:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 355
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SetFuture;->owner:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;

    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->value:Ljava/lang/Object;
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$300(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_9

    goto :goto_21

    .line 359
    :cond_9
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SetFuture;->future:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    # invokes: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->getFutureValue(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Ljava/lang/Object;
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$400(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Ljava/lang/Object;

    move-result-object v0

    .line 360
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$200()Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SetFuture;->owner:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;

    invoke-virtual {v1, v2, p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;->casValue(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 361
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SetFuture;->owner:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;

    const/4 v0, 0x0

    # invokes: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->complete(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Z)V
    invoke-static {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$500(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Z)V

    :cond_21
    :goto_21
    return-void
.end method
