.class public final Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;
.super Lcom/android/server/SystemService;
.source "AdServicesManagerService.java"

# interfaces
.implements Landroid/util/Dumpable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/adservices/AdServicesManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Lifecycle"
.end annotation


# instance fields
.field private final mService:Lcom/android/server/adservices/AdServicesManagerService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 195
    invoke-static {p1}, Lcom/android/adservices/shared/system/SystemContextSingleton;->set(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/server/adservices/AdServicesManagerService;

    new-instance v2, Lcom/android/server/adservices/UserInstanceManager;

    .line 198
    invoke-static {}, Lcom/android/server/adservices/data/topics/TopicsDao;->getInstance()Lcom/android/server/adservices/data/topics/TopicsDao;

    move-result-object v3

    sget-object v4, Lcom/android/server/adservices/AdServicesManagerService;->ADSERVICES_BASE_DIR:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Lcom/android/server/adservices/UserInstanceManager;-><init>(Lcom/android/server/adservices/data/topics/TopicsDao;Ljava/lang/String;)V

    invoke-direct {v1, p1, v2}, Lcom/android/server/adservices/AdServicesManagerService;-><init>(Landroid/content/Context;Lcom/android/server/adservices/UserInstanceManager;)V

    .line 194
    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;-><init>(Landroid/content/Context;Lcom/android/server/adservices/AdServicesManagerService;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/adservices/AdServicesManagerService;)V
    .registers 3

    .line 204
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 205
    iput-object p2, p0, Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;->mService:Lcom/android/server/adservices/AdServicesManagerService;

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 260
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;->mService:Lcom/android/server/adservices/AdServicesManagerService;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/adservices/AdServicesManagerService;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public getDumpableName()Ljava/lang/String;
    .registers 1

    .line 253
    const-string p0, "AdServices"

    return-object p0
.end method

.method public onStart()V
    .registers 4

    .line 211
    const-string v0, "AdServicesManagerService started!"

    invoke-static {v0}, Lcom/android/server/adservices/LogUtil;->d(Ljava/lang/String;)I

    .line 216
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;->publishBinderService()V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_8} :catch_a

    const/4 v0, 0x1

    goto :goto_17

    :catch_a
    move-exception v0

    .line 220
    const-string v1, "adservices_manager"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Failed to publish %s service; will piggyback it into SdkSandbox anyways"

    invoke-static {v0, v2, v1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v0, 0x0

    .line 232
    :goto_17
    const-class v1, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    .line 233
    invoke-static {v1}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    if-eqz v1, :cond_27

    .line 235
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;->mService:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-interface {v1, p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;->registerAdServicesManagerService(Landroid/os/IBinder;Z)V

    return-void

    .line 237
    :cond_27
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "SdkSandboxManagerLocal not found when registering AdServicesManager!"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method publishBinderService()V
    .registers 3

    .line 248
    const-string v0, "adservices_manager"

    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService$Lifecycle;->mService:Lcom/android/server/adservices/AdServicesManagerService;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method
