.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$3;
.super Landroid/app/sdksandbox/IUnloadSdkCallback$Stub;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;->unloadSdkWithClearIdentity(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V
    .registers 2

    .line 1059
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$3;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-direct {p0}, Landroid/app/sdksandbox/IUnloadSdkCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onUnloadSdk(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 4

    .line 1063
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$3;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    .line 1064
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    .line 1063
    invoke-virtual {p1, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 1065
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$3;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method
