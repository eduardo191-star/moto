.class public final synthetic Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;

.field public final synthetic f$1:Lcom/android/sdksandbox/ISdkSandboxService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;Lcom/android/sdksandbox/ISdkSandboxService;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda0;->f$1:Lcom/android/sdksandbox/ISdkSandboxService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda0;->f$1:Lcom/android/sdksandbox/ISdkSandboxService;

    invoke-static {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->$r8$lambda$2hOB49KbKK1838V65iNG2zF5dMk(Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;Lcom/android/sdksandbox/ISdkSandboxService;)V

    return-void
.end method
