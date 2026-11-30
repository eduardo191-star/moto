.class Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture$1;
.super Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;
.source "CallbackToFutureAdapter.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;)V
    .registers 2

    .line 147
    iput-object p1, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture$1;->this$0:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;

    invoke-direct {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;-><init>()V

    return-void
.end method


# virtual methods
.method protected pendingToString()Ljava/lang/String;
    .registers 3

    .line 151
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture$1;->this$0:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;

    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$SafeFuture;->completerWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    if-nez p0, :cond_f

    .line 153
    const-string p0, "Completer object has been garbage collected, future will fail soon"

    return-object p0

    .line 155
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tag=["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;->tag:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
