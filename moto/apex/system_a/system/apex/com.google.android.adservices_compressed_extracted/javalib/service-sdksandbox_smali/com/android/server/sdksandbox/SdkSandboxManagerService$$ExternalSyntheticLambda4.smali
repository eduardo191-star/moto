.class public final synthetic Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

.field public final synthetic f$1:Lcom/android/server/sdksandbox/CallingInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/sdksandbox/CallingInfo;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-static {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->$r8$lambda$VpeUHjiN68bbmm4VvZ1RSPYfcPQ(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method
