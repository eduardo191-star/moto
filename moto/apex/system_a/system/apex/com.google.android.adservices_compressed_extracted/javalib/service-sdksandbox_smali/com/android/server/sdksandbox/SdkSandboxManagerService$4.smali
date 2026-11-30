.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$4;
.super Lcom/android/sdksandbox/IComputeSdkStorageCallback$Stub;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;->computeSdkStorage(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

.field final synthetic val$callingInfo:Lcom/android/server/sdksandbox/CallingInfo;


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 3

    .line 1791
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$4;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$4;->val$callingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {p0}, Lcom/android/sdksandbox/IComputeSdkStorageCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onStorageInfoComputed(II)V
    .registers 4

    .line 1794
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$4;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmSdkSandboxPulledAtoms(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$4;->val$callingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 1795
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result p0

    .line 1794
    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->logStorage(III)V

    return-void
.end method
