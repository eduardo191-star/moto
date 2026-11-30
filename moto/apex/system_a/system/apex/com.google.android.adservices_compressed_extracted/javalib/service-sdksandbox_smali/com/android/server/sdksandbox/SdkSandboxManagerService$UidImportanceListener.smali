.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;
.super Ljava/lang/Object;
.source "SdkSandboxManagerService.java"

# interfaces
.implements Landroid/app/ActivityManager$OnUidImportanceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UidImportanceListener"
.end annotation


# instance fields
.field public isListening:Z

.field private final mImportanceCutpoint:I

.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V
    .registers 2

    .line 2229
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2227
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->isListening:Z

    .line 2230
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    if-eqz p1, :cond_13

    const/16 p1, 0x64

    .line 2233
    iput p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->mImportanceCutpoint:I

    return-void

    :cond_13
    const/16 p1, 0xc8

    .line 2237
    iput p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->mImportanceCutpoint:I

    return-void
.end method

.method private informSdksAboutAppTransition(ILcom/android/server/sdksandbox/CallingInfo;)V
    .registers 4

    .line 2293
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmServiceProvider(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->getSdkSandboxServiceForApp(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/sdksandbox/ISdkSandboxService;

    move-result-object v0

    if-nez v0, :cond_d

    return-void

    .line 2301
    :cond_d
    :try_start_d
    iget p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->mImportanceCutpoint:I

    if-gt p1, p0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    invoke-interface {v0, p0}, Lcom/android/sdksandbox/ISdkSandboxService;->notifySdkSandboxClientImportanceChange(Z)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    .line 2303
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not inform sandbox about state change of "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2308
    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2303
    const-string p1, "SdkSandboxManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private unbindSandbox(ILcom/android/server/sdksandbox/CallingInfo;)V
    .registers 4

    .line 2278
    iget v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->mImportanceCutpoint:I

    if-gt p1, v0, :cond_5

    return-void

    .line 2283
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "App with uid "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2286
    invoke-virtual {p2}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " is no longer visible, unbinding sandbox"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2283
    const-string v0, "SdkSandboxManager"

    invoke-static {v0, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2289
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmServiceProvider(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->unbindService(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method


# virtual methods
.method public onUidImportance(II)V
    .registers 7

    .line 2263
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    .line 2264
    :goto_8
    :try_start_8
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmCallingInfosWithDeathRecipients(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/util/ArrayMap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_38

    .line 2265
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmCallingInfosWithDeathRecipients(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/util/ArrayMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/CallingInfo;

    .line 2266
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v3

    if-ne v3, p1, :cond_35

    .line 2267
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result v3

    if-eqz v3, :cond_32

    .line 2268
    invoke-direct {p0, p2, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->informSdksAboutAppTransition(ILcom/android/server/sdksandbox/CallingInfo;)V

    goto :goto_35

    :catchall_30
    move-exception p0

    goto :goto_3a

    .line 2270
    :cond_32
    invoke-direct {p0, p2, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->unbindSandbox(ILcom/android/server/sdksandbox/CallingInfo;)V

    :cond_35
    :goto_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 2274
    :cond_38
    monitor-exit v0

    return-void

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_8 .. :try_end_3b} :catchall_30

    throw p0
.end method

.method public startListening()V
    .registers 4

    .line 2242
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 2243
    :try_start_7
    iget-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->isListening:Z

    if-eqz v1, :cond_f

    .line 2244
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_1f

    .line 2246
    :cond_f
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmActivityManager(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/app/ActivityManager;

    move-result-object v1

    iget v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->mImportanceCutpoint:I

    invoke-virtual {v1, p0, v2}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    const/4 v1, 0x1

    .line 2247
    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->isListening:Z

    .line 2248
    monitor-exit v0

    return-void

    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_7 .. :try_end_20} :catchall_d

    throw p0
.end method

.method public stopListening()V
    .registers 3

    .line 2252
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 2253
    :try_start_7
    iget-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->isListening:Z

    if-nez v1, :cond_f

    .line 2254
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_1d

    .line 2256
    :cond_f
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmActivityManager(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/app/ActivityManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/app/ActivityManager;->removeOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;)V

    const/4 v1, 0x0

    .line 2257
    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$UidImportanceListener;->isListening:Z

    .line 2258
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_d

    throw p0
.end method
