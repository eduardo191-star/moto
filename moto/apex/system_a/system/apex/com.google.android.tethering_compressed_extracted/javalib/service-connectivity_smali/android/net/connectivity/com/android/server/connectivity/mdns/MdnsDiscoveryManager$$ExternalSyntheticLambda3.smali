.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$1:I

    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$2:I

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$3:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$1:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$2:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;->f$3:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-static {v0, v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->$r8$lambda$Oogc5aVt1Fo656hquszKPH3ocHk(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method
