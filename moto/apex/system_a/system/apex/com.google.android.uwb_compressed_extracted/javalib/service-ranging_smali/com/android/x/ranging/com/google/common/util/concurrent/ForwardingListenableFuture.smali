.class public abstract Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFuture;
.source "ForwardingListenableFuture.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFuture;-><init>()V

    return-void
.end method


# virtual methods
.method public addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 45
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture;->delegate()Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method protected abstract delegate()Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
.end method
