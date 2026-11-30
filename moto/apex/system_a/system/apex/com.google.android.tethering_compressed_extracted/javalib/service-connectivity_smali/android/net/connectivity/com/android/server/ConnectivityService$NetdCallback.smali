.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;
.super Landroid/net/connectivity/com/android/net/module/util/BaseNetdUnsolicitedEventListener;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetdCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$5ZbHC_JJ8MEfHzQOMJtra0zusVQ(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 3

    .line 14690
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->handleInterfaceLinkStateChanged(Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$94VCTQVF84PEWk3ujWN8Gms1s6o(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 2

    .line 14698
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->handleInterfaceRemoved(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xv7YFvzaI3VONLMg1joR_u6hOiU(Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->lambda$onInterfaceRemoved$3(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$isRDqUmLY1WgU8nEG1UtiLWLd8U(Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;Ljava/lang/String;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->lambda$onInterfaceLinkStateChanged$1(Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 14678
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/BaseNetdUnsolicitedEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void
.end method

.method private synthetic lambda$onInterfaceLinkStateChanged$1(Ljava/lang/String;Z)V
    .registers 4

    .line 14689
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Z)V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mforEachNetworkAgentInfo(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/function/Consumer;)V

    return-void
.end method

.method private synthetic lambda$onInterfaceRemoved$3(Ljava/lang/String;)V
    .registers 3

    .line 14697
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mforEachNetworkAgentInfo(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/function/Consumer;)V

    return-void
.end method


# virtual methods
.method public onInterfaceClassActivityChanged(ZIJI)V
    .registers 13

    .line 14682
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object p0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;

    move v2, p1

    move v3, p2

    move-wide v4, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;-><init>(ZIJI)V

    const/16 p1, 0x31

    invoke-virtual {p0, p1, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onInterfaceLinkStateChanged(Ljava/lang/String;Z)V
    .registers 5

    .line 14688
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onInterfaceRemoved(Ljava/lang/String;)V
    .registers 4

    .line 14696
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetdCallback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
