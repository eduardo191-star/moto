.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;
.super Landroid/content/BroadcastReceiver;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerPackageUpdateBroadcastReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method public static synthetic $r8$lambda$yXwyio1NU8p3rGWKlyUTuqIp660(Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;->lambda$onReceive$0(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V
    .registers 2

    .line 423
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 2

    .line 431
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmSdkSandboxStorageManager(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->onPackageAddedOrUpdated(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 426
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 427
    const-string v0, "android.intent.extra.UID"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 428
    new-instance v0, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {v0, p2, p1}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    .line 429
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmHandler(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/os/Handler;

    move-result-object p1

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;Lcom/android/server/sdksandbox/CallingInfo;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 435
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-gt p1, v1, :cond_2e

    .line 436
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$minvalidateCachePreW(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void

    .line 438
    :cond_2e
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$1;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$minvalidateCachePostW(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)V

    return-void
.end method
