.class Lcom/fingerprints/extension/FpcExtService$1;
.super Lcom/fingerprints/fpc/extension/IFpcExtensionCallback$Stub;
.source "FpcExtService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/FpcExtService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fingerprints/extension/FpcExtService;


# direct methods
.method constructor <init>(Lcom/fingerprints/extension/FpcExtService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/fingerprints/extension/FpcExtService;

    .line 47
    iput-object p1, p0, Lcom/fingerprints/extension/FpcExtService$1;->this$0:Lcom/fingerprints/extension/FpcExtService;

    invoke-direct {p0}, Lcom/fingerprints/fpc/extension/IFpcExtensionCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService$1;->this$0:Lcom/fingerprints/extension/FpcExtService;

    # getter for: Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;
    invoke-static {v0}, Lcom/fingerprints/extension/FpcExtService;->access$000(Lcom/fingerprints/extension/FpcExtService;)Lcom/fingerprints/extension/util/Logger;

    move-result-object v0

    const-string v1, "getInterfaceHash"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 66
    const/4 v0, 0x0

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService$1;->this$0:Lcom/fingerprints/extension/FpcExtService;

    # getter for: Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;
    invoke-static {v0}, Lcom/fingerprints/extension/FpcExtService;->access$000(Lcom/fingerprints/extension/FpcExtService;)Lcom/fingerprints/extension/util/Logger;

    move-result-object v0

    const-string v1, "getInterfaceVersion"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 61
    const/4 v0, 0x0

    return v0
.end method

.method public onRequestCallback(I[B[B)V
    .registers 7
    .param p1, "i"    # I
    .param p2, "bytes"    # [B
    .param p3, "bytes1"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService$1;->this$0:Lcom/fingerprints/extension/FpcExtService;

    # getter for: Lcom/fingerprints/extension/FpcExtService;->mLogger:Lcom/fingerprints/extension/util/Logger;
    invoke-static {v0}, Lcom/fingerprints/extension/FpcExtService;->access$000(Lcom/fingerprints/extension/FpcExtService;)Lcom/fingerprints/extension/util/Logger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callback request id :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 51
    iget-object v0, p0, Lcom/fingerprints/extension/FpcExtService$1;->this$0:Lcom/fingerprints/extension/FpcExtService;

    # getter for: Lcom/fingerprints/extension/FpcExtService;->mCallbackMap:Ljava/util/Map;
    invoke-static {v0}, Lcom/fingerprints/extension/FpcExtService;->access$100(Lcom/fingerprints/extension/FpcExtService;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 52
    .local v1, "key":Ljava/lang/String;
    iget-object v2, p0, Lcom/fingerprints/extension/FpcExtService$1;->this$0:Lcom/fingerprints/extension/FpcExtService;

    # getter for: Lcom/fingerprints/extension/FpcExtService;->mCallbackMap:Ljava/util/Map;
    invoke-static {v2}, Lcom/fingerprints/extension/FpcExtService;->access$100(Lcom/fingerprints/extension/FpcExtService;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fingerprints/extension/IFpcExtServiceCallback;

    .line 53
    .local v2, "callback":Lcom/fingerprints/extension/IFpcExtServiceCallback;
    if-eqz v2, :cond_47

    .line 54
    invoke-interface {v2, p1, p2, p3}, Lcom/fingerprints/extension/IFpcExtServiceCallback;->onServiceCallback(I[B[B)V

    .line 56
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "callback":Lcom/fingerprints/extension/IFpcExtServiceCallback;
    :cond_47
    goto :goto_2a

    .line 57
    :cond_48
    return-void
.end method
