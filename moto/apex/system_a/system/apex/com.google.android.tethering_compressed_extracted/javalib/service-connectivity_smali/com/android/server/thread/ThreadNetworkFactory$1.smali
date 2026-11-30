.class Lcom/android/server/thread/ThreadNetworkFactory$1;
.super Ljava/lang/Object;
.source "ThreadNetworkFactory.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkFactory;->join(Landroid/net/thread/ThreadNetworkSpecifier;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$specifier:Landroid/net/thread/ThreadNetworkSpecifier;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkFactory;Landroid/net/thread/ThreadNetworkSpecifier;)V
    .registers 3

    .line 111
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkFactory$1;->val$specifier:Landroid/net/thread/ThreadNetworkSpecifier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/net/thread/ThreadNetworkException;)V
    .registers 5

    .line 114
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkFactory;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to join Thread network: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkFactory$1;->val$specifier:Landroid/net/thread/ThreadNetworkSpecifier;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2

    .line 111
    check-cast p1, Landroid/net/thread/ThreadNetworkException;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkFactory$1;->onError(Landroid/net/thread/ThreadNetworkException;)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2

    .line 111
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkFactory$1;->onResult(Ljava/lang/Void;)V

    return-void
.end method

.method public onResult(Ljava/lang/Void;)V
    .registers 4

    .line 119
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkFactory;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Successfully joined Thread network: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkFactory$1;->val$specifier:Landroid/net/thread/ThreadNetworkSpecifier;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method
