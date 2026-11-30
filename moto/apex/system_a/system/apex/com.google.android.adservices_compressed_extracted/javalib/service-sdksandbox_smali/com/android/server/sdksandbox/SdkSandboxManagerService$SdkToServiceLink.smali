.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;
.super Landroid/app/sdksandbox/ISdkToServiceCallback$Stub;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SdkToServiceLink"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method private constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V
    .registers 2

    .line 1948
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-direct {p0}, Landroid/app/sdksandbox/ISdkToServiceCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxManagerService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V

    return-void
.end method


# virtual methods
.method public getAppOwnedSdkSandboxInterfaces(Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 1963
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1964
    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1965
    invoke-static {v0}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result v0

    .line 1967
    :cond_e
    new-instance v1, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {v1, v0, p1}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    .line 1968
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mgetRegisteredAppOwnedSdkSandboxInterfacesForApp(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getSandboxedSdks(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;
    .registers 3

    .line 1990
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSandboxedSdks(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public loadSdk(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V
    .registers 13

    .line 2006
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    const/4 v2, 0x0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->loadSdk(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V

    return-void
.end method

.method public logLatenciesFromSandbox(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 2

    .line 2017
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method

.method public logSandboxActivityApiLatencyFromSandbox(III)V
    .registers 4

    .line 2023
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxActivityApiLatency(III)V

    return-void
.end method
