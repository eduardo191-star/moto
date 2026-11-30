.class Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;
.super Ljava/lang/Object;
.source "EthernetNetworkFactory.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EthernetNetworkAgentCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;


# direct methods
.method public static synthetic $r8$lambda$_77yAIb8JoGCwP5AKJcgeGY0MfQ(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->lambda$onNetworkUnwanted$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$mcLxQn3vUrIKGoEEeX9s9qW0b1E(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->lambda$safelyPostOnHandler$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 2

    .line 418
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V

    return-void
.end method

.method private synthetic lambda$onNetworkUnwanted$1()V
    .registers 1

    .line 431
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$mstop(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V

    return-void
.end method

.method private synthetic lambda$safelyPostOnHandler$0(Ljava/lang/Runnable;)V
    .registers 3

    .line 421
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmNetworkAgentCallback(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;

    move-result-object v0

    if-eq p0, v0, :cond_9

    return-void

    .line 425
    :cond_9
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private safelyPostOnHandler(Ljava/lang/Runnable;)V
    .registers 4

    .line 420
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public onNetworkUnwanted()V
    .registers 2

    .line 431
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;->safelyPostOnHandler(Ljava/lang/Runnable;)V

    return-void
.end method
