.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$3;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"

# interfaces
.implements Landroid/net/TetheringManager$TetheringEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V
    .registers 2

    .line 229
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$3;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocalOnlyInterfacesChanged(Ljava/util/List;)V
    .registers 3

    .line 232
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$3;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmLocalOnlyInterfaces(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mhandleTetherInterfacesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public onTetheredInterfacesChanged(Ljava/util/List;)V
    .registers 3

    .line 237
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$3;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$fgetmTetheredInterfaces(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->-$$Nest$mhandleTetherInterfacesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method
