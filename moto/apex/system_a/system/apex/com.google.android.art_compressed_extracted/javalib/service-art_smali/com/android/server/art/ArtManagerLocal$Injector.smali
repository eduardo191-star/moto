.class public Lcom/android/server/art/ArtManagerLocal$Injector;
.super Ljava/lang/Object;
.source "ArtManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

.field private mBgDexoptJob:Lcom/android/server/art/BackgroundDexoptJob;

.field private final mConfig:Lcom/android/server/art/model/Config;

.field private final mContext:Landroid/content/Context;

.field private final mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

.field private mPrDexoptJob:Lcom/android/server/art/PreRebootDexoptJob;

.field private final mReporterExecutor:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method constructor <init>()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1776
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1771
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mBgDexoptJob:Lcom/android/server/art/BackgroundDexoptJob;

    .line 1772
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPrDexoptJob:Lcom/android/server/art/PreRebootDexoptJob;

    .line 1777
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    .line 1778
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    .line 1779
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    .line 1780
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mConfig:Lcom/android/server/art/model/Config;

    .line 1781
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mReporterExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method constructor <init>(Lcom/android/server/art/ArtManagerLocal;Landroid/content/Context;)V
    .registers 10

    .line 1785
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1771
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mBgDexoptJob:Lcom/android/server/art/BackgroundDexoptJob;

    .line 1772
    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPrDexoptJob:Lcom/android/server/art/PreRebootDexoptJob;

    .line 1787
    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    .line 1788
    iput-object p2, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    .line 1789
    const-class p1, Lcom/android/server/pm/PackageManagerLocal;

    .line 1790
    invoke-static {p1}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/pm/PackageManagerLocal;

    .line 1789
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/android/server/pm/PackageManagerLocal;

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    .line 1791
    new-instance p1, Lcom/android/server/art/model/Config;

    invoke-direct {p1}, Lcom/android/server/art/model/Config;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mConfig:Lcom/android/server/art/model/Config;

    .line 1792
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x3c

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mReporterExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 1795
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowsCoreThreadTimeOut()Z

    .line 1799
    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexoptHelper()Lcom/android/server/art/DexoptHelper;

    .line 1800
    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getUserManager()Landroid/os/UserManager;

    .line 1801
    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    .line 1802
    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getStorageManager()Landroid/os/storage/StorageManager;

    .line 1803
    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getActivityManager()Landroid/app/ActivityManager;

    .line 1804
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/GlobalInjector;->checkArtModuleServiceManager()V

    .line 1810
    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_56

    .line 1811
    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;

    :cond_56
    return-void
.end method


# virtual methods
.method public createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;
    .registers 2

    .line 1836
    new-instance p0, Lcom/android/server/art/ArtdRefCache$Pin;

    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/android/server/art/ArtdRefCache$Pin;-><init>(Lcom/android/server/art/ArtdRefCache;)V

    return-object p0
.end method

.method public getActivityManager()Landroid/app/ActivityManager;
    .registers 2

    .line 1950
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/app/ActivityManager;

    return-object p0
.end method

.method public getAppHibernationManager()Landroid/apphibernation/AppHibernationManager;
    .registers 2

    .line 1862
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/apphibernation/AppHibernationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/apphibernation/AppHibernationManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/apphibernation/AppHibernationManager;

    return-object p0
.end method

.method public getArtFileManager()Lcom/android/server/art/ArtFileManager;
    .registers 2

    .line 1932
    new-instance v0, Lcom/android/server/art/ArtFileManager;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/art/ArtFileManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 1

    .line 1830
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized getBackgroundDexoptJob()Lcom/android/server/art/BackgroundDexoptJob;
    .registers 5

    monitor-enter p0

    .line 1874
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mBgDexoptJob:Lcom/android/server/art/BackgroundDexoptJob;

    if-nez v0, :cond_15

    .line 1875
    new-instance v0, Lcom/android/server/art/BackgroundDexoptJob;

    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    iget-object v3, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mConfig:Lcom/android/server/art/model/Config;

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/art/BackgroundDexoptJob;-><init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/art/model/Config;)V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mBgDexoptJob:Lcom/android/server/art/BackgroundDexoptJob;

    goto :goto_15

    :catchall_13
    move-exception v0

    goto :goto_19

    .line 1877
    :cond_15
    :goto_15
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mBgDexoptJob:Lcom/android/server/art/BackgroundDexoptJob;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_13

    monitor-exit p0

    return-object v0

    :goto_19
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_13

    throw v0
