.class Lcom/android/server/wifi/WifiServiceImpl$1;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 782
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$1;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRestrictionStarted(I)V
    .registers 7

    .line 785
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$1;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmRestrictAutoJoinToSubIdCallbacks(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 795
    :goto_b
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$1;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    if-ge v1, v0, :cond_34

    .line 788
    :try_start_f
    invoke-static {v2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmRestrictAutoJoinToSubIdCallbacks(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/os/RemoteCallbackList;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;

    .line 789
    invoke-interface {v2, p1}, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;->onRestrictionStarted(I)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1c} :catch_1d

    goto :goto_31

    :catch_1d
    move-exception v2

    .line 791
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "IRestrictAutoJoinToSubIdCallback.onRestrictionStarted: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 795
    :cond_34
    invoke-static {v2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmRestrictAutoJoinToSubIdCallbacks(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/os/RemoteCallbackList;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method public onRestrictionsStopped()V
    .registers 6

    .line 800
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$1;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmRestrictAutoJoinToSubIdCallbacks(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 811
    :goto_b
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$1;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    if-ge v1, v0, :cond_34

    .line 803
    :try_start_f
    invoke-static {v2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmRestrictAutoJoinToSubIdCallbacks(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/os/RemoteCallbackList;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;

    .line 804
    invoke-interface {v2}, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;->onRestrictionsStopped()V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1c} :catch_1d

    goto :goto_31

    :catch_1d
    move-exception v2

    .line 806
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "IRestrictAutoJoinToSubIdCallback.onRestrictionsStopped: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 811
    :cond_34
    invoke-static {v2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmRestrictAutoJoinToSubIdCallbacks(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/os/RemoteCallbackList;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method
