.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;
.super Ljava/lang/Object;
.source "SdkSandboxManagerService.java"

# interfaces
.implements Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;->createSdkLoadCallback(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

.field final synthetic val$loadSdkSession:Lcom/android/server/sdksandbox/LoadSdkSession;


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/LoadSdkSession;)V
    .registers 3

    .line 929
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;->val$loadSdkSession:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindingFailed(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 5

    .line 939
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSandboxLoaded(J)V

    const/4 v0, 0x4

    .line 940
    invoke-virtual {p2, v0}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 942
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;->val$loadSdkSession:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method

.method public onBindingSuccessful(Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 4

    .line 933
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$2;->val$loadSdkSession:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mloadSdkForService(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/LoadSdkSession;Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method
