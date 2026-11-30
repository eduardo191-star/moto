.class Lcom/android/server/thread/ThreadNetworkFactory$2;
.super Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;
.source "ThreadNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkFactory;->leave(Landroid/net/NetworkRequest;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$request:Landroid/net/NetworkRequest;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkFactory;Landroid/net/NetworkRequest;)V
    .registers 3

    .line 147
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkFactory$2;->val$request:Landroid/net/NetworkRequest;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 5

    .line 155
    new-instance v0, Landroid/net/thread/ThreadNetworkException;

    invoke-direct {v0, p1, p2}, Landroid/net/thread/ThreadNetworkException;-><init>(ILjava/lang/String;)V

    .line 156
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkFactory;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Failed to leave Thread network for releasing request "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkFactory$2;->val$request:Landroid/net/NetworkRequest;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onSuccess()V
    .registers 4

    .line 150
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkFactory;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Successfully left Thread network for releasing request "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkFactory$2;->val$request:Landroid/net/NetworkRequest;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method
