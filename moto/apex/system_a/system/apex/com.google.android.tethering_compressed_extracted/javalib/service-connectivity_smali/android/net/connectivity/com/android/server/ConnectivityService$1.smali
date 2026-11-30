.class Landroid/net/connectivity/com/android/server/ConnectivityService$1;
.super Ljava/lang/Object;
.source "ConnectivityService.java"

# interfaces
.implements Landroid/app/ActivityManager$UidFrozenStateChangedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;-><init>(Landroid/content/Context;Landroid/net/connectivity/android/net/IDnsResolver;Landroid/net/metrics/IpConnectivityLog;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 2441
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$1;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUidFrozenStateChanged([I[I)V
    .registers 5

    .line 2444
    array-length v0, p1

    array-length v1, p2

    if-eq v0, v1, :cond_24

    .line 2445
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uids has length "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " but frozenStates has length "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2450
    :cond_24
    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;-><init>([I[I)V

    .line 2453
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$1;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$1;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object p0

    const/16 p2, 0x3d

    .line 2454
    invoke-virtual {p0, p2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 2453
    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
