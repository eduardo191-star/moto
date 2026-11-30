.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda4;->f$3:Z

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->$r8$lambda$PSo2OdTkZvkVGV0ZRLz2C71_sa0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    return-void
.end method
