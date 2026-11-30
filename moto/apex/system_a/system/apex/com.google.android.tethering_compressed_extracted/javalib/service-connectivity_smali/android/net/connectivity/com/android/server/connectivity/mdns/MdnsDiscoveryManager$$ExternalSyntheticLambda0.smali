.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

.field public final synthetic f$1:Ljava/io/PrintWriter;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda0;->f$1:Ljava/io/PrintWriter;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda0;->f$1:Ljava/io/PrintWriter;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->$r8$lambda$Q6hooGxN2m7zn8kkP2QM1Mxgj8g(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/io/PrintWriter;)V

    return-void
.end method
