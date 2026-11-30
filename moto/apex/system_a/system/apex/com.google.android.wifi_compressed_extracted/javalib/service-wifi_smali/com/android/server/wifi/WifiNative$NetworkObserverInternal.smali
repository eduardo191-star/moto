.class Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;


# instance fields
.field private final mInterfaceId:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$yh6Er_vcwx94QSVzUiRVCI-YgUk(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->lambda$interfaceLinkStateChanged$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiNative;I)V
    .registers 3

    .line 1199
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1200
    iput p2, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->mInterfaceId:I

    return-void
.end method

.method private synthetic lambda$interfaceLinkStateChanged$0(Ljava/lang/String;)V
    .registers 8

    .line 1216
    const-string v0, "Received iface link up/down notification on an invalid iface="

    const-string v1, "Received iface link up/down notification on an invalid iface="

    const-string v2, "interfaceLinkStateChanged: ifaceName="

    iget-object v3, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v3}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiNative;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1217
    :try_start_d
    iget-object v4, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v4}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNative;)Z

    move-result v4

    if-eqz v4, :cond_45

    .line 1218
    const-string v4, "WifiNative"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mInterfaceId = "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->mInterfaceId:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mIfaceMgr="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v2}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmIfaceMgr(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$IfaceManager;

    move-result-object v2

    .line 1220
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiNative$IfaceManager;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1218
    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_45

    :catchall_43
    move-exception p0

    goto :goto_a3

    .line 1222
    :cond_45
    :goto_45
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v2}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmIfaceMgr(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$IfaceManager;

    move-result-object v2

    iget v4, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->mInterfaceId:I

    invoke-static {v2, v4}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v2
    :try_end_51
    .catchall {:try_start_d .. :try_end_51} :catchall_43

    .line 1230
    iget-object v4, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    if-nez v2, :cond_70

    .line 1224
    :try_start_55
    invoke-static {v4}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNative;)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 1225
    const-string p1, "WifiNative"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->mInterfaceId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    :cond_6e
    monitor-exit v3

    return-void

    .line 1230
    :cond_70
    invoke-static {v4}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmIfaceMgr(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$IfaceManager;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v1

    if-eqz v1, :cond_88

    if-eq v1, v2, :cond_7d

    goto :goto_88

    .line 1238
    :cond_7d
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->isInterfaceUp(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p0, v1, p1}, Lcom/android/server/wifi/WifiNative;->-$$Nest$monInterfaceStateChanged(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative$Iface;Z)V

    .line 1239
    monitor-exit v3

    return-void

    .line 1232
    :cond_88
    :goto_88
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNative;)Z

    move-result p0

    if-eqz p0, :cond_a1

    .line 1233
    const-string p0, "WifiNative"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1236
    :cond_a1
    monitor-exit v3

    return-void

    .line 1239
    :goto_a3
    monitor-exit v3
    :try_end_a4
    .catchall {:try_start_55 .. :try_end_a4} :catchall_43

    throw p0
.end method


# virtual methods
.method public interfaceAdded(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public interfaceLinkStateChanged(Ljava/lang/String;Z)V
    .registers 4

    .line 1215
    iget-object p2, p0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p2}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNative;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public interfaceStatusChanged(Ljava/lang/String;Z)V
    .registers 3

    .line 0
    return-void
.end method
