.class Lcom/android/server/thread/ThreadNetworkControllerService$2;
.super Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;->onUserRestrictionsChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$shouldEnableThread:Z


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Z)V
    .registers 3

    .line 780
    iput-boolean p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$2;->val$shouldEnableThread:Z

    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 4

    .line 790
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed to "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 792
    iget-boolean p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$2;->val$shouldEnableThread:Z

    if-eqz p0, :cond_12

    const-string p0, "enable"

    goto :goto_14

    :cond_12
    const-string p0, "disable"

    :goto_14
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " Thread for user restriction change"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 790
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .registers 3

    .line 783
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    .line 784
    iget-boolean p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$2;->val$shouldEnableThread:Z

    if-eqz p0, :cond_b

    const-string p0, "Enabled"

    goto :goto_d

    :cond_b
    const-string p0, "Disabled"

    :goto_d
    const-string v1, " Thread due to user restriction change"

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 783
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    return-void
.end method
