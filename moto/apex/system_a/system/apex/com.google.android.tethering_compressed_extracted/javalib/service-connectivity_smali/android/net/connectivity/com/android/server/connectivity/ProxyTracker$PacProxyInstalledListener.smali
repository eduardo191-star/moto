.class Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;
.super Ljava/lang/Object;
.source "ProxyTracker.java"

# interfaces
.implements Landroid/net/PacProxyManager$PacProxyInstalledListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PacProxyInstalledListener"
.end annotation


# instance fields
.field private final mEvent:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;I)V
    .registers 3

    .line 92
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;->mEvent:I

    return-void
.end method


# virtual methods
.method public onPacProxyInstalled(Landroid/net/Network;Landroid/net/ProxyInfo;)V
    .registers 6

    .line 97
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PAC proxy installed on network "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->-$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->-$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;)Landroid/os/Handler;

    move-result-object v1

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker$PacProxyInstalledListener;->mEvent:I

    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 100
    invoke-virtual {v1, p0, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 99
    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
