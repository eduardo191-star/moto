.class public Lcom/android/server/sdksandbox/SdkSandboxManagerService$Lifecycle;
.super Lcom/android/server/SystemService;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Lifecycle"
.end annotation


# instance fields
.field mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 2077
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 2078
    new-instance p1, Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Lifecycle;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    return-void
.end method


# virtual methods
.method public onStart()V
    .registers 3

    .line 2083
    const-string v0, "sdk_sandbox"

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Lifecycle;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 2085
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Lifecycle;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 2086
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    move-result-object p0

    .line 2085
    const-class v0, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    invoke-static {v0, p0}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 2

    .line 2091
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 2092
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Lifecycle;->mService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->onUserUnlocking(I)V

    return-void
.end method
