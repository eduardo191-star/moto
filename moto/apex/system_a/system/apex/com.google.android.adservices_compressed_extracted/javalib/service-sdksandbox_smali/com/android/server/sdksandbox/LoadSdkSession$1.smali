.class Lcom/android/server/sdksandbox/LoadSdkSession$1;
.super Lcom/android/sdksandbox/IUnloadSdkInSandboxCallback$Stub;
.source "LoadSdkSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/LoadSdkSession;->unload(Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IUnloadSdkCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

.field final synthetic val$callback:Landroid/app/sdksandbox/IUnloadSdkCallback;


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/LoadSdkSession;Landroid/app/sdksandbox/IUnloadSdkCallback;)V
    .registers 3

    .line 346
    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession$1;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iput-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession$1;->val$callback:Landroid/app/sdksandbox/IUnloadSdkCallback;

    invoke-direct {p0}, Lcom/android/sdksandbox/IUnloadSdkInSandboxCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onUnloadSdk(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 4

    .line 349
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$1;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0}, Lcom/android/server/sdksandbox/LoadSdkSession;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    .line 350
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    .line 349
    invoke-virtual {p1, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromSandbox(J)V

    .line 352
    :try_start_d
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$1;->val$callback:Landroid/app/sdksandbox/IUnloadSdkCallback;

    invoke-interface {p0, p1}, Landroid/app/sdksandbox/IUnloadSdkCallback;->onUnloadSdk(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_13

    return-void

    .line 354
    :catch_13
    const-string p0, "SdkSandboxManager"

    const-string p1, "Could not send onUnloadSdk"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
