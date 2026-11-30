.class Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;
.super Lcom/android/sdksandbox/ILoadSdkInSandboxCallback$Stub;
.source "LoadSdkSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/LoadSdkSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RemoteSdkLink"
.end annotation


# instance fields
.field private mManagerToSdkCallback:Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;

.field private volatile mSandboxedSdk:Landroid/app/sdksandbox/SandboxedSdk;

.field final synthetic this$0:Lcom/android/server/sdksandbox/LoadSdkSession;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSandboxedSdk(Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;)Landroid/app/sdksandbox/SandboxedSdk;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->mSandboxedSdk:Landroid/app/sdksandbox/SandboxedSdk;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mtoSdkSandboxManagerRequestSurfacePackageErrorCode(Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->toSdkSandboxManagerRequestSurfacePackageErrorCode(I)I

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/server/sdksandbox/LoadSdkSession;)V
    .registers 2

    .line 520
    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-direct {p0}, Lcom/android/sdksandbox/ILoadSdkInSandboxCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/sdksandbox/LoadSdkSession;Lcom/android/server/sdksandbox/LoadSdkSession-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;-><init>(Lcom/android/server/sdksandbox/LoadSdkSession;)V

    return-void
.end method

.method private toSdkSandboxManagerLoadSdkErrorCode(I)I
    .registers 4

    const/4 p0, 0x1

    if-eq p1, p0, :cond_36

    const/4 p0, 0x2

    const/16 v0, 0x1f4

    if-eq p1, p0, :cond_35

    const/4 p0, 0x3

    if-eq p1, p0, :cond_32

    const/4 p0, 0x4

    if-eq p1, p0, :cond_35

    const/4 p0, 0x6

    if-eq p1, p0, :cond_35

    const/16 p0, 0x66

    if-eq p1, p0, :cond_31

    .line 590
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error code "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has no mapping to the SdkSandboxManager error codes"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SdkSandboxManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_31
    return p1

    :cond_32
    const/16 p0, 0x64

    return p0

    :cond_35
    return v0

    :cond_36
    const/16 p0, 0x65

    return p0
.end method

.method private toSdkSandboxManagerRequestSurfacePackageErrorCode(I)I
    .registers 4

    const/4 p0, 0x1

    const/16 v0, 0x2bc

    if-ne p1, p0, :cond_6

    return v0

    .line 686
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error code"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "has no mapping to the SdkSandboxManager error codes"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SdkSandboxManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private updateLoadSdkErrorCode(Landroid/app/sdksandbox/LoadSdkException;)Landroid/app/sdksandbox/LoadSdkException;
    .registers 5

    .line 568
    invoke-virtual {p1}, Landroid/app/sdksandbox/LoadSdkException;->getLoadSdkErrorCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->toSdkSandboxManagerLoadSdkErrorCode(I)I

    move-result p0

    .line 569
    new-instance v0, Landroid/app/sdksandbox/LoadSdkException;

    .line 571
    invoke-virtual {p1}, Landroid/app/sdksandbox/LoadSdkException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 572
    invoke-virtual {p1}, Landroid/app/sdksandbox/LoadSdkException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    .line 573
    invoke-virtual {p1}, Landroid/app/sdksandbox/LoadSdkException;->getExtraInformation()Landroid/os/Bundle;

    move-result-object p1

    invoke-direct {v0, p0, v1, v2, p1}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public onLoadSdkError(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 5

    .line 554
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0}, Lcom/android/server/sdksandbox/LoadSdkSession;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    .line 555
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    .line 554
    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromSandbox(J)V

    .line 557
    invoke-virtual {p1}, Landroid/app/sdksandbox/LoadSdkException;->getLoadSdkErrorCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_21

    .line 559
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0}, Lcom/android/server/sdksandbox/LoadSdkSession;->-$$Nest$fgetmSdkSandboxManagerService(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object v1, v1, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->handleFailedSandboxInitialization(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 561
    :cond_21
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    .line 562
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->updateLoadSdkErrorCode(Landroid/app/sdksandbox/LoadSdkException;)Landroid/app/sdksandbox/LoadSdkException;

    move-result-object p0

    .line 561
    invoke-virtual {v0, p0, p2}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void
.end method

.method public onLoadSdkSuccess(Landroid/app/sdksandbox/SandboxedSdk;Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 6

    .line 532
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0}, Lcom/android/server/sdksandbox/LoadSdkSession;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    .line 533
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    .line 532
    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerReceivedCallFromSandbox(J)V

    .line 535
    monitor-enter p0

    .line 538
    :try_start_e
    iput-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->mManagerToSdkCallback:Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;

    .line 541
    iget-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object p2, p2, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    invoke-virtual {p2}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->getSdkInfo()Landroid/content/pm/SharedLibraryInfo;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/sdksandbox/SandboxedSdk;->attachSharedLibraryInfo(Landroid/content/pm/SharedLibraryInfo;)V

    .line 545
    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->mSandboxedSdk:Landroid/app/sdksandbox/SandboxedSdk;

    .line 546
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_e .. :try_end_1e} :catchall_24

    .line 548
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-virtual {p0, p3}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadSuccess(Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    :catchall_24
    move-exception p1

    .line 546
    :try_start_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_24

    throw p1
.end method

.method public requestSurfacePackage(Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    .registers 17

    move-object/from16 v8, p7

    .line 607
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    invoke-static {v0}, Lcom/android/server/sdksandbox/LoadSdkSession;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p5, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 609
    :try_start_f
    monitor-enter p0
    :try_end_10
    .catch Landroid/os/DeadObjectException; {:try_start_f .. :try_end_10} :catch_4b
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_10} :catch_26

    .line 610
    :try_start_10
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->mManagerToSdkCallback:Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;

    new-instance v7, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;

    invoke-direct {v7, p0, v8}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink$1;-><init>(Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    move-object v5, p6

    invoke-interface/range {v0 .. v7}, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;->onSurfacePackageRequested(Landroid/os/IBinder;IIILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;Lcom/android/sdksandbox/IRequestSurfacePackageFromSdkCallback;)V

    .line 656
    monitor-exit p0

    return-void

    :catchall_22
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_25
    .catchall {:try_start_10 .. :try_end_25} :catchall_22

    :try_start_25
    throw p1
    :try_end_26
    .catch Landroid/os/DeadObjectException; {:try_start_25 .. :try_end_26} :catch_4b
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_26} :catch_26

    :catch_26
    move-exception v0

    move-object p1, v0

    .line 670
    const-string p2, "Failed to requestSurfacePackage"

    .line 671
    const-string p3, "SdkSandboxManager"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 672
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2bc

    invoke-virtual {p0, p2, p1, p5, v8}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    goto :goto_92

    .line 658
    :catch_4b
    const-string p1, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object p3, p3, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " requested surface package from SDK "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object p3, p3, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " but sandbox is not alive"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    iget-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "SDK "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->this$0:Lcom/android/server/sdksandbox/LoadSdkSession;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is not loaded"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p2, 0x2bd

    invoke-virtual {p1, p2, p0, p5, v8}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    :goto_92
    return-void
.end method
