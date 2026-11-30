.class Lcom/android/server/sdksandbox/LoadSdkSession;
.super Ljava/lang/Object;
.source "LoadSdkSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;,
        Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;
    }
.end annotation


# instance fields
.field final mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

.field private final mContext:Landroid/content/Context;

.field private final mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

.field private final mLoadCallback:Landroid/app/sdksandbox/ILoadSdkCallback;

.field private final mLoadParams:Landroid/os/Bundle;

.field private final mLock:Ljava/lang/Object;

.field private final mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

.field private final mRemoteSdkLink:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

.field private mSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

.field final mSdkName:Ljava/lang/String;

.field final mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

.field private final mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

.field private mStatus:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSdkSandboxManagerService(Lcom/android/server/sdksandbox/LoadSdkSession;)Lcom/android/server/sdksandbox/SdkSandboxManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;Ljava/lang/String;Lcom/android/server/sdksandbox/CallingInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V
    .registers 10

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 150
    iput v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mStatus:I

    const/4 v0, 0x0

    .line 155
    iput-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    .line 162
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

    .line 175
    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mContext:Landroid/content/Context;

    .line 176
    iput-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkSandboxManagerService:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 177
    iput-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    .line 178
    iput-object p4, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    .line 179
    iput-object p5, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 180
    iput-object p6, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLoadParams:Landroid/os/Bundle;

    .line 181
    iput-object p7, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLoadCallback:Landroid/app/sdksandbox/ILoadSdkCallback;

    .line 183
    invoke-direct {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->createSdkProviderInfo()Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    .line 184
    new-instance p1, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    invoke-direct {p1, p0, v0}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;-><init>(Lcom/android/server/sdksandbox/LoadSdkSession;Lcom/android/server/sdksandbox/LoadSdkSession-IA;)V

    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mRemoteSdkLink:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    return-void
.end method

.method private createSdkProviderInfo()Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;
    .registers 5

    .line 696
    new-instance v0, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;

    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 697
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;-><init>(Landroid/content/Context;I)V

    .line 698
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 700
    invoke-virtual {v1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    .line 699
    invoke-virtual {v0, v1, p0}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;->getSdkSharedLibraryInfoForSdk(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/SharedLibraryInfo;

    move-result-object p0

    .line 704
    :try_start_19
    const-string v1, "android.sdksandbox.PROPERTY_SDK_PROVIDER_CLASS_NAME"

    .line 708
    invoke-virtual {p0}, Landroid/content/pm/SharedLibraryInfo;->getDeclaringPackage()Landroid/content/pm/VersionedPackage;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/VersionedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 706
    invoke-virtual {v0, v1, v2}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;->getProperty(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/PackageManager$Property;

    move-result-object v1

    .line 709
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$Property;->getString()Ljava/lang/String;

    move-result-object v1
    :try_end_2b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_19 .. :try_end_2b} :catch_38

    const/high16 v2, 0x4400000

    .line 716
    invoke-virtual {v0, p0, v2}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;->getApplicationInfoForSharedLibrary(Landroid/content/pm/SharedLibraryInfo;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 721
    new-instance v2, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    const/4 v3, 0x0

    invoke-direct {v2, v0, p0, v1, v3}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;-><init>(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/SharedLibraryInfo;Ljava/lang/String;Lcom/android/server/sdksandbox/LoadSdkSession-IA;)V

    return-object v2

    .line 711
    :catch_38
    new-instance p0, Landroid/content/pm/PackageManager$NameNotFoundException;

    const-string v0, "android.sdksandbox.PROPERTY_SDK_PROVIDER_CLASS_NAME property"

    invoke-direct {p0, v0}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private notifyPendingRequestSurfacePackageCallbacksLocked()V
    .registers 6

    const/4 v0, 0x0

    .line 489
    :goto_1
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 490
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

    .line 491
    invoke-virtual {v1, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/sdksandbox/IRequestSurfacePackageCallback;

    .line 492
    new-instance v2, Landroid/app/sdksandbox/SandboxLatencyInfo;

    invoke-direct {v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;-><init>()V

    const/16 v3, 0x2bd

    const-string v4, "Sandbox died - could not request surface package"

    invoke-virtual {p0, v3, v4, v2, v1}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 498
    :cond_20
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

    invoke-virtual {p0}, Landroid/util/ArraySet;->clear()V

    return-void
.end method


# virtual methods
.method getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .registers 1

    .line 725
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method

.method getSandboxedSdk()Landroid/app/sdksandbox/SandboxedSdk;
    .registers 1

    .line 196
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mRemoteSdkLink:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    invoke-static {p0}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->-$$Nest$fgetmSandboxedSdk(Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;)Landroid/app/sdksandbox/SandboxedSdk;

    move-result-object p0

    return-object p0
.end method

.method getStatus()I
    .registers 2

    .line 189
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 190
    :try_start_3
    iget p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mStatus:I

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 191
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 6

    .line 308
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 310
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 311
    :try_start_c
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_56

    const/4 v1, 0x3

    .line 312
    iput v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mStatus:I

    .line 326
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_54

    .line 328
    :try_start_17
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SDK "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " failed to load (error code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    invoke-virtual {p1}, Landroid/app/sdksandbox/LoadSdkException;->getLoadSdkErrorCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "), informing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 328
    invoke-static {v0, v1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLoadCallback:Landroid/app/sdksandbox/ILoadSdkCallback;

    invoke-interface {p0, p1, p2}, Landroid/app/sdksandbox/ILoadSdkCallback;->onLoadSdkFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_4a} :catch_4b

    return-void

    :catch_4b
    move-exception p0

    .line 338
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to send onLoadSdkFailure"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catchall_54
    move-exception p0

    goto :goto_7c

    .line 318
    :cond_56
    :try_start_56
    const-string p1, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not complete load failure for "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " as its status is "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 318
    invoke-static {p1, p0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    monitor-exit v0

    return-void

    .line 326
    :goto_7c
    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_56 .. :try_end_7d} :catchall_54

    throw p0
.end method

.method handleLoadSuccess(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 5

    .line 280
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 282
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 283
    :try_start_c
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4e

    const/4 v1, 0x2

    .line 284
    iput v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mStatus:I

    .line 298
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_4c

    .line 300
    :try_start_17
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SDK "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " successfully loaded, informing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLoadCallback:Landroid/app/sdksandbox/ILoadSdkCallback;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getSandboxedSdk()Landroid/app/sdksandbox/SandboxedSdk;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Landroid/app/sdksandbox/ILoadSdkCallback;->onLoadSdkSuccess(Landroid/app/sdksandbox/SandboxedSdk;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_42} :catch_43

    return-void

    :catch_43
    move-exception p0

    .line 303
    const-string p1, "SdkSandboxManager"

    const-string v0, "Failed to send onLoadSdkSuccess"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catchall_4c
    move-exception p0

    goto :goto_74

    .line 290
    :cond_4e
    :try_start_4e
    const-string p1, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not successfully load "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " as its status is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 290
    invoke-static {p1, p0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    monitor-exit v0

    return-void

    .line 298
    :goto_74
    monitor-exit v0
    :try_end_75
    .catchall {:try_start_4e .. :try_end_75} :catchall_4c

    throw p0
.end method

.method handleSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    .registers 7

    .line 453
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 454
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p4}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 455
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_1f

    .line 456
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 458
    :try_start_12
    invoke-interface {p4, p1, p2, p3}, Landroid/app/sdksandbox/IRequestSurfacePackageCallback;->onSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 460
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to send onSurfacePackageError"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catchall_1f
    move-exception p0

    .line 455
    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method handleSurfacePackageReady(Landroid/view/SurfaceControlViewHost$SurfacePackage;ILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    .registers 8

    .line 436
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 437
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p5}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 438
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_1f

    .line 439
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCalledApp(J)V

    .line 441
    :try_start_12
    invoke-interface {p5, p1, p2, p3, p4}, Landroid/app/sdksandbox/IRequestSurfacePackageCallback;->onSurfacePackageReady(Landroid/view/SurfaceControlViewHost$SurfacePackage;ILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 444
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to send onSurfacePackageReady callback"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catchall_1f
    move-exception p0

    .line 438
    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method load(Lcom/android/sdksandbox/ISdkSandboxService;Landroid/content/pm/ApplicationInfo;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 16

    .line 207
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 208
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_114

    .line 221
    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    .line 222
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_111

    const/16 v0, 0x1f7

    const/4 v1, 0x3

    if-nez p1, :cond_41

    .line 225
    invoke-virtual {p3, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 227
    iget-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide p1

    invoke-virtual {p3, p1, p2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 228
    const-string p1, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sandbox is not available - was not able to load SDK for "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    const-string p2, "Sandbox is not available"

    invoke-direct {p1, v0, p2}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, p1, p3}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    return-void

    .line 237
    :cond_41
    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p3, v2, v3}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 239
    :try_start_4a
    const-string v2, "SdkSandboxManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Contacting sandbox service to load SDK "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 243
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    .line 244
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    .line 245
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->getSdkInfo()Landroid/content/pm/SharedLibraryInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getName()Ljava/lang/String;

    move-result-object v6

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkProviderInfo:Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;

    .line 246
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->getSdkProviderClassName()Ljava/lang/String;

    move-result-object v7

    iget-object v9, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLoadParams:Landroid/os/Bundle;

    iget-object v10, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mRemoteSdkLink:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;
    :try_end_8c
    .catch Landroid/os/DeadObjectException; {:try_start_4a .. :try_end_8c} :catch_99
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_8c} :catch_96

    move-object v3, p1

    move-object v8, p2

    move-object v11, p3

    .line 242
    :try_start_8f
    invoke-interface/range {v3 .. v11}, Lcom/android/sdksandbox/ISdkSandboxService;->loadSdk(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Landroid/os/Bundle;Lcom/android/sdksandbox/ILoadSdkInSandboxCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_92
    .catch Landroid/os/DeadObjectException; {:try_start_8f .. :try_end_92} :catch_dc
    .catch Landroid/os/RemoteException; {:try_start_8f .. :try_end_92} :catch_93

    return-void

    :catch_93
    move-exception v0

    :goto_94
    move-object p1, v0

    goto :goto_9b

    :catch_96
    move-exception v0

    move-object v11, p3

    goto :goto_94

    :catch_99
    move-object v11, p3

    goto :goto_dc

    .line 267
    :goto_9b
    const-string p2, "Failed to load sdk"

    .line 268
    const-string p3, "SdkSandboxManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 268
    invoke-static {p3, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    invoke-virtual {v11, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 273
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    const/16 p3, 0x1f4

    invoke-direct {p1, p3, p2}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, p1, v11}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    goto :goto_110

    .line 252
    :catch_dc
    :goto_dc
    invoke-virtual {v11, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 254
    const-string p1, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Failed to load SDK "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " as sandbox is dead."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    const-string p2, "Failed to load SDK as sandbox is dead"

    invoke-direct {p1, v0, p2}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, p1, v11}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    :goto_110
    return-void

    :catchall_111
    move-exception v0

    move-object p0, v0

    goto :goto_154

    .line 209
    :cond_114
    :try_start_114
    const-string p1, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Load SDK request for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ", SDK: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " had already completed, failing"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid request to load SDK "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 222
    :goto_154
    monitor-exit v1
    :try_end_155
    .catchall {:try_start_114 .. :try_end_155} :catchall_111

    throw p0
.end method

.method onSandboxDeath()V
    .registers 5

    .line 465
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 466
    :try_start_4
    iput-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    .line 469
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_21

    .line 470
    new-instance v1, Landroid/app/sdksandbox/LoadSdkException;

    const-string v2, "Could not load SDK, sandbox has died"

    const/16 v3, 0x1f7

    invoke-direct {v1, v3, v2}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    new-instance v2, Landroid/app/sdksandbox/SandboxLatencyInfo;

    invoke-direct {v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;-><init>()V

    invoke-virtual {p0, v1, v2}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleLoadFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_30

    .line 478
    :cond_21
    :goto_21
    invoke-direct {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->notifyPendingRequestSurfacePackageCallbacksLocked()V

    .line 481
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2e

    const/4 v1, 0x4

    .line 482
    iput v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mStatus:I

    .line 484
    :cond_2e
    monitor-exit v0

    return-void

    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_4 .. :try_end_31} :catchall_1f

    throw p0
.end method

.method requestSurfacePackage(Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
    .registers 16

    .line 411
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 412
    :try_start_3
    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mPendingRequestSurfacePackageCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v2, p7}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 414
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3d

    .line 415
    iget-object v2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p5, v2, v3}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    const/4 v2, 0x3

    .line 416
    invoke-virtual {p5, v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setSandboxStatus(I)V

    .line 418
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SDK "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not loaded"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2bd

    invoke-virtual {p0, v3, v2, p5, p7}, Lcom/android/server/sdksandbox/LoadSdkSession;->handleSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    .line 423
    monitor-exit v1

    return-void

    :catchall_3b
    move-exception v0

    goto :goto_4b

    .line 425
    :cond_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_3b

    .line 426
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mRemoteSdkLink:Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/sdksandbox/LoadSdkSession$RemoteSdkLink;->requestSurfacePackage(Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V

    return-void

    .line 425
    :goto_4b
    :try_start_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_3b

    throw v0
.end method

.method unload(Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/IUnloadSdkCallback;)V
    .registers 6

    .line 344
    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSystemServerCallFinished(J)V

    .line 345
    new-instance v0, Lcom/android/server/sdksandbox/LoadSdkSession$1;

    invoke-direct {v0, p0, p2}, Lcom/android/server/sdksandbox/LoadSdkSession$1;-><init>(Lcom/android/server/sdksandbox/LoadSdkSession;Landroid/app/sdksandbox/IUnloadSdkCallback;)V

    .line 360
    iget-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mLock:Ljava/lang/Object;

    monitor-enter p2

    .line 361
    :try_start_11
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/LoadSdkSession;->getStatus()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_9a

    const/4 v2, 0x2

    if-eq v1, v2, :cond_42

    .line 379
    const-string p1, "SdkSandboxManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SDK "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is not loaded for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    monitor-exit p2

    return-void

    :catchall_3f
    move-exception p0

    goto/16 :goto_c2

    :cond_42
    const/4 v1, 0x4

    .line 373
    iput v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mStatus:I

    .line 383
    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    .line 384
    monitor-exit p2
    :try_end_48
    .catchall {:try_start_11 .. :try_end_48} :catchall_3f

    if-nez v1, :cond_68

    .line 388
    const-string p1, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot unload SDK "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " - could not find sandbox service"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 393
    :cond_68
    :try_start_68
    iget-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-interface {v1, p2, v0, p1}, Lcom/android/sdksandbox/ISdkSandboxService;->unloadSdk(Ljava/lang/String;Lcom/android/sdksandbox/IUnloadSdkInSandboxCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    :try_end_6d
    .catch Landroid/os/DeadObjectException; {:try_start_68 .. :try_end_6d} :catch_77
    .catch Landroid/os/RemoteException; {:try_start_68 .. :try_end_6d} :catch_6e

    return-void

    :catch_6e
    move-exception p0

    .line 399
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to unload SDK: "

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_99

    .line 395
    :catch_77
    const-string p1, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Sdk sandbox for "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " is dead, cannot unload SDK "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_99
    return-void

    .line 364
    :cond_9a
    :try_start_9a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SDK "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mSdkName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is currently being loaded for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " - wait till onLoadSdkSuccess() to unload"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 384
    :goto_c2
    monitor-exit p2
    :try_end_c3
    .catchall {:try_start_9a .. :try_end_c3} :catchall_3f

    throw p0
.end method
