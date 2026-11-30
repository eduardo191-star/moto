.class Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;
.super Ljava/lang/Object;
.source "NsdService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SocketRequestMonitor"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 2

    .line 695
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;-><init>(Landroid/net/connectivity/com/android/server/NsdService;)V

    return-void
.end method


# virtual methods
.method public onSocketDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 3

    .line 716
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmWifiLockRequiredNetworks(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/util/ArraySet;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 717
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mupdateMulticastLock(Landroid/net/connectivity/com/android/server/NsdService;)V

    :cond_11
    return-void
.end method

.method public onSocketRequestFulfilled(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[I)V
    .registers 4

    if-eqz p1, :cond_22

    const/4 p2, 0x1

    .line 703
    invoke-static {p3, p2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result p2

    if-eqz p2, :cond_22

    const/4 p2, 0x4

    .line 704
    invoke-static {p3, p2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result p2

    if-eqz p2, :cond_11

    goto :goto_22

    .line 708
    :cond_11
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmWifiLockRequiredNetworks(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/util/ArraySet;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    .line 709
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mupdateMulticastLock(Landroid/net/connectivity/com/android/server/NsdService;)V

    :cond_22
    :goto_22
    return-void
.end method
