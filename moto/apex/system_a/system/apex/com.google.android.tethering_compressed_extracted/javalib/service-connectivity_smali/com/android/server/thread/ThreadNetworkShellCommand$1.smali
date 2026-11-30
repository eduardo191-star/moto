.class Lcom/android/server/thread/ThreadNetworkShellCommand$1;
.super Landroid/net/connectivity/android/net/thread/IConfigurationReceiver$Stub;
.source "ThreadNetworkShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkShellCommand;->getConfig()Landroid/net/thread/ThreadConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$future:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkShellCommand;Ljava/util/concurrent/CompletableFuture;)V
    .registers 3

    .line 301
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IConfigurationReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/net/thread/ThreadConfiguration;)V
    .registers 2

    .line 304
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method
