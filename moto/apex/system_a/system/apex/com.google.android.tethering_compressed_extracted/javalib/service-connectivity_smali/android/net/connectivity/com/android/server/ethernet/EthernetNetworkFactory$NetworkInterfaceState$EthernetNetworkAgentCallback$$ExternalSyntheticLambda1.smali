.class public final synthetic Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->$r8$lambda$mcLxQn3vUrIKGoEEeX9s9qW0b1E(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;Ljava/lang/Runnable;)V

    return-void
.end method
