.class Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;
.super Ljava/lang/Object;
.source "WifiP2pNative.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;


# instance fields
.field private final mExternalListener:Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;

.field private mValid:Z

.field final synthetic this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pNative;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;)V
    .registers 3

    .line 105
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->mExternalListener:Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;

    const/4 p1, 0x1

    .line 107
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->mValid:Z

    return-void
.end method


# virtual methods
.method public onDestroyed(Ljava/lang/String;)V
    .registers 6

    .line 130
    const-string v0, "P2P InterfaceDestroyedListener "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/p2p/WifiP2pNative;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 131
    :try_start_9
    const-string v2, "WifiP2pNative"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->mValid:Z

    if-nez v0, :cond_29

    .line 133
    const-string p0, "WifiP2pNative"

    const-string p1, "Ignoring stale interface destroyed listener"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    monitor-exit v1

    return-void

    :catchall_27
    move-exception p0

    goto :goto_33

    .line 136
    :cond_29
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->teardownAndInvalidate(Ljava/lang/String;)V

    .line 137
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->mExternalListener:Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;->onDestroyed(Ljava/lang/String;)V

    .line 138
    monitor-exit v1

    return-void

    :goto_33
    monitor-exit v1
    :try_end_34
    .catchall {:try_start_9 .. :try_end_34} :catchall_27

    throw p0
.end method

.method public teardownAndInvalidate(Ljava/lang/String;)V
    .registers 5

    .line 111
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/p2p/WifiP2pNative;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 112
    :try_start_7
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmSupplicantP2pIfaceHal(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->deregisterDeathHandler()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 113
    const-string v1, "WifiP2pNative"

    const-string v2, "Failed to deregister p2p supplicant death handler"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d

    :catchall_1b
    move-exception p0

    goto :goto_5c

    .line 115
    :cond_1d
    :goto_1d
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_45

    .line 116
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmSupplicantP2pIfaceHal(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->teardownIface(Ljava/lang/String;)Z

    .line 117
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmP2pIface(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p1

    if-eqz p1, :cond_45

    .line 118
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiNative;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fgetmP2pIface(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v1

    iget v1, v1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiNative;->teardownP2pIface(I)V

    .line 121
    :cond_45
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fputmP2pIfaceName(Lcom/android/server/wifi/p2p/WifiP2pNative;Ljava/lang/String;)V

    .line 122
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->this$0:Lcom/android/server/wifi/p2p/WifiP2pNative;

    invoke-static {p1, v1}, Lcom/android/server/wifi/p2p/WifiP2pNative;->-$$Nest$fputmP2pIface(Lcom/android/server/wifi/p2p/WifiP2pNative;Lcom/android/server/wifi/WifiNative$Iface;)V

    const/4 p1, 0x0

    .line 123
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->mValid:Z

    .line 124
    const-string p0, "WifiP2pNative"

    const-string p1, "teardownAndInvalidate is completed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    monitor-exit v0

    return-void

    :goto_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_7 .. :try_end_5d} :catchall_1b

    throw p0
.end method
