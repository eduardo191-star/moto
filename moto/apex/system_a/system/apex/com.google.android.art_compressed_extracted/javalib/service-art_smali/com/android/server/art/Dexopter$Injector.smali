.class public Lcom/android/server/art/Dexopter$Injector;
.super Ljava/lang/Object;
.source "Dexopter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dexopter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# instance fields
.field private final mConfig:Lcom/android/server/art/model/Config;

.field private final mContext:Landroid/content/Context;

.field private final mReporterExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;)V
    .registers 4

    .line 814
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 815
    iput-object p1, p0, Lcom/android/server/art/Dexopter$Injector;->mContext:Landroid/content/Context;

    .line 816
    iput-object p2, p0, Lcom/android/server/art/Dexopter$Injector;->mConfig:Lcom/android/server/art/model/Config;

    .line 817
    iput-object p3, p0, Lcom/android/server/art/Dexopter$Injector;->mReporterExecutor:Ljava/util/concurrent/Executor;

    .line 820
    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getUserManager()Landroid/os/UserManager;

    .line 821
    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    .line 822
    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getStorageManager()Landroid/os/storage/StorageManager;

    .line 823
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->checkArtModuleServiceManager()V

    return-void
.end method

.method private getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 856
    const-class p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 857
    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    .line 856
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method


# virtual methods
.method public getArtVersion()J
    .registers 4

    .line 861
    invoke-direct {p0}, Lcom/android/server/art/Dexopter$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object p0

    .line 862
    :try_start_8
    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v0

    .line 863
    invoke-static {}, Lcom/android/server/art/Dexopter;->-$$Nest$sfgetART_PACKAGE_NAMES()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 864
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/PackageState;

    if-eqz v2, :cond_14

    .line 866
    invoke-static {v2}, Lcom/android/server/art/Utils;->getPackageOrThrow(Lcom/android/server/pm/pkg/PackageState;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 867
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v0
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_34

    .line 870
    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V

    return-wide v0

    :catchall_34
    move-exception v0

    goto :goto_3c

    :cond_36
    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V

    const-wide/16 v0, -0x1

    return-wide v0

    :goto_3c
    if-eqz p0, :cond_46

    .line 861
    :try_start_3e
    invoke-interface {p0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw v0
.end method

.method public getArtd()Lcom/android/server/art/IArtd;
    .registers 1

    .line 846
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    return-object p0
.end method

.method public getConfig()Lcom/android/server/art/model/Config;
    .registers 1

    .line 876
    iget-object p0, p0, Lcom/android/server/art/Dexopter$Injector;->mConfig:Lcom/android/server/art/model/Config;

    return-object p0
.end method

.method public getDexMetadataHelper()Lcom/android/server/art/DexMetadataHelper;
    .registers 1

    .line 886
    new-instance p0, Lcom/android/server/art/DexMetadataHelper;

    invoke-direct {p0}, Lcom/android/server/art/DexMetadataHelper;-><init>()V

    return-object p0
.end method

.method public getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;
    .registers 1

    .line 841
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object p0

    return-object p0
.end method

.method public getReporterExecutor()Ljava/util/concurrent/Executor;
    .registers 1

    .line 881
    iget-object p0, p0, Lcom/android/server/art/Dexopter$Injector;->mReporterExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public getStorageManager()Landroid/os/storage/StorageManager;
    .registers 2

    .line 851
    iget-object p0, p0, Lcom/android/server/art/Dexopter$Injector;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/storage/StorageManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/storage/StorageManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/os/storage/StorageManager;

    return-object p0
.end method

.method public getUserManager()Landroid/os/UserManager;
    .registers 2

    .line 836
    iget-object p0, p0, Lcom/android/server/art/Dexopter$Injector;->mContext:Landroid/content/Context;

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

    .line 831
    iget-object p0, p0, Lcom/android/server/art/Dexopter$Injector;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->isLauncherPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isPreReboot()Z
    .registers 1

    .line 890
    invoke-static {}, Lcom/android/server/art/GlobalInjector;->getInstance()Lcom/android/server/art/GlobalInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/GlobalInjector;->isPreReboot()Z

    move-result p0

    return p0
.end method

.method public isSystemUiPackage(Ljava/lang/String;)Z
    .registers 2

    .line 827
    iget-object p0, p0, Lcom/android/server/art/Dexopter$Injector;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->isSystemUiPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
