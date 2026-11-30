.class public Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;
.super Landroid/net/ICaptivePortal$Stub;
.source "ConnectivityService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CaptivePortalImpl"
.end annotation


# instance fields
.field private mDelegateUidCaller:Landroid/os/IBinder;

.field private final mNetwork:Landroid/net/Network;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$5MOA_opRjGc5gS4FlBUdvTyhncc(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;ILandroid/os/IBinder;Landroid/net/IIntResultListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->lambda$setDelegateUid$0(ILandroid/os/IBinder;Landroid/net/IIntResultListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FmXnLeSUWwbB5QVH2oKftmMPYYY(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->lambda$binderDied$1()V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;)V
    .registers 3

    .line 7055
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Landroid/net/ICaptivePortal$Stub;-><init>()V

    .line 7056
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mNetwork:Landroid/net/Network;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;)V

    return-void
.end method

.method private getNetworkMonitorManager(Landroid/net/Network;)Landroid/net/connectivity/android/net/NetworkMonitorManager;
    .registers 2

    .line 7159
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->getNetworkAgentInfoForNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 7163
    :cond_a
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkMonitor()Landroid/net/connectivity/android/net/NetworkMonitorManager;

    move-result-object p0

    return-object p0
.end method

.method private handleSetDelegateUid(ILandroid/os/IBinder;)I
    .registers 5

    .line 7108
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mensureRunningOnConnectivityServiceThread(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    .line 7109
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mDelegateUidCaller:Landroid/os/IBinder;

    if-nez v0, :cond_13

    .line 7110
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mDelegateUidCaller:Landroid/os/IBinder;

    const/4 v0, 0x0

    .line 7114
    :try_start_c
    invoke-interface {p2, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_f} :catch_10

    goto :goto_13

    .line 7117
    :catch_10
    sget p0, Landroid/system/OsConstants;->ENOTCONN:I

    return p0

    .line 7120
    :cond_13
    :goto_13
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mNetwork:Landroid/net/Network;

    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->getNetworkAgentInfoForNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p2

    if-nez p2, :cond_20

    .line 7121
    sget p0, Landroid/system/OsConstants;->ENOENT:I

    return p0

    .line 7122
    :cond_20
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_29

    sget p0, Landroid/system/OsConstants;->ENOENT:I

    return p0

    .line 7124
    :cond_29
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetAllCaptivePortalDelegateUids(Landroid/net/connectivity/com/android/server/ConnectivityService;)Ljava/util/Set;

    move-result-object v0

    .line 7125
    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->updateDelegateUid(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)I

    move-result p1

    .line 7129
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetAllCaptivePortalDelegateUids(Landroid/net/connectivity/com/android/server/ConnectivityService;)Ljava/util/Set;

    move-result-object p2

    .line 7130
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastV()Z

    move-result v1

    if-nez v1, :cond_4b

    .line 7133
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1, v0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateGlobalAllowBypassVpn(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/Set;Ljava/util/Set;)I

    move-result p1

    .line 7135
    :cond_4b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, v0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateAllVpnForDelegateUid(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/Set;Ljava/util/Set;)V

    return p1
.end method

.method private synthetic lambda$binderDied$1()V
    .registers 3

    const/4 v0, -0x1

    .line 7170
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mDelegateUidCaller:Landroid/os/IBinder;

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->handleSetDelegateUid(ILandroid/os/IBinder;)I

    return-void
.end method

.method private synthetic lambda$setDelegateUid$0(ILandroid/os/IBinder;Landroid/net/IIntResultListener;)V
    .registers 4

    .line 7147
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->handleSetDelegateUid(ILandroid/os/IBinder;)I

    move-result p0

    .line 7149
    :try_start_4
    invoke-interface {p3, p0}, Landroid/net/IIntResultListener;->onResult(I)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_7

    :catch_7
    return-void
.end method

.method private updateDelegateUid(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)I
    .registers 5

    .line 7094
    invoke-virtual {p1, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isCurrentUidDelegate(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 7098
    :cond_8
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->removeCaptivePortalDelegateUid(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    :cond_f
    const/4 v0, -0x1

    if-ne p2, v0, :cond_13

    return v1

    .line 7104
    :cond_13
    invoke-virtual {p1, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setCaptivePortalDelegateUid(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public appRequest(I)V
    .registers 4

    .line 7076
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mNetwork:Landroid/net/Network;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->getNetworkMonitorManager(Landroid/net/Network;)Landroid/net/connectivity/android/net/NetworkMonitorManager;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_2c

    :cond_9
    const/16 v1, 0x64

    if-ne p1, v1, :cond_2c

    .line 7084
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhasNetworkStackPermission(Landroid/net/connectivity/com/android/server/ConnectivityService;)Z

    move-result p1

    if-nez p1, :cond_1f

    .line 7085
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Calling appRequest() without proper permission. Skip"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 7089
    :cond_1f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getCallingUid()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/net/NetworkMonitorManager;->forceReevaluation(I)Z

    :cond_2c
    :goto_2c
    return-void
.end method

.method public appResponse(I)V
    .registers 4

    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    .line 7062
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$menforceSettingsPermission(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    goto :goto_24

    :cond_9
    const/4 v0, 0x1

    if-ne p1, v0, :cond_24

    .line 7064
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    const/16 v1, 0x3a

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mNetwork:Landroid/net/Network;

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    .line 7069
    :cond_24
    :goto_24
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->mNetwork:Landroid/net/Network;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->getNetworkMonitorManager(Landroid/net/Network;)Landroid/net/connectivity/android/net/NetworkMonitorManager;

    move-result-object p0

    if-nez p0, :cond_2d

    return-void

    .line 7071
    :cond_2d
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/NetworkMonitorManager;->notifyCaptivePortalAppFinished(I)Z

    return-void
.end method

.method public binderDied()V
    .registers 3

    .line 7170
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setDelegateUid(ILandroid/os/IBinder;Landroid/net/IIntResultListener;)V
    .registers 6

    .line 7142
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7143
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7144
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MAINLINE_NETWORK_STACK"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)V

    .line 7146
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;ILandroid/os/IBinder;Landroid/net/IIntResultListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
