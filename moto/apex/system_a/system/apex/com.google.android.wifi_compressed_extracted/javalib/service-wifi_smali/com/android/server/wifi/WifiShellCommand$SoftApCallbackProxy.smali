.class Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;
.super Landroid/net/wifi/ISoftApCallback$Stub;
.source "WifiShellCommand.java"


# instance fields
.field private final mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mPrintWriter:Ljava/io/PrintWriter;

.field final synthetic this$0:Lcom/android/server/wifi/WifiShellCommand;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 331
    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-direct {p0}, Landroid/net/wifi/ISoftApCallback$Stub;-><init>()V

    .line 332
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    .line 333
    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public onBlockedClientConnecting(Landroid/net/wifi/WifiClient;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onCapabilityChanged(Landroid/net/wifi/SoftApCapability;)V
    .registers 4

    .line 366
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCapabilityChanged "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onClientsDisconnected(Landroid/net/wifi/SoftApInfo;Ljava/util/List;)V
    .registers 5

    .line 375
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onClientsDisconnected, info: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", clients: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public onConnectedClientsOrInfoChanged(Ljava/util/Map;Ljava/util/Map;ZZ)V
    .registers 7

    .line 357
    iget-object p4, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onConnectedClientsOrInfoChanged, infos: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", clients: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", isBridged: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 359
    iget-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-static {p2}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$fgetmSapState(Lcom/android/server/wifi/WifiShellCommand;)I

    move-result p2

    const/16 p3, 0xd

    if-ne p2, p3, :cond_38

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-eqz p1, :cond_38

    .line 360
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_38
    return-void
.end method

.method public onStateChanged(Landroid/net/wifi/SoftApState;)V
    .registers 5

    .line 338
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStateChanged with state: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 340
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-virtual {p1}, Landroid/net/wifi/SoftApState;->getState()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$fputmSapState(Lcom/android/server/wifi/WifiShellCommand;I)V

    .line 341
    iget-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$fgetmSapState(Lcom/android/server/wifi/WifiShellCommand;)I

    move-result p1

    const/16 v0, 0xd

    if-ne p1, v0, :cond_2e

    .line 342
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    const-string p1, " SAP is enabled successfully"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 345
    :cond_2e
    iget-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$fgetmSapState(Lcom/android/server/wifi/WifiShellCommand;)I

    move-result p1

    const/16 v0, 0xb

    if-ne p1, v0, :cond_40

    .line 346
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    const-string p1, " SAP is disabled"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 347
    :cond_40
    iget-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$fgetmSapState(Lcom/android/server/wifi/WifiShellCommand;)I

    move-result p1

    const/16 v0, 0xe

    if-ne p1, v0, :cond_56

    .line 348
    iget-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mPrintWriter:Ljava/io/PrintWriter;

    const-string v0, " SAP failed to start"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 349
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$SoftApCallbackProxy;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_56
    return-void
.end method
