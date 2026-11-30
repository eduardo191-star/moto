.class public abstract Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture$SimpleForwardingListenableFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture;
.source "ForwardingListenableFuture.java"


# instance fields
.field private final delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;


# direct methods
.method protected constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture;-><init>()V

    .line 60
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture$SimpleForwardingListenableFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-void
.end method


# virtual methods
.method protected final delegate()Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture$SimpleForwardingListenableFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-object p0
.end method

.method protected bridge synthetic delegate()Ljava/lang/Object;
    .registers 1

    .line 55
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture$SimpleForwardingListenableFuture;->delegate()Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic delegate()Ljava/util/concurrent/Future;
    .registers 1

    .line 55
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingListenableFuture$SimpleForwardingListenableFuture;->delegate()Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method
