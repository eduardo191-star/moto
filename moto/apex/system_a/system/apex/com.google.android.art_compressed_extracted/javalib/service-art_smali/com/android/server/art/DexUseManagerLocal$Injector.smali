.class public Lcom/android/server/art/DexUseManagerLocal$Injector;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1399
    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$Injector;->mContext:Landroid/content/Context;

    .line 1402
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/GlobalInjector;->checkArtModuleServiceManager()V

    .line 1403
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    return-void
.end method


# virtual methods
.method public createScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    const/4 p0, 0x1

    .line 1422
    invoke-static {p0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    return-object p0
.end method

.method public getAllPackageNames()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1433
    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object p0

    .line 1434
    :try_start_8
    new-instance v0, Ljava/util/HashSet;

    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_19

    .line 1435
    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V

    return-object v0

    :catchall_19
    move-exception v0

    if-eqz p0, :cond_24

    .line 1432
    :try_start_1c
    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_24
    :goto_24
    throw v0
.end method

.method public getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;
    .registers 1

    .line 1450
    const-class p0, Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/ArtManagerLocal;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 1

    .line 1408
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    return-object p0
.end method

.method public getCallingUid()I
    .registers 1

    .line 1459
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getCallingUserHandle()Landroid/os/UserHandle;
    .registers 1

    .line 1455
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .registers 1

    .line 1427
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$Injector;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public getCurrentTimeMillis()J
    .registers 3

    .line 1412
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFilename()Ljava/lang/String;
    .registers 1

    .line 1417
    const-string p0, "/data/system/package-dex-usage.pb"

    return-object p0
.end method

.method public getMaxSecondaryDexFilesPerOwner()I
    .registers 1

    .line 0
    const/16 p0, 0x1f4

    return p0
.end method

.method public getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 1444
    const-class p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 1445
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 1444
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method

.method public isIsolatedUid(I)Z
    .registers 2

    .line 1463
    invoke-static {p1}, Landroid/os/Process;->isIsolatedUid(I)Z

    move-result p0

    return p0
.end method

.method public isPreReboot()Z
    .registers 1

    .line 1439
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result p0

    return p0
.end method
