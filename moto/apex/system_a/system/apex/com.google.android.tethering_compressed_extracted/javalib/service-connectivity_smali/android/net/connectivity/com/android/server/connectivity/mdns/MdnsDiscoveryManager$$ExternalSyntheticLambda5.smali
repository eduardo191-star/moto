.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

.field public final synthetic f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->$r8$lambda$I4UTGb6AelW_BrkvPxpBm8j4Zak(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method
