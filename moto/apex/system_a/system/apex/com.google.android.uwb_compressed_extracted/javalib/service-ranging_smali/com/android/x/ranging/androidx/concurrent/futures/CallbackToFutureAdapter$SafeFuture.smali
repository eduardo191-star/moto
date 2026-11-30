.class final Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;
.super Ljava/lang/Object;
.source "CallbackToFutureAdapter.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;


# instance fields
.field final completerWeakReference:Ljava/lang/ref/WeakReference;

.field private final delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;)V
    .registers 3

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    new-instance v0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture$1;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture$1;-><init>(Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;)V

    iput-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    .line 144
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->completerWeakReference:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 210
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public cancel(Z)Z
    .registers 3

    .line 164
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->completerWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    .line 165
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->cancel(Z)Z

    move-result p0

    if-eqz p0, :cond_15

    if-eqz v0, :cond_15

    .line 168
    invoke-virtual {v0}, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;->fireCancellationListeners()V

    :cond_15
    return p0
.end method

.method public get()Ljava/lang/Object;
    .registers 1

    .line 199
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 4

    .line 205
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public isCancelled()Z
    .registers 1

    .line 189
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->isCancelled()Z

    move-result p0

    return p0
.end method

.method public isDone()Z
    .registers 1

    .line 194
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->isDone()Z

    move-result p0

    return p0
.end method

.method set(Ljava/lang/Object;)Z
    .registers 2

    .line 180
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->set(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method setException(Ljava/lang/Throwable;)Z
    .registers 2

    .line 184
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->setException(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 215
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->delegate:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
