.class final Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;
.super Landroid/net/connectivity/android/net/thread/IOutputReceiver$Stub;
.source "ThreadNetworkShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OutputReceiver"
.end annotation


# instance fields
.field private final future:Ljava/util/concurrent/CompletableFuture;

.field private final outputWriter:Ljava/io/PrintWriter;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/CompletableFuture;Ljava/io/PrintWriter;)V
    .registers 3

    .line 338
    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IOutputReceiver$Stub;-><init>()V

    .line 339
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;->future:Ljava/util/concurrent/CompletableFuture;

    .line 340
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;->outputWriter:Ljava/io/PrintWriter;

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 2

    .line 351
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;->future:Ljava/util/concurrent/CompletableFuture;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public onError(ILjava/lang/String;)V
    .registers 4

    .line 356
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;->future:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Landroid/net/thread/ThreadNetworkException;

    invoke-direct {v0, p1, p2}, Landroid/net/thread/ThreadNetworkException;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public onOutput(Ljava/lang/String;)V
    .registers 3

    .line 345
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;->outputWriter:Ljava/io/PrintWriter;

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 346
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$OutputReceiver;->outputWriter:Ljava/io/PrintWriter;

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method
