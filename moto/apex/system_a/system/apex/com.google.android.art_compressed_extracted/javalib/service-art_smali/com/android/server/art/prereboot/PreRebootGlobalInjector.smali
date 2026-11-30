.class public Lcom/android/server/art/prereboot/PreRebootGlobalInjector;
.super Lcom/android/server/art/GlobalInjector;
.source "PreRebootGlobalInjector.java"


# instance fields
.field private mArtModuleServiceManager:Landroid/os/ArtModuleServiceManager;

.field private mDexUseManager:Lcom/android/server/art/DexUseManagerLocal;


# direct methods
.method public static synthetic $r8$lambda$HyYRtWp7ZrmvmabTbToEGwJ9r0I(Lcom/android/server/art/IArtdCancellationSignal;)V
    .registers 2

    .line 98
    :try_start_0
    invoke-interface {p0}, Lcom/android/server/art/IArtdCancellationSignal;->cancel()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 100
    const-string v0, "An error occurred when sending a cancellation signal"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private constructor <init>(Landroid/os/ArtModuleServiceManager;)V
    .registers 2

    .line 52
    invoke-direct {p0}, Lcom/android/server/art/GlobalInjector;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->mArtModuleServiceManager:Landroid/os/ArtModuleServiceManager;

    return-void
.end method

.method private getArtdNoInit()Lcom/android/server/art/IArtd;
    .registers 2

    .line 81
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->mArtModuleServiceManager:Landroid/os/ArtModuleServiceManager;

    .line 82
    invoke-virtual {p0}, Landroid/os/ArtModuleServiceManager;->getArtdPreRebootServiceRegisterer()Landroid/os/ArtModuleServiceManager$ServiceRegisterer;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/ArtModuleServiceManager$ServiceRegisterer;->waitForService()Landroid/os/IBinder;

    move-result-object p0

    .line 81
    invoke-static {p0}, Lcom/android/server/art/IArtd$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/art/IArtd;

    move-result-object p0

    if-eqz p0, :cond_11

    return-object p0

    .line 84
    :cond_11
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to connect to artd for pre-reboot dexopt"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static init(Landroid/os/ArtModuleServiceManager;Landroid/content/Context;Landroid/os/CancellationSignal;)Z
    .registers 4

    .line 59
    new-instance v0, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;

    invoke-direct {v0, p0}, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;-><init>(Landroid/os/ArtModuleServiceManager;)V

    .line 60
    invoke-static {v0}, Lcom/android/server/art/GlobalInjector;->setInstance(Lcom/android/server/art/GlobalInjector;)V

    .line 62
    invoke-direct {v0, p2}, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->initArtd(Landroid/os/CancellationSignal;)Z

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return p0

    .line 65
    :cond_10
    new-instance p0, Lcom/android/server/art/ArtdRefCache$Pin;

    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0, p2}, Lcom/android/server/art/ArtdRefCache$Pin;-><init>(Lcom/android/server/art/ArtdRefCache;)V

    .line 66
    :try_start_1c
    invoke-static {p1}, Lcom/android/server/art/DexUseManagerLocal;->createInstance(Landroid/content/Context;)Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->mDexUseManager:Lcom/android/server/art/DexUseManagerLocal;
    :try_end_22
    .catchall {:try_start_1c .. :try_end_22} :catchall_27

    .line 67
    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V

    const/4 p0, 0x1

    return p0

    :catchall_27
    move-exception p1

    .line 65
    :try_start_28
    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw p1
.end method

.method private initArtd(Landroid/os/CancellationSignal;)Z
    .registers 5

    .line 90
    invoke-virtual {p1}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    const/4 v0, 0x0

    .line 94
    :try_start_9
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->getArtdNoInit()Lcom/android/server/art/IArtd;

    move-result-object p0

    .line 95
    invoke-interface {p0}, Lcom/android/server/art/IArtd;->createCancellationSignal()Lcom/android/server/art/IArtdCancellationSignal;

    move-result-object v1

    .line 96
    new-instance v2, Lcom/android/server/art/prereboot/PreRebootGlobalInjector$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/server/art/prereboot/PreRebootGlobalInjector$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/IArtdCancellationSignal;)V

    invoke-virtual {p1, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 103
    invoke-interface {p0, v1}, Lcom/android/server/art/IArtd;->preRebootInit(Lcom/android/server/art/IArtdCancellationSignal;)Z

    move-result p0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1d} :catch_23
    .catchall {:try_start_9 .. :try_end_1d} :catchall_21

    .line 108
    invoke-virtual {p1, v0}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    return p0

    :catchall_21
    move-exception p0

    goto :goto_2c

    :catch_23
    move-exception p0

    .line 105
    :try_start_24
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unable to initialize artd for pre-reboot dexopt"

    invoke-direct {v1, v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_21

    .line 108
    :goto_2c
    invoke-virtual {p1, v0}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 109
    throw p0
.end method


# virtual methods
.method public checkArtModuleServiceManager()V
    .registers 1

    .line 0
    return-void
.end method

.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 3

    .line 115
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->getArtdNoInit()Lcom/android/server/art/IArtd;

    move-result-object p0

    const/4 v0, 0x0

    .line 117
    :try_start_5
    invoke-interface {p0, v0}, Lcom/android/server/art/IArtd;->preRebootInit(Lcom/android/server/art/IArtdCancellationSignal;)Z
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 119
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unable to initialize artd for pre-reboot dexopt"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;
    .registers 1

    .line 133
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->mDexUseManager:Lcom/android/server/art/DexUseManagerLocal;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public getDexoptChrootSetup()Lcom/android/server/art/IDexoptChrootSetup;
    .registers 1

    .line 127
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public isPreReboot()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method