.end method

.method public getConfig()Lcom/android/server/art/model/Config;
    .registers 1

    .line 1849
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mConfig:Lcom/android/server/art/model/Config;

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .line 1818
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    return-object p0
.end method

.method public getCurrentTimeMillis()J
    .registers 3

    .line 1913
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDexMetadataHelper()Lcom/android/server/art/DexMetadataHelper;
    .registers 1

    .line 1938
    new-instance p0, Lcom/android/server/art/DexMetadataHelper;

    invoke-direct {p0}, Lcom/android/server/art/DexMetadataHelper;-><init>()V

    return-object p0
.end method

.method public getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;
    .registers 1

    .line 1898
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p0

    return-object p0
.end method

.method public getDexoptHelper()Lcom/android/server/art/DexoptHelper;
    .registers 4

    .line 1843
    new-instance v0, Lcom/android/server/art/DexoptHelper;

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/server/art/ArtManagerLocal$Injector;->getReporterExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/server/art/DexoptHelper;-><init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;)V

    return-object v0
.end method

.method public getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 1824
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method

.method public declared-synchronized getPreRebootDexoptJob()Lcom/android/server/art/PreRebootDexoptJob;
    .registers 4

    monitor-enter p0

    .line 1883
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPrDexoptJob:Lcom/android/server/art/PreRebootDexoptJob;

    if-nez v0, :cond_13

    .line 1884
    new-instance v0, Lcom/android/server/art/PreRebootDexoptJob;

    iget-object v1, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mArtManagerLocal:Lcom/android/server/art/ArtManagerLocal;

    invoke-direct {v0, v1, v2}, Lcom/android/server/art/PreRebootDexoptJob;-><init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V

    iput-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPrDexoptJob:Lcom/android/server/art/PreRebootDexoptJob;

    goto :goto_13

    :catchall_11
    move-exception v0

    goto :goto_17

    .line 1886
    :cond_13
    :goto_13
    iget-object v0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mPrDexoptJob:Lcom/android/server/art/PreRebootDexoptJob;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_11

    monitor-exit p0

    return-object v0

    :goto_17
    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_11

    throw v0
.end method

.method public getPreRebootStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;
    .registers 1

    .line 1944
    new-instance p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;-><init>()V

    return-object p0
.end method

.method public getReporterExecutor()Ljava/util/concurrent/Executor;
    .registers 1

    .line 1855
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mReporterExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object p0
.end method

.method public getStorageManager()Landroid/os/storage/StorageManager;
    .registers 2

    .line 1919
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/storage/StorageManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/storage/StorageManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/os/storage/StorageManager;

    return-object p0
.end method

.method public getTempDir()Ljava/lang/String;
    .registers 1

    .line 1926
    const-string p0, "/data/system"

    return-object p0
.end method

.method public getUserManager()Landroid/os/UserManager;
    .registers 2

    .line 1892
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/os/UserManager;

    return-object p0
.end method

.method public isLauncherPackage(Ljava/lang/String;)Z
    .registers 2

    .line 1908
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->isLauncherPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isSystemUiPackage(Ljava/lang/String;)Z
    .registers 2

    .line 1903
    iget-object p0, p0, Lcom/android/server/art/ArtManagerLocal$Injector;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->isSystemUiPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public kill(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 1955
    invoke-static {p1, p2}, Landroid/system/Os;->kill(II)V

    return-void
.end method
