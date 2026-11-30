.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

.field public final synthetic f$1:Landroid/net/LinkProperties;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Landroid/net/LinkProperties;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda0;->f$1:Landroid/net/LinkProperties;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda0;->f$1:Landroid/net/LinkProperties;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->$r8$lambda$W4LSWJjlcFZelMi32wK7DQjA8u8(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Landroid/net/LinkProperties;)V

    return-void
.end method
