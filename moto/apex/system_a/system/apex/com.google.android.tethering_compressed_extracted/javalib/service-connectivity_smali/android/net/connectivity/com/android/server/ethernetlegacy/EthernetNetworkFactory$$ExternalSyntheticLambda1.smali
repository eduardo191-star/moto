.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    check-cast p2, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->$r8$lambda$VGltBmg7IBerzJujzAme2Dm3fv0(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)I

    move-result p0

    return p0
.end method
