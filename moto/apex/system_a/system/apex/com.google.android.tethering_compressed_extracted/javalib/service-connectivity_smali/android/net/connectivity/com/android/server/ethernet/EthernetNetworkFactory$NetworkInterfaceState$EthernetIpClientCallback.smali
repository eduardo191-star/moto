.class Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;
.super Landroid/net/connectivity/android/net/ip/IpClientCallbacks;
.source "EthernetNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EthernetIpClientCallback"
.end annotation


# instance fields
.field private final mIpClientShutdownCv:Landroid/os/ConditionVariable;

.field private final mIpClientStartCv:Landroid/os/ConditionVariable;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;


# direct methods
.method public static synthetic $r8$lambda$Gi_MJfsrHzX00Rg8MpOwi8RKu28(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->lambda$onProvisioningSuccess$1(Landroid/net/LinkProperties;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LnuktVchjb7g-6tgthhmnRh6lQk(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->lambda$onReachabilityLost$4(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_0pgCYJUshhxP4VKASAr5jxBZ08(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->lambda$onLinkPropertiesChange$3(Landroid/net/LinkProperties;)V

    return-void
.end method

.method public static synthetic $r8$lambda$duejletVCrEWWhsRqwfckWlNdik(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->lambda$safelyPostOnHandler$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wtXcqZmGD9tOYVcWCs8X3Qf95Yg(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->lambda$onProvisioningFailure$2()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mawaitIpClientShutdown(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->awaitIpClientShutdown()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mawaitIpClientStart(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->awaitIpClientStart()V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 3

    .line 359
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;-><init>()V

    .line 360
    new-instance p1, Landroid/os/ConditionVariable;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->mIpClientStartCv:Landroid/os/ConditionVariable;

    .line 361
    new-instance p1, Landroid/os/ConditionVariable;

    invoke-direct {p1, v0}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->mIpClientShutdownCv:Landroid/os/ConditionVariable;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V

    return-void
.end method

.method private awaitIpClientShutdown()V
    .registers 1

    .line 374
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->mIpClientShutdownCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->block()V

    return-void
.end method

.method private awaitIpClientStart()V
    .registers 1

    .line 370
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->mIpClientStartCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->block()V

    return-void
.end method

.method private synthetic lambda$onLinkPropertiesChange$3(Landroid/net/LinkProperties;)V
    .registers 2

    .line 403
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$mhandleOnLinkPropertiesChange(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/LinkProperties;)V

    return-void
.end method

.method private synthetic lambda$onProvisioningFailure$2()V
    .registers 1

    .line 398
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$mhandleOnProvisioningFailure(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V

    return-void
.end method

.method private synthetic lambda$onProvisioningSuccess$1(Landroid/net/LinkProperties;)V
    .registers 2

    .line 391
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$mhandleOnProvisioningSuccess(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/LinkProperties;)V

    return-void
.end method

.method private synthetic lambda$onReachabilityLost$4(Ljava/lang/String;)V
    .registers 2

    .line 408
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$mhandleOnReachabilityLost(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$safelyPostOnHandler$0(Ljava/lang/Runnable;)V
    .registers 3

    .line 379
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmIpClientCallback(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    move-result-object v0

    if-eq p0, v0, :cond_9

    return-void

    .line 385
    :cond_9
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private safelyPostOnHandler(Ljava/lang/Runnable;)V
    .registers 4

    .line 378
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public onIpClientCreated(Landroid/net/connectivity/android/net/ip/IIpClient;)V
    .registers 4

    .line 365
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;->makeIpClientManager(Landroid/net/connectivity/android/net/ip/IIpClient;)Landroid/net/connectivity/android/net/ip/IpClientManager;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fputmIpClient(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/android/net/ip/IpClientManager;)V

    .line 366
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->mIpClientStartCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onLinkPropertiesChange(Landroid/net/LinkProperties;)V
    .registers 3

    .line 403
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Landroid/net/LinkProperties;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->safelyPostOnHandler(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProvisioningFailure(Landroid/net/LinkProperties;)V
    .registers 2

    .line 398
    new-instance p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->safelyPostOnHandler(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProvisioningSuccess(Landroid/net/LinkProperties;)V
    .registers 3

    .line 391
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Landroid/net/LinkProperties;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->safelyPostOnHandler(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onQuit()V
    .registers 3

    .line 413
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fputmIpClient(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/android/net/ip/IpClientManager;)V

    .line 414
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->mIpClientShutdownCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onReachabilityLost(Ljava/lang/String;)V
    .registers 3

    .line 408
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->safelyPostOnHandler(Ljava/lang/Runnable;)V

    return-void
.end method
