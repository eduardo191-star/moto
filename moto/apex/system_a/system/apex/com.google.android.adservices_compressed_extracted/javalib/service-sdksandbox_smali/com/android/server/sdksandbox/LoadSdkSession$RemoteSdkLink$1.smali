.class Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;
.super Lcom/android/sdksandbox/IRequestSurfacePackageFromSdkCallback$Stub;
.source "LoadSdkSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->requestSurfacePackage(Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

.field final synthetic val$callback:Landroid/app/sdksandbox/IRequestSurfacePackageCallback;


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    .registers 3

    .line 617
    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->this$1:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    iput-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->val$callback:Landroid/app/sdksandbox/IRequestSurfacePackageCallback;

    invoke-direct {p0}, Lcom/android/sdksandbox/IRequestSurfacePackageFromSdkCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 6

    .line 642
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->this$1:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    iget-object v0, v0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0}, Lcom/android/server/sdksandbox/LoadSdkSession;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    .line 643
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    .line 642
    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromSandbox(J)V

    .line 645
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->this$1:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    .line 646
    invoke-static {v0, p1}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->-$$Nest$mtoSdkSandboxManagerRequestSurfacePackageErrorCode(Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;I)I

    move-result p1

    .line 649
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->this$1:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    iget-object v0, v0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->val$callback:Landroid/app/sdksandbox/IRequestSurfacePackageCallback;

    invoke-virtual {v0, p1, p2, p3, p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    return-void
.end method

.method public onSurfacePackageReady(Landroid/view/SurfaceControlViewHost$SurfacePackage;ILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 12

    .line 624
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->this$1:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    iget-object v0, v0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0}, Lcom/android/server/sdksandbox/LoadSdkSession;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    .line 625
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    .line 624
    invoke-virtual {p4, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromSandbox(J)V

    .line 627
    const-string v0, "SdkSandboxManager"

    const-string v1, "onSurfacePackageReady received"

    invoke-static {v0, v1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->this$1:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    iget-object v1, v0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object v6, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;->val$callback:Landroid/app/sdksandbox/IRequestSurfacePackageCallback;

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleSurfacePackageReady(Landroid/view/SurfaceControlViewHost$SurfacePackage;ILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    return-void
.end method
