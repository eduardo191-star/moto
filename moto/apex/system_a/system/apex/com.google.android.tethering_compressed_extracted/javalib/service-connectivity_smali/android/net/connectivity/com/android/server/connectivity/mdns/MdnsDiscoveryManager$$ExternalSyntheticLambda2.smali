.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->$r8$lambda$_6Dv4YBP3ng91gjoeV5nJuEC8MY(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V

    return-void
.end method
