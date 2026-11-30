.class Lcom/android/server/wifi/DppManager$1;
.super Ljava/lang/Object;
.source "DppManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$DppEventCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/DppManager;


# direct methods
.method public static synthetic $r8$lambda$9egkWuoRxeY_L0yXn3ffh3JU5KA(Lcom/android/server/wifi/DppManager$1;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager$1;->lambda$onProgress$2(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$T_odvaeQzPMXbxYd5RLmi_9nNSk(Lcom/android/server/wifi/DppManager$1;Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/DppManager$1;->lambda$onSuccessConfigReceived$0(Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$YGZLIk5F-Z4h5iibc--1M4oJXH4(Lcom/android/server/wifi/DppManager$1;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager$1;->lambda$onSuccess$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$d792GGzEzqXOaY9ULxMx7TY12J4(Lcom/android/server/wifi/DppManager$1;ILjava/lang/String;Ljava/lang/String;[I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/DppManager$1;->lambda$onFailure$3(ILjava/lang/String;Ljava/lang/String;[I)V

    return-void
.end method

.method public static synthetic $r8$lambda$yODYLEXh1GnGSrIiNSnRaqB6c_A(Lcom/android/server/wifi/DppManager$1;[B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager$1;->lambda$onDppConfiguratorKeyUpdate$4([B)V

    return-void
.end method

.method public static synthetic $r8$lambda$z9WAs2FWIfNTCZQmcHj0bYyDkGs(Lcom/android/server/wifi/DppManager$1;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager$1;->lambda$onConnectionStatusResultSent$5(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/DppManager;)V
    .registers 2

    .line 85
    iput-object p1, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onConnectionStatusResultSent$5(I)V
    .registers 2

    .line 125
    iget-object p0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/DppManager;->-$$Nest$monConnectionStatusResultSent(Lcom/android/server/wifi/DppManager;I)V

    return-void
.end method

.method private synthetic lambda$onDppConfiguratorKeyUpdate$4([B)V
    .registers 2

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/DppManager;->-$$Nest$monDppConfiguratorKeyUpdate(Lcom/android/server/wifi/DppManager;[B)V

    return-void
.end method

.method private synthetic lambda$onFailure$3(ILjava/lang/String;Ljava/lang/String;[I)V
    .registers 5

    .line 111
    iget-object p0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/DppManager;->-$$Nest$monFailure(Lcom/android/server/wifi/DppManager;ILjava/lang/String;Ljava/lang/String;[I)V

    return-void
.end method

.method private synthetic lambda$onProgress$2(I)V
    .registers 2

    .line 104
    iget-object p0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/DppManager;->-$$Nest$monProgress(Lcom/android/server/wifi/DppManager;I)V

    return-void
.end method

.method private synthetic lambda$onSuccess$1(I)V
    .registers 2

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/DppManager;->-$$Nest$monSuccess(Lcom/android/server/wifi/DppManager;I)V

    return-void
.end method

.method private synthetic lambda$onSuccessConfigReceived$0(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 3

    .line 90
    iget-object p0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/DppManager;->-$$Nest$monSuccessConfigReceived(Lcom/android/server/wifi/DppManager;Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method


# virtual methods
.method public onConnectionStatusResultSent(I)V
    .registers 4

    .line 124
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/DppManager$1;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDppConfiguratorKeyUpdate([B)V
    .registers 4

    .line 117
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/DppManager$1;[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    .registers 12

    .line 110
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/DppManager$1;ILjava/lang/String;Ljava/lang/String;[I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onProgress(I)V
    .registers 4

    .line 103
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/DppManager$1;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onSuccess(I)V
    .registers 4

    .line 96
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/DppManager$1;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onSuccessConfigReceived(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 5

    .line 89
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$1;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/DppManager$1$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/DppManager$1;Landroid/net/wifi/WifiConfiguration;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
