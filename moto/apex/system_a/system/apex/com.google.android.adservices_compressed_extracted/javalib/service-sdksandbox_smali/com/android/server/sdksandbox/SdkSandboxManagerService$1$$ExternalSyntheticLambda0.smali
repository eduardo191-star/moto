.class public final synthetic Lcom/android/server/sdksandbox/SdkSandboxManagerService$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;

.field public final synthetic f$1:Lcom/android/server/sdksandbox/CallingInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/sdksandbox/CallingInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-static {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;->$r8$lambda$yXwyio1NU8p3rGWKlyUTuqIp660(Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method
