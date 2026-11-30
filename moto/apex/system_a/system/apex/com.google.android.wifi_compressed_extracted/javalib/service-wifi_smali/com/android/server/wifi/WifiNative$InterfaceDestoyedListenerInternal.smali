.class Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;


# instance fields
.field private final mInterfaceId:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;I)V
    .registers 3

    .line 1003
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1004
    iput p2, p0, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;->mInterfaceId:I

    return-void
.end method


# virtual methods
.method public onDestroyed(Ljava/lang/String;)V
    .registers 7

    .line 1009
    const-string v0, "Successfully torn down "

    const-string v1, "Received iface destroyed notification on an invalid iface="

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v2}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiNative;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1010
    :try_start_b
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v3}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmIfaceMgr(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$IfaceManager;

    move-result-object v3

    iget v4, p0, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;->mInterfaceId:I

    invoke-static {v3, v4}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v3
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_33

    .line 1018
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    if-nez v3, :cond_37

    .line 1012
    :try_start_1b
    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNative;)Z

    move-result p0

    if-eqz p0, :cond_35

    .line 1013
    const-string p0, "WifiNative"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_35

    :catchall_33
    move-exception p0

    goto :goto_4d

    .line 1016
    :cond_35
    :goto_35
    monitor-exit v2

    return-void

    .line 1018
    :cond_37
    invoke-static {p0, v3}, Lcom/android/server/wifi/WifiNative;->-$$Nest$monInterfaceDestroyed(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 1019
    const-string p0, "WifiNative"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1020
    monitor-exit v2

    return-void

    :goto_4d
    monitor-exit v2
    :try_end_4e
    .catchall {:try_start_1b .. :try_end_4e} :catchall_33

    throw p0
.end method
