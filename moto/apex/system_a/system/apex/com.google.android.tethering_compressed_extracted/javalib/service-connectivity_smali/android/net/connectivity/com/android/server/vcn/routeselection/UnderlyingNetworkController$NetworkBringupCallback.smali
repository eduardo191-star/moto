.class Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkBringupCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "UnderlyingNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NetworkBringupCallback"
.end annotation


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V
    .registers 2

    .line 557
    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method
