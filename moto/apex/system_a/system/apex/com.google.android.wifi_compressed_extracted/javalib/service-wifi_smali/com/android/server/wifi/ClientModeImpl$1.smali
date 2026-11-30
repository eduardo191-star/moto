.class Lcom/android/server/wifi/ClientModeImpl$1;
.super Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;
.source "ClientModeImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 2

    .line 935
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$1;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-direct {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler$InsecureEapNetworkHandlerCallbacks;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccept(Ljava/lang/String;I)V
    .registers 6

    .line 938
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$1;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Accept Root CA cert for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 939
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$1;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const p1, 0x2012d

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .registers 5

    .line 952
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$1;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Insecure EAP network error for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 953
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$1;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v0, 0x4

    const/4 v1, 0x0

    const v2, 0x2012e

    invoke-virtual {p0, v2, v0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onReject(Ljava/lang/String;Z)V
    .registers 6

    .line 944
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$1;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Reject Root CA cert for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 945
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$1;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x2012e

    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1, p2, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method
