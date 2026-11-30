.class public abstract Lcom/android/server/art/Dexopter;
.super Ljava/lang/Object;
.source "Dexopter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/Dexopter$Injector;,
        Lcom/android/server/art/Dexopter$DexoptTarget;,
        Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;
    }
.end annotation


# static fields
.field private static final ART_PACKAGE_NAMES:Ljava/util/List;


# instance fields
.field protected final mCancellationSignal:Landroid/os/CancellationSignal;

.field protected final mInjector:Lcom/android/server/art/Dexopter$Injector;

.field protected final mParams:Lcom/android/server/art/model/DexoptParams;

.field protected final mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

.field protected final mPkgState:Lcom/android/server/pm/pkg/PackageState;


# direct methods
.method public static synthetic $r8$lambda$KyRWBTweS_7j8aXqNkIqkv9AJcE(Lcom/android/server/art/Dexopter;Lcom/android/server/art/model/Config$Callback;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/Dexopter;->lambda$adjustCompilerFilter$1(Lcom/android/server/art/model/Config$Callback;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qTLrfCtw2UFctDm1EmqePjDy4nU(Lcom/android/server/art/IArtdCancellationSignal;)V
    .registers 2

    .line 273
    :try_start_0
    invoke-interface {p0}, Lcom/android/server/art/IArtdCancellationSignal;->cancel()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 275
    const-string v0, "An error occurred when sending a cancellation signal"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetART_PACKAGE_NAMES()Ljava/util/List;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/Dexopter;->ART_PACKAGE_NAMES:Ljava/util/List;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 71
    const-string v0, "com.android.art"

    const-string v1, "com.google.android.go.art"

    .line 72
    const-string v2, "com.google.android.art"

    invoke-static {v2, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/Dexopter;->ART_PACKAGE_NAMES:Ljava/util/List;

    return-void
.end method

.method protected constructor <init>(Lcom/android/server/art/Dexopter$Injector;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V
    .registers 6

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 85
    iput-object p2, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 86
    iput-object p3, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    .line 87
    iput-object p4, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    .line 88
    iput-object p5, p0, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;

    return-void
.end method

.method private adjustCompilerFilter(Ljava/lang/String;Lcom/android/server/art/model/DetailedDexInfo;)Ljava/lang/String;
    .registers 6

    .line 383
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v0

    and-int/lit16 v0, v0, 0x200

    if-nez v0, :cond_60

    .line 384
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/Dexopter$Injector;->isSystemUiPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 385
    invoke-direct {p0}, Lcom/android/server/art/Dexopter;->getSystemUiCompilerFilter()Ljava/lang/String;

    move-result-object v0

    .line 386
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3f

    .line 387
    const-string v1, "the package is System UI"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3f

    .line 390
    :cond_29
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/Dexopter$Injector;->isLauncherPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 391
    const-string v0, "speed-profile"

    const-string v1, "the package is a launcher package"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 395
    :cond_3f
    :goto_3f
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 396
    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/model/Config;->getAdjustCompilerFilterCallback()Lcom/android/server/art/model/Config$Callback;

    move-result-object v0

    if-eqz v0, :cond_60

    .line 401
    invoke-virtual {v0}, Lcom/android/server/art/model/Config$Callback;->executor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/art/Dexopter;Lcom/android/server/art/model/Config$Callback;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/android/server/art/Utils;->executeAndWait(Ljava/util/concurrent/Executor;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "of AdjustCompilerFilterCallback"

    .line 400
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 418
    :cond_60
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->isVmSafeMode()Z

    move-result v0

    if-nez v0, :cond_70

    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 420
    :cond_70
    invoke-static {p1}, Ldalvik/system/DexFile;->getSafeModeCompilerFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 421
    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->isVmSafeMode()Z

    move-result v1

    if-eqz v1, :cond_7f

    const-string v1, "the package requests VM safe mode"

    goto :goto_81

    .line 422
    :cond_7f
    const-string v1, "the package is debuggable"

    .line 419
    :goto_81
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 426
    :cond_85
    invoke-interface {p2}, Lcom/android/server/art/model/DetailedDexInfo;->classLoaderContext()Ljava/lang/String;

    move-result-object p2

    const-string v0, "verify"

    if-nez p2, :cond_99

    .line 427
    invoke-static {p1}, Ldalvik/system/DexFile;->isOptimizedCompilerFilter(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_99

    .line 428
    const-string p2, "there is no valid class loader context"

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 437
    :cond_99
    iget-object p2, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->isUseEmbeddedDex()Z

    move-result p2

    if-eqz p2, :cond_ad

    invoke-static {p1}, Ldalvik/system/DexFile;->isOptimizedCompilerFilter(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_ad

    .line 438
    const-string p2, "the package requests to use embedded dex"

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 442
    :cond_ad
    iget-object p2, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result p2

    and-int/lit16 p2, p2, 0x80

    if-eqz p2, :cond_c4

    .line 443
    invoke-static {p1}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_c4

    .line 444
    const-string p2, "the user requests to ignore the profile"

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_c4
    return-object p1
.end method

.method private cleanupCurProfiles(Lcom/android/server/art/model/DetailedDexInfo;)V
    .registers 4

    .line 681
    invoke-virtual {p0, p1}, Lcom/android/server/art/Dexopter;->getCurProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/ProfilePath;

    .line 682
    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V

    goto :goto_8

    :cond_1e
    return-void
.end method

.method private commitProfileChanges(Lcom/android/server/art/ProfilePath$TmpProfilePath;)Z
    .registers 4

    .line 651
    :try_start_0
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->commitTmpProfile(Lcom/android/server/art/ProfilePath$TmpProfilePath;)V
    :try_end_9
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_9} :catch_b

    const/4 p0, 0x1

    return p0

    :catch_b
    move-exception p0

    .line 654
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to commit profile changes "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/android/server/art/ProfilePath$TmpProfilePath;->finalPath:Lcom/android/server/art/ProfilePath$WritableProfilePath;

    invoke-static {p1}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath$WritableProfilePath;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method private dexoptFile(Lcom/android/server/art/Dexopter$DexoptTarget;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/GetDexoptNeededResult;Lcom/android/server/art/OutputArtifacts$PermissionSettings;ILcom/android/server/art/DexoptOptions;Lcom/android/server/art/IArtdCancellationSignal;)Lcom/android/server/art/ArtdDexoptResult;
    .registers 21

    move-object/from16 v10, p6

    .line 579
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v1

    .line 580
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isInDalvikCache()Z

    move-result v2

    iget-object v3, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result v3

    move-object/from16 v4, p4

    .line 579
    invoke-static {v0, v1, v2, v4, v3}, Lcom/android/server/art/AidlUtils;->buildOutputArtifacts(Ljava/lang/String;Ljava/lang/String;ZLcom/android/server/art/OutputArtifacts$PermissionSettings;Z)Lcom/android/server/art/OutputArtifacts;

    move-result-object v1

    .line 583
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p3

    invoke-direct {p0, v3, v0, v2}, Lcom/android/server/art/Dexopter;->getInputVdex(Lcom/android/server/art/GetDexoptNeededResult;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/VdexPath;

    move-result-object v7

    .line 585
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dmPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object v0

    if-eqz v0, :cond_55

    sget-object v0, Lcom/android/server/art/ReasonMapping;->REASONS_FOR_INSTALL:Ljava/util/Set;

    iget-object v2, v10, Lcom/android/server/art/DexoptOptions;->compilationReason:Ljava/lang/String;

    .line 586
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v10, Lcom/android/server/art/DexoptOptions;->compilationReason:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-dm"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v10, Lcom/android/server/art/DexoptOptions;->compilationReason:Ljava/lang/String;

    .line 600
    :cond_55
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    .line 601
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/art/model/DetailedDexInfo;->classLoaderContext()Ljava/lang/String;

    move-result-object v4

    .line 602
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->compilerFilter()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dmPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object v8

    iget-object v6, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    .line 603
    invoke-virtual {v6}, Lcom/android/server/art/model/DexoptParams;->getLoggingFd()Landroid/os/ParcelFileDescriptor;

    move-result-object v12

    move-object v6, p2

    move/from16 v9, p5

    move-object/from16 v11, p7

    .line 600
    invoke-interface/range {v0 .. v12}, Lcom/android/server/art/IArtd;->dexopt(Lcom/android/server/art/OutputArtifacts;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/VdexPath;Lcom/android/server/art/DexMetadataPath;ILcom/android/server/art/DexoptOptions;Lcom/android/server/art/IArtdCancellationSignal;Landroid/os/ParcelFileDescriptor;)Lcom/android/server/art/ArtdDexoptResult;

    move-result-object v0

    .line 615
    iget-boolean v1, v0, Lcom/android/server/art/ArtdDexoptResult;->cancelled:Z

    if-nez v1, :cond_b1

    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result v1

    if-nez v1, :cond_b1

    .line 616
    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 617
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object p1

    .line 616
    invoke-static {p0, v2, p1}, Lcom/android/server/art/AidlUtils;->buildRuntimeArtifactsPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/RuntimeArtifactsPath;

    move-result-object p0

    invoke-interface {v1, p0}, Lcom/android/server/art/IArtd;->deleteRuntimeArtifacts(Lcom/android/server/art/RuntimeArtifactsPath;)J

    :cond_b1
    return-object v0
.end method

.method private getDexoptOptions(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/DexoptOptions;
    .registers 7

    .line 491
    new-instance p1, Lcom/android/server/art/DexoptOptions;

    invoke-direct {p1}, Lcom/android/server/art/DexoptOptions;-><init>()V

    .line 492
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/art/DexoptOptions;->compilationReason:Ljava/lang/String;

    .line 493
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    iput v0, p1, Lcom/android/server/art/DexoptOptions;->targetSdkVersion:I

    .line 494
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->isDebuggable()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_28

    invoke-direct {p0}, Lcom/android/server/art/Dexopter;->isAlwaysDebuggable()Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_28

    :cond_26
    move v0, v2

    goto :goto_29

    :cond_28
    :goto_28
    move v0, v1

    :goto_29
    iput-boolean v0, p1, Lcom/android/server/art/DexoptOptions;->debuggable:Z

    if-eqz p2, :cond_34

    .line 497
    invoke-direct {p0}, Lcom/android/server/art/Dexopter;->isAppImageEnabled()Z

    move-result p2

    if-eqz p2, :cond_34

    goto :goto_35

    :cond_34
    move v1, v2

    :goto_35
    iput-boolean v1, p1, Lcom/android/server/art/DexoptOptions;->generateAppImage:Z

    .line 498
    invoke-direct {p0}, Lcom/android/server/art/Dexopter;->isHiddenApiPolicyEnabled()Z

    move-result p2

    iput-boolean p2, p1, Lcom/android/server/art/DexoptOptions;->hiddenApiPolicyEnabled:Z

    .line 499
    iget-object p2, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 501
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getVersionName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    .line 502
    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/Dexopter$Injector;->getArtVersion()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p2, v0, v1, v2}, [Ljava/lang/Object;

    move-result-object p2

    .line 500
    const-string v0, "app-name:%s,app-version-name:%s,app-version-code:%d,art-version:%d"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/android/server/art/DexoptOptions;->comments:Ljava/lang/String;

    .line 504
    iget-object p2, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {p2}, Lcom/android/server/art/model/DexoptParams;->getVerboseLogTags()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_78

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getVerboseLogTags()Ljava/lang/String;

    move-result-object p0

    goto :goto_7a

    :cond_78
    const-string p0, ""

    :goto_7a
    iput-object p0, p1, Lcom/android/server/art/DexoptOptions;->verboseLogTags:Ljava/lang/String;

    return-object p1
.end method

.method private getInputVdex(Lcom/android/server/art/GetDexoptNeededResult;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/VdexPath;
    .registers 6

    .line 626
    iget-boolean p0, p1, Lcom/android/server/art/GetDexoptNeededResult;->isVdexUsable:Z

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return-object v0

    .line 629
    :cond_6
    iget p0, p1, Lcom/android/server/art/GetDexoptNeededResult;->artifactsLocation:I

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3c

    const/4 v1, 0x2

    if-eq p0, v1, :cond_32

    const/4 p2, 0x3

    if-eq p0, p2, :cond_31

    const/4 p2, 0x4

    if-eq p0, p2, :cond_31

    const/4 p2, 0x5

    if-ne p0, p2, :cond_18

    goto :goto_31

    .line 644
    :cond_18
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unknown artifacts location "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/android/server/art/GetDexoptNeededResult;->artifactsLocation:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    :goto_31
    return-object v0

    :cond_32
    const/4 p0, 0x0

    .line 634
    invoke-static {p2, p3, p0}, Lcom/android/server/art/AidlUtils;->buildArtifactsPathAsInput(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/VdexPath;->artifactsPath(Lcom/android/server/art/ArtifactsPath;)Lcom/android/server/art/VdexPath;

    move-result-object p0

    return-object p0

    .line 631
    :cond_3c
    invoke-static {p2, p3, v1}, Lcom/android/server/art/AidlUtils;->buildArtifactsPathAsInput(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/VdexPath;->artifactsPath(Lcom/android/server/art/ArtifactsPath;)Lcom/android/server/art/VdexPath;

    move-result-object p0

    return-object p0
.end method

.method private getOrInitReferenceProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/Utils$InitProfileResult;
    .registers 10

    .line 475
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v2

    .line 476
    invoke-virtual {p0, p1}, Lcom/android/server/art/Dexopter;->buildRefProfilePathAsInput(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/ProfilePath;

    move-result-object v3

    invoke-virtual {p0, p1}, Lcom/android/server/art/Dexopter;->getExternalProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;

    move-result-object v4

    const/4 v0, 0x1

    .line 477
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/Dexopter;->buildOutputProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputProfile;

    move-result-object v6

    move v5, p2

    .line 475
    invoke-static/range {v1 .. v6}, Lcom/android/server/art/Utils;->getOrInitReferenceProfile(Lcom/android/server/art/IArtd;Ljava/lang/String;Lcom/android/server/art/ProfilePath;Ljava/util/List;ZLcom/android/server/art/OutputProfile;)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object p0

    return-object p0
.end method

.method private getSystemUiCompilerFilter()Ljava/lang/String;
    .registers 4

    .line 453
    const-string p0, "dalvik.vm.systemuicompilerfilter"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 454
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-static {p0}, Lcom/android/server/art/Utils;->isValidArtServiceCompilerFilter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_2f

    .line 455
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Got invalid compiler filter \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\' for System UI"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2f
    :goto_2f
    return-object p0
.end method

.method private initReferenceProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/Utils$InitProfileResult;
    .registers 7

    .line 483
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v1

    .line 484
    invoke-virtual {p0, p1}, Lcom/android/server/art/Dexopter;->getExternalProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x1

    .line 485
    invoke-virtual {p0, p1, v3}, Lcom/android/server/art/Dexopter;->buildOutputProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    .line 483
    invoke-static {v0, v1, v2, p2, p0}, Lcom/android/server/art/Utils;->initReferenceProfile(Lcom/android/server/art/IArtd;Ljava/lang/String;Ljava/util/List;ZLcom/android/server/art/OutputProfile;)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object p0

    return-object p0
.end method

.method private isAlwaysDebuggable()Z
    .registers 2

    .line 509
    const-string p0, "dalvik.vm.always_debuggable"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private isAppImageEnabled()Z
    .registers 1

    .line 513
    const-string p0, "dalvik.vm.appimageformat"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private isHiddenApiPolicyEnabled()Z
    .registers 1

    .line 517
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getHiddenApiEnforcementPolicy()I

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$adjustCompilerFilter$1(Lcom/android/server/art/model/Config$Callback;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 402
    invoke-virtual {p1}, Lcom/android/server/art/model/Config$Callback;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ArtManagerLocal$AdjustCompilerFilterCallback;

    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    .line 403
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object p0

    .line 402
    invoke-interface {p1, v0, p2, p0}, Lcom/android/server/art/ArtManagerLocal$AdjustCompilerFilterCallback;->onAdjustCompilerFilter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mergeProfiles(Lcom/android/server/art/model/DetailedDexInfo;Lcom/android/server/art/ProfilePath;)Lcom/android/server/art/ProfilePath;
    .registers 10

    const/4 v0, 0x0

    .line 662
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/Dexopter;->buildOutputProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputProfile;

    move-result-object v4

    .line 664
    new-instance v6, Lcom/android/server/art/MergeProfileOptions;

    invoke-direct {v6}, Lcom/android/server/art/MergeProfileOptions;-><init>()V

    .line 665
    iget-object v1, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v1}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v1

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_15

    const/4 v0, 0x1

    :cond_15
    iput-boolean v0, v6, Lcom/android/server/art/MergeProfileOptions;->forceMerge:Z

    .line 668
    :try_start_17
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/android/server/art/Dexopter;->getCurProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;

    move-result-object v2

    .line 669
    invoke-interface {p1}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    move-object v3, p2

    .line 668
    invoke-interface/range {v1 .. v6}, Lcom/android/server/art/IArtd;->mergeProfiles(Ljava/util/List;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/util/List;Lcom/android/server/art/MergeProfileOptions;)Z

    move-result p0

    if-eqz p0, :cond_55

    .line 670
    iget-object p0, v4, Lcom/android/server/art/OutputProfile;->profilePath:Lcom/android/server/art/ProfilePath$TmpProfilePath;

    invoke-static {p0}, Lcom/android/server/art/ProfilePath;->tmpProfilePath(Lcom/android/server/art/ProfilePath$TmpProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object p0
    :try_end_36
    .catch Landroid/os/ServiceSpecificException; {:try_start_17 .. :try_end_36} :catch_37

    return-object p0

    :catch_37
    move-exception v0

    move-object p0, v0

    .line 673
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Failed to merge profiles "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, v4, Lcom/android/server/art/OutputProfile;->profilePath:Lcom/android/server/art/ProfilePath$TmpProfilePath;

    iget-object p2, p2, Lcom/android/server/art/ProfilePath$TmpProfilePath;->finalPath:Lcom/android/server/art/ProfilePath$WritableProfilePath;

    invoke-static {p2}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath$WritableProfilePath;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_55
    const/4 p0, 0x0

    return-object p0
.end method

.method private printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 463
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 464
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 466
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 464
    const-string p1, "Adjusting the compiler filter for \'%s\' from \'%s\' to \'%s\' because %s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    :cond_19
    return-object p2
.end method


# virtual methods
.method protected abstract buildDmPath(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/DexMetadataPath;
.end method

.method protected abstract buildOutputProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputProfile;
.end method

.method protected abstract buildRefProfilePathAsInput(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/ProfilePath;
.end method

.method public final dexopt()Ljava/util/List;
    .registers 49

    move-object/from16 v1, p0

    .line 98
    const-string v9, "Dexopt result: [packageName = %s] %s"

    const-string v0, "dalvik.vm.disable-art-service-dexopt"

    const/4 v10, 0x0

    invoke-static {v0, v10}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 99
    const-string v0, "Dexopt skipped because it\'s disabled by system property"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 100
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0

    .line 103
    :cond_15
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 105
    invoke-virtual {v1}, Lcom/android/server/art/Dexopter;->isInDalvikCache()Z

    move-result v12

    .line 107
    invoke-virtual {v1}, Lcom/android/server/art/Dexopter;->getDexInfoList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_26
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_860

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/android/server/art/model/DetailedDexInfo;

    .line 110
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 111
    iget-object v2, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 112
    invoke-virtual {v2}, Lcom/android/server/art/Dexopter$Injector;->getDexMetadataHelper()Lcom/android/server/art/DexMetadataHelper;

    move-result-object v2

    invoke-virtual {v1, v5}, Lcom/android/server/art/Dexopter;->buildDmPath(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/DexMetadataPath;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/art/DexMetadataHelper;->getDexMetadataInfo(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;

    move-result-object v4

    .line 113
    invoke-virtual {v1, v5}, Lcom/android/server/art/Dexopter;->getAllAbis(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;

    move-result-object v8

    .line 114
    new-instance v14, Lcom/android/server/art/Dex2OatStatsReporter$Session;

    iget-object v2, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    iget-object v2, v1, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    .line 115
    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptParams;->getCompilerFilter()Ljava/lang/String;

    move-result-object v6

    iget-object v2, v1, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object v7

    move-object v2, v14

    invoke-direct/range {v2 .. v8}, Lcom/android/server/art/Dex2OatStatsReporter$Session;-><init>(ILcom/android/server/art/DexMetadataHelper$DexMetadataInfo;Lcom/android/server/art/model/DetailedDexInfo;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    move-object v15, v2

    move-object/from16 v21, v4

    move-object v14, v5

    const/4 v2, 0x5

    .line 117
    :try_start_64
    invoke-virtual {v1, v14}, Lcom/android/server/art/Dexopter;->isDexoptable(Lcom/android/server/art/model/DetailedDexInfo;)Z

    move-result v4

    if-nez v4, :cond_86

    .line 118
    invoke-virtual {v15}, Lcom/android/server/art/Dex2OatStatsReporter$Session;->disable()V
    :try_end_6d
    .catch Landroid/os/RemoteException; {:try_start_64 .. :try_end_6d} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_64 .. :try_end_6d} :catch_81
    .catchall {:try_start_64 .. :try_end_6d} :catchall_7c

    .line 368
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getReporterExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v2, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;

    invoke-direct {v2, v15}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Session;)V

    :goto_78
    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_26

    :catchall_7c
    move-exception v0

    move-object v14, v15

    const/4 v3, 0x0

    goto/16 :goto_83f

    :catch_81
    move-exception v0

    move-object v14, v15

    const/4 v3, 0x0

    goto/16 :goto_837

    .line 122
    :cond_86
    :try_start_86
    invoke-virtual {v1, v14}, Lcom/android/server/art/Dexopter;->onDexoptStart(Lcom/android/server/art/model/DetailedDexInfo;)V

    .line 124
    iget-object v4, v1, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v4}, Lcom/android/server/art/model/DexoptParams;->getCompilerFilter()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v14}, Lcom/android/server/art/Dexopter;->adjustCompilerFilter(Ljava/lang/String;Lcom/android/server/art/model/DetailedDexInfo;)Ljava/lang/String;

    move-result-object v4

    .line 125
    invoke-virtual {v15, v4}, Lcom/android/server/art/Dex2OatStatsReporter$Session;->setCompilerFilter(Ljava/lang/String;)V

    .line 126
    const-string v5, "skip"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_9c
    .catch Landroid/os/RemoteException; {:try_start_86 .. :try_end_9c} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_9c} :catch_81
    .catchall {:try_start_86 .. :try_end_9c} :catchall_7c

    if-eqz v5, :cond_aa

    .line 368
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getReporterExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v2, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;

    invoke-direct {v2, v15}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Session;)V

    goto :goto_78

    .line 130
    :cond_aa
    :try_start_aa
    iget-object v5, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v5}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result v5

    if-eqz v5, :cond_c4

    invoke-virtual {v1, v14}, Lcom/android/server/art/Dexopter;->isDexFileFound(Lcom/android/server/art/model/DetailedDexInfo;)Z

    move-result v5
    :try_end_b6
    .catch Landroid/os/RemoteException; {:try_start_aa .. :try_end_b6} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_aa .. :try_end_b6} :catch_81
    .catchall {:try_start_aa .. :try_end_b6} :catchall_7c

    if-nez v5, :cond_c4

    .line 368
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getReporterExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v2, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;

    invoke-direct {v2, v15}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Session;)V

    goto :goto_78

    .line 138
    :cond_c4
    :try_start_c4
    invoke-virtual {v1, v14}, Lcom/android/server/art/Dexopter;->needsToBeShared(Lcom/android/server/art/model/DetailedDexInfo;)Z

    move-result v5

    .line 142
    invoke-static {v4}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_18d

    .line 143
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config()Lcom/android/server/art/proto/DexMetadataConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/proto/DexMetadataConfig;->getEnableEmbeddedProfile()Z

    move-result v0

    if-nez v0, :cond_fa

    .line 145
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->dmPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lcom/android/server/art/DexMetadataPath;

    .line 144
    invoke-static {v0}, Lcom/android/server/art/DexMetadataHelper;->getDmPath(Lcom/android/server/art/DexMetadataPath;)Ljava/lang/String;

    move-result-object v0

    .line 146
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Embedded profile disabled by config in the dm file "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    :cond_fa
    if-eqz v5, :cond_121

    .line 151
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config()Lcom/android/server/art/proto/DexMetadataConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/proto/DexMetadataConfig;->getEnableEmbeddedProfile()Z

    move-result v0

    .line 150
    invoke-direct {v1, v14, v0}, Lcom/android/server/art/Dexopter;->initReferenceProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Lcom/android/server/art/Utils$InitProfileResult;->profile()Lcom/android/server/art/ProfilePath;

    move-result-object v6
    :try_end_10c
    .catch Landroid/os/RemoteException; {:try_start_c4 .. :try_end_10c} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_c4 .. :try_end_10c} :catch_81
    .catchall {:try_start_c4 .. :try_end_10c} :catchall_7c

    .line 153
    :try_start_10c
    invoke-virtual {v0}, Lcom/android/server/art/Utils$InitProfileResult;->isOtherReadable()Z

    move-result v7

    .line 154
    invoke-virtual {v0}, Lcom/android/server/art/Utils$InitProfileResult;->externalProfileErrors()Ljava/util/List;

    move-result-object v0
    :try_end_114
    .catch Landroid/os/RemoteException; {:try_start_10c .. :try_end_114} :catch_11c
    .catch Ljava/lang/RuntimeException; {:try_start_10c .. :try_end_114} :catch_11c
    .catchall {:try_start_10c .. :try_end_114} :catchall_117

    :cond_114
    move/from16 v17, v10

    goto :goto_155

    :catchall_117
    move-exception v0

    move-object v3, v6

    :goto_119
    move-object v14, v15

    goto/16 :goto_83f

    :catch_11c
    move-exception v0

    move-object v3, v6

    :goto_11e
    move-object v14, v15

    goto/16 :goto_837

    .line 157
    :cond_121
    :try_start_121
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->config()Lcom/android/server/art/proto/DexMetadataConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/proto/DexMetadataConfig;->getEnableEmbeddedProfile()Z

    move-result v0

    .line 156
    invoke-direct {v1, v14, v0}, Lcom/android/server/art/Dexopter;->getOrInitReferenceProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/Utils$InitProfileResult;

    move-result-object v0

    .line 158
    invoke-virtual {v0}, Lcom/android/server/art/Utils$InitProfileResult;->profile()Lcom/android/server/art/ProfilePath;

    move-result-object v6
    :try_end_131
    .catch Landroid/os/RemoteException; {:try_start_121 .. :try_end_131} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_121 .. :try_end_131} :catch_81
    .catchall {:try_start_121 .. :try_end_131} :catchall_7c

    .line 159
    :try_start_131
    invoke-virtual {v0}, Lcom/android/server/art/Utils$InitProfileResult;->isOtherReadable()Z

    move-result v7

    .line 160
    invoke-virtual {v0}, Lcom/android/server/art/Utils$InitProfileResult;->externalProfileErrors()Ljava/util/List;

    move-result-object v0

    .line 161
    invoke-direct {v1, v14, v6}, Lcom/android/server/art/Dexopter;->mergeProfiles(Lcom/android/server/art/model/DetailedDexInfo;Lcom/android/server/art/ProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object v17

    if-eqz v17, :cond_114

    if-eqz v6, :cond_150

    .line 163
    invoke-virtual {v6}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v7

    if-ne v7, v2, :cond_150

    .line 164
    iget-object v7, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v7}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v7

    invoke-interface {v7, v6}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V

    :cond_150
    move v7, v10

    move-object/from16 v6, v17

    const/16 v17, 0x1

    :goto_155
    if-nez v6, :cond_18a

    if-eqz v5, :cond_162

    .line 177
    invoke-static {}, Lcom/android/server/art/ReasonMapping;->getCompilerFilterForShared()Ljava/lang/String;

    move-result-object v18

    :goto_15d
    move/from16 v22, v10

    move-object/from16 v2, v18

    goto :goto_165

    .line 178
    :cond_162
    const-string v18, "verify"

    goto :goto_15d

    :goto_165
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "there is no valid profile"

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_174

    .line 180
    const-string v3, " and the package needs to be shared"

    goto :goto_176

    .line 181
    :cond_174
    const-string v3, ""

    :goto_176
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 176
    invoke-direct {v1, v4, v2, v3}, Lcom/android/server/art/Dexopter;->printAdjustCompilerFilterReason(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 182
    invoke-virtual {v15, v4}, Lcom/android/server/art/Dex2OatStatsReporter$Session;->setCompilerFilter(Ljava/lang/String;)V
    :try_end_184
    .catch Landroid/os/RemoteException; {:try_start_131 .. :try_end_184} :catch_11c
    .catch Ljava/lang/RuntimeException; {:try_start_131 .. :try_end_184} :catch_11c
    .catchall {:try_start_131 .. :try_end_184} :catchall_117

    :goto_184
    move-object/from16 v37, v0

    move-object v3, v6

    move/from16 v10, v17

    goto :goto_193

    :cond_18a
    move/from16 v22, v10

    goto :goto_184

    :cond_18d
    move/from16 v22, v10

    move-object/from16 v37, v0

    const/4 v3, 0x0

    const/4 v7, 0x1

    .line 186
    :goto_193
    :try_start_193
    invoke-static {v4}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v3, :cond_19b

    const/4 v2, 0x1

    goto :goto_19d

    :cond_19b
    move/from16 v2, v22

    :goto_19d
    if-ne v0, v2, :cond_1a1

    const/4 v2, 0x1

    goto :goto_1a3

    :cond_1a1
    move/from16 v2, v22

    .line 187
    :goto_1a3
    invoke-static {v2}, Lcom/android/server/art/Utils;->check(Z)V

    if-eqz v0, :cond_1aa

    if-eqz v7, :cond_1b2

    .line 190
    :cond_1aa
    invoke-virtual {v1, v14}, Lcom/android/server/art/Dexopter;->isDexFilePublic(Lcom/android/server/art/model/DetailedDexInfo;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    const/4 v2, 0x1

    goto :goto_1b4

    :cond_1b2
    move/from16 v2, v22

    .line 191
    :goto_1b4
    invoke-static {v5, v2}, Lcom/android/server/art/Utils;->implies(ZZ)Z

    move-result v6

    invoke-static {v6}, Lcom/android/server/art/Utils;->check(Z)V

    .line 192
    invoke-virtual {v1, v14, v2}, Lcom/android/server/art/Dexopter;->getPermissionSettings(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    move-result-object v2

    .line 195
    invoke-direct {v1, v14, v0}, Lcom/android/server/art/Dexopter;->getDexoptOptions(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/DexoptOptions;

    move-result-object v7

    .line 197
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v38

    const/16 v39, 0x1

    :goto_1c9
    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7e0

    invoke-interface/range {v38 .. v38}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/android/server/art/Utils$Abi;
    :try_end_1d7
    .catch Landroid/os/RemoteException; {:try_start_193 .. :try_end_1d7} :catch_7db
    .catch Ljava/lang/RuntimeException; {:try_start_193 .. :try_end_1d7} :catch_7db
    .catchall {:try_start_193 .. :try_end_1d7} :catchall_7d6

    const/16 v27, 0xa

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    const-wide/16 v32, 0x0

    const-wide/16 v34, 0x0

    .line 207
    :try_start_1e1
    invoke-static {}, Lcom/android/server/art/Dexopter$DexoptTarget;->builder()Lcom/android/server/art/Dexopter$DexoptTarget$Builder;

    move-result-object v0

    .line 208
    invoke-virtual {v0, v14}, Lcom/android/server/art/Dexopter$DexoptTarget$Builder;->setDexInfo(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;

    move-result-object v0

    .line 209
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/android/server/art/Dexopter$DexoptTarget$Builder;->setIsa(Ljava/lang/String;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;

    move-result-object v0

    .line 210
    invoke-virtual {v0, v12}, Lcom/android/server/art/Dexopter$DexoptTarget$Builder;->setIsInDalvikCache(Z)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;

    move-result-object v0

    .line 211
    invoke-virtual {v0, v4}, Lcom/android/server/art/Dexopter$DexoptTarget$Builder;->setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;

    move-result-object v0

    .line 212
    invoke-virtual/range {v21 .. v21}, Lcom/android/server/art/DexMetadataHelper$DexMetadataInfo;->dmPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/android/server/art/Dexopter$DexoptTarget$Builder;->setDmPath(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$DexoptTarget$Builder;->build()Lcom/android/server/art/Dexopter$DexoptTarget;

    move-result-object v8
    :try_end_205
    .catch Landroid/os/ServiceSpecificException; {:try_start_1e1 .. :try_end_205} :catch_6ad
    .catchall {:try_start_1e1 .. :try_end_205} :catchall_69a

    .line 214
    :try_start_205
    invoke-static {}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->builder()Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;

    move-result-object v0

    .line 215
    invoke-virtual {v0, v10}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;->setProfileMerged(Z)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;

    move-result-object v0

    iget-object v6, v1, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    .line 216
    invoke-virtual {v6}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;->setFlags(I)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;

    move-result-object v0

    .line 217
    invoke-virtual {v0, v5}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;->setNeedsToBePublic(Z)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;

    move-result-object v0

    .line 218
    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;->build()Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;

    move-result-object v0

    .line 220
    iget-object v6, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v6}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result v6
    :try_end_225
    .catch Landroid/os/ServiceSpecificException; {:try_start_205 .. :try_end_225} :catch_688
    .catchall {:try_start_205 .. :try_end_225} :catchall_67a

    if-eqz v6, :cond_2eb

    .line 223
    :try_start_227
    invoke-virtual {v8}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v6

    invoke-interface {v6}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v6
    :try_end_22f
    .catch Landroid/os/ServiceSpecificException; {:try_start_227 .. :try_end_22f} :catch_2e7
    .catchall {:try_start_227 .. :try_end_22f} :catchall_2cf

    move-object/from16 v40, v2

    :try_start_231
    invoke-virtual {v8}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v2
    :try_end_235
    .catch Landroid/os/ServiceSpecificException; {:try_start_231 .. :try_end_235} :catch_2d3
    .catchall {:try_start_231 .. :try_end_235} :catchall_2cf

    move-object/from16 v41, v3

    .line 224
    :try_start_237
    invoke-virtual {v8}, Lcom/android/server/art/Dexopter$DexoptTarget;->isInDalvikCache()Z

    move-result v3

    .line 222
    invoke-static {v6, v2, v3}, Lcom/android/server/art/AidlUtils;->buildArtifactsPathAsInputPreReboot(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;

    move-result-object v2

    .line 225
    iget-object v3, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v3}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/android/server/art/IArtd;->getArtifactsVisibility(Lcom/android/server/art/ArtifactsPath;)I

    move-result v2
    :try_end_249
    .catch Landroid/os/ServiceSpecificException; {:try_start_237 .. :try_end_249} :catch_2b6
    .catchall {:try_start_237 .. :try_end_249} :catchall_2a4

    if-eqz v2, :cond_29e

    .line 319
    :try_start_24b
    invoke-interface/range {v37 .. v37}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_256

    const/16 v0, 0xc

    :goto_253
    move/from16 v36, v0

    goto :goto_259

    :cond_256
    const/16 v0, 0x8

    goto :goto_253

    .line 322
    :goto_259
    invoke-interface {v14}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v23

    .line 323
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v24

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v26, v4

    .line 322
    invoke-static/range {v23 .. v37}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object v0

    move/from16 v2, v27

    .line 326
    iget-object v3, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 327
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v3

    .line 326
    invoke-static {v9, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 328
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-virtual {v1, v8, v2}, Lcom/android/server/art/Dexopter;->onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V

    .line 338
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;

    const/4 v2, 0x0

    :goto_287
    invoke-virtual {v0, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V
    :try_end_28a
    .catch Landroid/os/RemoteException; {:try_start_24b .. :try_end_28a} :catch_298
    .catch Ljava/lang/RuntimeException; {:try_start_24b .. :try_end_28a} :catch_298
    .catchall {:try_start_24b .. :try_end_28a} :catchall_292

    :goto_28a
    move-object/from16 v4, v26

    move-object/from16 v2, v40

    move-object/from16 v3, v41

    goto/16 :goto_1c9

    :catchall_292
    move-exception v0

    move-object v14, v15

    :goto_294
    move-object/from16 v3, v41

    goto/16 :goto_83f

    :catch_298
    move-exception v0

    move-object v14, v15

    :goto_29a
    move-object/from16 v3, v41

    goto/16 :goto_837

    :cond_29e
    :goto_29e
    move-object/from16 v26, v4

    move/from16 v2, v27

    goto/16 :goto_2f0

    :catchall_2a4
    move-exception v0

    :goto_2a5
    move-object/from16 v26, v4

    move/from16 v2, v27

    move/from16 v24, v2

    move-object v3, v8

    move-object v5, v9

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move/from16 v23, v22

    goto/16 :goto_78e

    :catch_2b6
    move-exception v0

    move-object/from16 v26, v4

    move/from16 v2, v27

    move-object v2, v8

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move/from16 v23, v22

    :goto_2c5
    move-object/from16 v45, v40

    move-object/from16 v3, v41

    :goto_2c9
    const/4 v8, 0x5

    :goto_2ca
    move/from16 v40, v5

    move-object v5, v9

    goto/16 :goto_6c0

    :catchall_2cf
    move-exception v0

    move-object/from16 v41, v3

    goto :goto_2a5

    :catch_2d3
    move-exception v0

    :goto_2d4
    move-object/from16 v41, v3

    move-object/from16 v26, v4

    move/from16 v2, v27

    move-object v2, v8

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move/from16 v23, v22

    move-object/from16 v45, v40

    goto :goto_2c9

    :catch_2e7
    move-exception v0

    move-object/from16 v40, v2

    goto :goto_2d4

    :cond_2eb
    move-object/from16 v40, v2

    move-object/from16 v41, v3

    goto :goto_29e

    .line 242
    :goto_2f0
    :try_start_2f0
    invoke-virtual {v1, v8, v0}, Lcom/android/server/art/Dexopter;->getDexoptNeeded(Lcom/android/server/art/Dexopter$DexoptTarget;Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;)Lcom/android/server/art/GetDexoptNeededResult;

    move-result-object v4

    .line 244
    iget-boolean v0, v4, Lcom/android/server/art/GetDexoptNeededResult;->hasDexCode:Z
    :try_end_2f6
    .catch Landroid/os/ServiceSpecificException; {:try_start_2f0 .. :try_end_2f6} :catch_663
    .catchall {:try_start_2f0 .. :try_end_2f6} :catchall_653

    if-nez v0, :cond_2fb

    const/16 v23, 0x2

    goto :goto_2fd

    :cond_2fb
    move/from16 v23, v22

    .line 248
    :goto_2fd
    :try_start_2fd
    iget-boolean v0, v4, Lcom/android/server/art/GetDexoptNeededResult;->isDexoptNeeded:Z
    :try_end_2ff
    .catch Landroid/os/ServiceSpecificException; {:try_start_2fd .. :try_end_2ff} :catch_650
    .catchall {:try_start_2fd .. :try_end_2ff} :catchall_642

    if-nez v0, :cond_33b

    .line 319
    :try_start_301
    invoke-interface/range {v37 .. v37}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_309

    or-int/lit8 v23, v23, 0x4

    :cond_309
    move/from16 v36, v23

    .line 322
    invoke-interface {v14}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v23

    .line 323
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v24

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v25

    move/from16 v27, v2

    .line 322
    invoke-static/range {v23 .. v37}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object v0

    move/from16 v2, v27

    .line 326
    iget-object v3, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 327
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v3

    .line 326
    invoke-static {v9, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 328
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-virtual {v1, v8, v2}, Lcom/android/server/art/Dexopter;->onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V

    .line 338
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;
    :try_end_338
    .catch Landroid/os/RemoteException; {:try_start_301 .. :try_end_338} :catch_298
    .catch Ljava/lang/RuntimeException; {:try_start_301 .. :try_end_338} :catch_298
    .catchall {:try_start_301 .. :try_end_338} :catchall_292

    const/4 v2, 0x0

    goto/16 :goto_287

    .line 258
    :cond_33b
    :try_start_33b
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_39a

    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 259
    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getStorageManager()Landroid/os/storage/StorageManager;

    move-result-object v0

    iget-object v3, v1, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    .line 260
    invoke-interface {v3}, Lcom/android/server/pm/pkg/AndroidPackage;->getStorageUuid()Ljava/util/UUID;

    move-result-object v3

    .line 259
    invoke-virtual {v0, v3}, Landroid/os/storage/StorageManager;->getAllocatableBytes(Ljava/util/UUID;)J

    move-result-wide v24
    :try_end_355
    .catch Ljava/io/IOException; {:try_start_33b .. :try_end_355} :catch_3b7
    .catch Landroid/os/ServiceSpecificException; {:try_start_33b .. :try_end_355} :catch_3a9
    .catchall {:try_start_33b .. :try_end_355} :catchall_39c

    const-wide/16 v42, 0x0

    cmp-long v0, v24, v42

    if-gtz v0, :cond_39a

    or-int/lit8 v0, v23, 0x1

    .line 319
    :try_start_35d
    invoke-interface/range {v37 .. v37}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_365

    or-int/lit8 v0, v23, 0x5

    :cond_365
    move/from16 v36, v0

    .line 322
    invoke-interface {v14}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v23

    .line 323
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v24

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v25

    move/from16 v27, v2

    .line 322
    invoke-static/range {v23 .. v37}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object v0

    move/from16 v2, v27

    .line 326
    iget-object v3, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 327
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v3

    .line 326
    invoke-static {v9, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 328
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-virtual {v1, v8, v2}, Lcom/android/server/art/Dexopter;->onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V

    .line 338
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V
    :try_end_398
    .catch Landroid/os/RemoteException; {:try_start_35d .. :try_end_398} :catch_298
    .catch Ljava/lang/RuntimeException; {:try_start_35d .. :try_end_398} :catch_298
    .catchall {:try_start_35d .. :try_end_398} :catchall_292

    goto/16 :goto_28a

    :cond_39a
    const/4 v3, 0x0

    goto :goto_3be

    :catchall_39c
    move-exception v0

    const/4 v3, 0x0

    move/from16 v24, v2

    move-object v3, v8

    move-object v5, v9

    move-object v4, v11

    :goto_3a3
    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    goto/16 :goto_78e

    :catch_3a9
    move-exception v0

    const/4 v3, 0x0

    :goto_3ab
    move/from16 v27, v2

    move-object v2, v8

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    goto/16 :goto_2c5

    :catch_3b7
    move-exception v0

    const/4 v3, 0x0

    .line 266
    :try_start_3b9
    const-string v6, "Failed to check storage. Assuming storage not low"

    invoke-static {v6, v0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 269
    :goto_3be
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 270
    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/art/IArtd;->createCancellationSignal()Lcom/android/server/art/IArtdCancellationSignal;

    move-result-object v0

    .line 271
    iget-object v6, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;
    :try_end_3ca
    .catch Landroid/os/ServiceSpecificException; {:try_start_3b9 .. :try_end_3ca} :catch_650
    .catchall {:try_start_3b9 .. :try_end_3ca} :catchall_642

    :try_start_3ca
    new-instance v2, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/art/IArtdCancellationSignal;)V

    invoke-virtual {v6, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 279
    iget-object v2, v1, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    .line 281
    invoke-virtual {v2}, Lcom/android/server/art/model/DexoptParams;->getPriorityClass()I

    move-result v6
    :try_end_3d8
    .catch Landroid/os/ServiceSpecificException; {:try_start_3ca .. :try_end_3d8} :catch_630
    .catchall {:try_start_3ca .. :try_end_3d8} :catchall_622

    move-object/from16 v2, v40

    move/from16 v40, v5

    move-object v5, v2

    move-object v2, v8

    move/from16 v42, v10

    const/16 v27, 0xa

    move-object v8, v0

    move-object v10, v3

    move-object/from16 v3, v41

    .line 279
    :try_start_3e6
    invoke-direct/range {v1 .. v8}, Lcom/android/server/art/Dexopter;->dexoptFile(Lcom/android/server/art/Dexopter$DexoptTarget;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/GetDexoptNeededResult;Lcom/android/server/art/OutputArtifacts$PermissionSettings;ILcom/android/server/art/DexoptOptions;Lcom/android/server/art/IArtdCancellationSignal;)Lcom/android/server/art/ArtdDexoptResult;

    move-result-object v0

    .line 282
    iget-boolean v4, v0, Lcom/android/server/art/ArtdDexoptResult;->cancelled:Z
    :try_end_3ec
    .catch Landroid/os/ServiceSpecificException; {:try_start_3e6 .. :try_end_3ec} :catch_61b
    .catchall {:try_start_3e6 .. :try_end_3ec} :catchall_60e

    if-eqz v4, :cond_3f3

    const/16 v6, 0x28

    :goto_3f0
    move-object/from16 v43, v11

    goto :goto_3f6

    :cond_3f3
    const/16 v6, 0x14

    goto :goto_3f0

    .line 284
    :goto_3f6
    :try_start_3f6
    iget-wide v10, v0, Lcom/android/server/art/ArtdDexoptResult;->wallTimeMs:J
    :try_end_3f8
    .catch Landroid/os/ServiceSpecificException; {:try_start_3f6 .. :try_end_3f8} :catch_5ff
    .catchall {:try_start_3f6 .. :try_end_3f8} :catchall_5f1

    move-object/from16 v44, v9

    .line 285
    :try_start_3fa
    iget-wide v8, v0, Lcom/android/server/art/ArtdDexoptResult;->cpuTimeMs:J
    :try_end_3fc
    .catch Landroid/os/ServiceSpecificException; {:try_start_3fa .. :try_end_3fc} :catch_5e1
    .catchall {:try_start_3fa .. :try_end_3fc} :catchall_5cc

    move/from16 v16, v4

    move-object/from16 v45, v5

    .line 286
    :try_start_400
    iget-wide v4, v0, Lcom/android/server/art/ArtdDexoptResult;->sizeBytes:J
    :try_end_402
    .catch Landroid/os/ServiceSpecificException; {:try_start_400 .. :try_end_402} :catch_5bc
    .catchall {:try_start_400 .. :try_end_402} :catchall_5a5

    move-wide/from16 v29, v4

    .line 287
    :try_start_404
    iget-wide v4, v0, Lcom/android/server/art/ArtdDexoptResult;->sizeBeforeBytes:J
    :try_end_406
    .catch Landroid/os/ServiceSpecificException; {:try_start_404 .. :try_end_406} :catch_595
    .catchall {:try_start_404 .. :try_end_406} :catchall_57e

    if-eqz v16, :cond_441

    .line 288
    :try_start_408
    invoke-static {}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->cancelled()Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v0
    :try_end_40c
    .catch Landroid/os/ServiceSpecificException; {:try_start_408 .. :try_end_40c} :catch_42b
    .catchall {:try_start_408 .. :try_end_40c} :catchall_417

    :goto_40c
    move-object/from16 v16, v0

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-wide/from16 v17, v29

    goto :goto_446

    :catchall_417
    move-exception v0

    move-object/from16 v41, v3

    move-wide/from16 v34, v4

    move/from16 v24, v6

    move-wide/from16 v32, v29

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    move-object v3, v2

    move-wide/from16 v30, v8

    move-wide/from16 v28, v10

    goto/16 :goto_3a3

    :catch_42b
    move-exception v0

    move-wide/from16 v34, v4

    move/from16 v27, v6

    move-wide/from16 v32, v29

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    move-wide/from16 v30, v8

    move-wide/from16 v28, v10

    :goto_43a
    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    const/4 v8, 0x5

    goto/16 :goto_6c0

    .line 289
    :cond_441
    :try_start_441
    invoke-static/range {v22 .. v22}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->exited(I)Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v0
    :try_end_445
    .catch Landroid/os/ServiceSpecificException; {:try_start_441 .. :try_end_445} :catch_571
    .catchall {:try_start_441 .. :try_end_445} :catchall_564

    goto :goto_40c

    .line 290
    :goto_446
    :try_start_446
    invoke-virtual/range {v14 .. v20}, Lcom/android/server/art/Dex2OatStatsReporter$Session;->recordResultForAbi(Lcom/android/server/art/Utils$Abi;Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;JJ)V
    :try_end_449
    .catch Landroid/os/ServiceSpecificException; {:try_start_446 .. :try_end_449} :catch_55c
    .catchall {:try_start_446 .. :try_end_449} :catchall_553

    move-object/from16 v0, v16

    move-wide/from16 v29, v17

    const/16 v11, 0x28

    if-ne v6, v11, :cond_4f6

    .line 293
    :try_start_451
    invoke-virtual {v14, v0}, Lcom/android/server/art/Dex2OatStatsReporter$Session;->recordResultForRemainingAbis(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)V
    :try_end_454
    .catch Landroid/os/ServiceSpecificException; {:try_start_451 .. :try_end_454} :catch_4e0
    .catchall {:try_start_451 .. :try_end_454} :catchall_4c7

    .line 319
    :try_start_454
    invoke-interface/range {v37 .. v37}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_45c

    or-int/lit8 v23, v23, 0x4

    :cond_45c
    move/from16 v33, v23

    move-object/from16 v23, v26

    move-wide/from16 v25, v19

    .line 322
    invoke-interface {v10}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v20

    .line 323
    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v21

    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v22

    move-wide/from16 v31, v4

    move/from16 v24, v6

    move-wide/from16 v27, v8

    move-object/from16 v34, v37

    .line 322
    invoke-static/range {v20 .. v34}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object v0

    move/from16 v6, v24

    .line 326
    iget-object v4, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 327
    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v5, v44

    .line 326
    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    move-object/from16 v4, v43

    .line 328
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-virtual {v1, v2, v6}, Lcom/android/server/art/Dexopter;->onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V

    .line 338
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V
    :try_end_49d
    .catch Landroid/os/RemoteException; {:try_start_454 .. :try_end_49d} :catch_4c3
    .catch Ljava/lang/RuntimeException; {:try_start_454 .. :try_end_49d} :catch_4c3
    .catchall {:try_start_454 .. :try_end_49d} :catchall_4bf

    .line 368
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getReporterExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v2, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;

    invoke-direct {v2, v14}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Session;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    if-eqz v3, :cond_861

    .line 369
    invoke-virtual {v3}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v0

    const/4 v8, 0x5

    if-ne v0, v8, :cond_861

    .line 370
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V

    goto/16 :goto_861

    :catchall_4bf
    move-exception v0

    const/4 v8, 0x5

    goto/16 :goto_83f

    :catch_4c3
    move-exception v0

    const/4 v8, 0x5

    goto/16 :goto_837

    :catchall_4c7
    move-exception v0

    move-wide/from16 v31, v4

    move-wide/from16 v27, v8

    :goto_4cc
    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    move-object/from16 v41, v3

    move/from16 v24, v6

    move-wide/from16 v34, v31

    move-object v3, v2

    move-wide/from16 v32, v29

    :goto_4da
    move-wide/from16 v30, v27

    :goto_4dc
    move-wide/from16 v28, v19

    goto/16 :goto_78e

    :catch_4e0
    move-exception v0

    move-wide/from16 v31, v4

    move-wide/from16 v27, v8

    :goto_4e5
    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    move-wide/from16 v34, v31

    :goto_4ec
    move-wide/from16 v32, v29

    :goto_4ee
    move-wide/from16 v30, v27

    :goto_4f0
    move/from16 v27, v6

    move-wide/from16 v28, v19

    goto/16 :goto_6c0

    :cond_4f6
    move-wide/from16 v31, v4

    move-wide/from16 v27, v8

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    .line 319
    :try_start_4ff
    invoke-interface/range {v37 .. v37}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_507

    or-int/lit8 v23, v23, 0x4

    :cond_507
    move/from16 v36, v23

    .line 322
    invoke-interface {v10}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v23

    .line 323
    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v24

    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v25

    move-wide/from16 v34, v31

    move-wide/from16 v32, v29

    move-wide/from16 v30, v27

    move/from16 v27, v6

    move-wide/from16 v28, v19

    .line 322
    invoke-static/range {v23 .. v37}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object v0

    move/from16 v6, v27

    .line 326
    iget-object v9, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 327
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v9, v0}, [Ljava/lang/Object;

    move-result-object v9

    .line 326
    invoke-static {v5, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 328
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-virtual {v1, v2, v6}, Lcom/android/server/art/Dexopter;->onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V

    const/16 v0, 0x14

    if-eq v6, v0, :cond_542

    move/from16 v39, v22

    .line 338
    :cond_542
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V
    :try_end_548
    .catch Landroid/os/RemoteException; {:try_start_4ff .. :try_end_548} :catch_550
    .catch Ljava/lang/RuntimeException; {:try_start_4ff .. :try_end_548} :catch_550
    .catchall {:try_start_4ff .. :try_end_548} :catchall_54d

    move-object/from16 v41, v3

    const/4 v6, 0x1

    goto/16 :goto_76d

    :catchall_54d
    move-exception v0

    goto/16 :goto_83f

    :catch_550
    move-exception v0

    goto/16 :goto_837

    :catchall_553
    move-exception v0

    move-wide/from16 v31, v4

    move-wide/from16 v27, v8

    move-wide/from16 v29, v17

    goto/16 :goto_4cc

    :catch_55c
    move-exception v0

    move-wide/from16 v31, v4

    move-wide/from16 v27, v8

    move-wide/from16 v29, v17

    goto :goto_4e5

    :catchall_564
    move-exception v0

    move-wide/from16 v31, v4

    move-wide/from16 v27, v8

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    goto/16 :goto_4cc

    :catch_571
    move-exception v0

    move-wide/from16 v31, v4

    move-wide/from16 v27, v8

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    goto/16 :goto_4e5

    :catchall_57e
    move-exception v0

    move-wide/from16 v27, v8

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    move-object/from16 v41, v3

    move/from16 v24, v6

    move-wide/from16 v32, v29

    move-object v3, v2

    goto/16 :goto_4da

    :catch_595
    move-exception v0

    move-wide/from16 v27, v8

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    goto/16 :goto_4ec

    :catchall_5a5
    move-exception v0

    move-wide/from16 v27, v8

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    move-object/from16 v41, v3

    move/from16 v24, v6

    move-wide/from16 v30, v27

    move-object v3, v2

    goto/16 :goto_4dc

    :catch_5bc
    move-exception v0

    move-wide/from16 v27, v8

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    goto/16 :goto_4ee

    :catchall_5cc
    move-exception v0

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    move-object/from16 v41, v3

    move/from16 v24, v6

    move-wide/from16 v28, v19

    :goto_5de
    move-object v3, v2

    goto/16 :goto_78e

    :catch_5e1
    move-exception v0

    move-object/from16 v45, v5

    move-wide/from16 v19, v10

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    move-object/from16 v5, v44

    const/4 v8, 0x5

    goto/16 :goto_4f0

    :catchall_5f1
    move-exception v0

    move-object v5, v9

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    const/4 v8, 0x5

    move-object/from16 v41, v3

    move/from16 v24, v6

    goto :goto_5de

    :catch_5ff
    move-exception v0

    move-object/from16 v45, v5

    move-object v5, v9

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v4, v43

    const/4 v8, 0x5

    move/from16 v27, v6

    goto/16 :goto_6c0

    :catchall_60e
    move-exception v0

    move-object v5, v9

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    const/4 v8, 0x5

    move-object/from16 v41, v3

    :goto_618
    move/from16 v24, v27

    goto :goto_5de

    :catch_61b
    move-exception v0

    move-object/from16 v45, v5

    move-object v5, v9

    move-object v4, v11

    goto/16 :goto_43a

    :catchall_622
    move-exception v0

    move-object v2, v8

    move-object v5, v9

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v3, v41

    const/4 v8, 0x5

    const/16 v27, 0xa

    goto :goto_618

    :catch_630
    move-exception v0

    move-object v2, v8

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v45, v40

    move-object/from16 v3, v41

    const/4 v8, 0x5

    const/16 v27, 0xa

    goto/16 :goto_2ca

    :catchall_642
    move-exception v0

    move/from16 v27, v2

    move-object v2, v8

    move-object v5, v9

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v3, v41

    const/4 v8, 0x5

    goto :goto_618

    :catch_650
    move-exception v0

    goto/16 :goto_3ab

    :catchall_653
    move-exception v0

    move/from16 v27, v2

    move-object v2, v8

    move-object v5, v9

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v3, v41

    const/4 v8, 0x5

    :goto_660
    move/from16 v23, v22

    goto :goto_618

    :catch_663
    move-exception v0

    move/from16 v27, v2

    move-object v2, v8

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v45, v40

    move-object/from16 v3, v41

    const/4 v8, 0x5

    move/from16 v40, v5

    move-object v5, v9

    :goto_676
    move/from16 v23, v22

    goto/16 :goto_6c0

    :catchall_67a
    move-exception v0

    move-object/from16 v26, v4

    move-object v2, v8

    move-object v5, v9

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    const/4 v8, 0x5

    move-object/from16 v41, v3

    goto :goto_660

    :catch_688
    move-exception v0

    move-object/from16 v45, v2

    move-object/from16 v26, v4

    move/from16 v40, v5

    move-object v2, v8

    move-object v5, v9

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    const/4 v8, 0x5

    goto :goto_676

    :catchall_69a
    move-exception v0

    move-object/from16 v26, v4

    move-object v5, v9

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    const/4 v8, 0x5

    move-object/from16 v41, v3

    move/from16 v23, v22

    move/from16 v24, v27

    const/4 v3, 0x0

    goto/16 :goto_78e

    :catch_6ad
    move-exception v0

    move-object/from16 v45, v2

    move-object/from16 v26, v4

    move/from16 v40, v5

    move-object v5, v9

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    move-object/from16 v15, v17

    const/4 v8, 0x5

    move/from16 v23, v22

    const/4 v2, 0x0

    .line 298
    :goto_6c0
    :try_start_6c0
    const-string v6, "Failed to dexopt [packageName = %s, dexPath = %s, isa = %s, classLoaderContext = %s]"

    iget-object v9, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 300
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v10}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v8
    :try_end_6d0
    .catchall {:try_start_6c0 .. :try_end_6d0} :catchall_78a

    move-object/from16 v41, v3

    .line 301
    :try_start_6d2
    invoke-interface {v10}, Lcom/android/server/art/model/DetailedDexInfo;->classLoaderContext()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v9, v11, v8, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 298
    invoke-static {v6, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6e1
    .catchall {:try_start_6d2 .. :try_end_6e1} :catchall_71f

    const/16 v27, 0x1e

    .line 306
    :try_start_6e3
    const-string v3, "\\[status=(-?\\d+),exit_code=(-?\\d+),signal=(-?\\d+)]"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 308
    invoke-virtual {v0}, Landroid/os/ServiceSpecificException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 309
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3
    :try_end_6fa
    .catchall {:try_start_6e3 .. :try_end_6fa} :catchall_783

    if-eqz v3, :cond_725

    .line 310
    :try_start_6fc
    new-instance v3, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x2

    .line 311
    invoke-virtual {v0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v11, 0x3

    .line 312
    invoke-virtual {v0, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v3, v8, v9, v0}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;-><init>(III)V
    :try_end_71c
    .catchall {:try_start_6fc .. :try_end_71c} :catchall_71f

    :goto_71c
    move-object/from16 v16, v3

    goto :goto_72b

    :catchall_71f
    move-exception v0

    :goto_720
    move-object v3, v2

    move/from16 v24, v27

    goto/16 :goto_78e

    :cond_725
    const/4 v6, 0x1

    .line 314
    :try_start_726
    invoke-static {}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->failedToStart()Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v3

    goto :goto_71c

    :goto_72b
    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    .line 316
    invoke-virtual/range {v14 .. v20}, Lcom/android/server/art/Dex2OatStatsReporter$Session;->recordResultForAbi(Lcom/android/server/art/Utils$Abi;Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;JJ)V
    :try_end_732
    .catchall {:try_start_726 .. :try_end_732} :catchall_783

    .line 319
    :try_start_732
    invoke-interface/range {v37 .. v37}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_73a

    or-int/lit8 v23, v23, 0x4

    :cond_73a
    move/from16 v36, v23

    .line 322
    invoke-interface {v10}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v23

    .line 323
    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v24

    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v25

    .line 322
    invoke-static/range {v23 .. v37}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object v0

    move/from16 v3, v27

    .line 326
    iget-object v8, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 327
    invoke-interface {v8}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8, v0}, [Ljava/lang/Object;

    move-result-object v8

    .line 326
    invoke-static {v5, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 328
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-virtual {v1, v2, v3}, Lcom/android/server/art/Dexopter;->onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V

    .line 338
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    move/from16 v39, v22

    :goto_76d
    move-object v11, v4

    move-object v9, v5

    move-object v15, v14

    move-object/from16 v4, v26

    move/from16 v5, v40

    move-object/from16 v3, v41

    move-object/from16 v2, v45

    move-object v14, v10

    move/from16 v10, v42

    goto/16 :goto_1c9

    :catchall_77d
    move-exception v0

    goto/16 :goto_294

    :catch_780
    move-exception v0

    goto/16 :goto_29a

    :catchall_783
    move-exception v0

    move/from16 v3, v27

    move/from16 v24, v3

    goto/16 :goto_5de

    :catchall_78a
    move-exception v0

    move-object/from16 v41, v3

    goto :goto_720

    .line 319
    :goto_78e
    invoke-interface/range {v37 .. v37}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_796

    or-int/lit8 v23, v23, 0x4

    .line 322
    :cond_796
    invoke-interface {v10}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v20

    .line 323
    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->isPrimaryAbi()Z

    move-result v21

    invoke-virtual {v15}, Lcom/android/server/art/Utils$Abi;->name()Ljava/lang/String;

    move-result-object v22

    move-wide/from16 v46, v32

    move/from16 v33, v23

    move-object/from16 v23, v26

    move-wide/from16 v25, v28

    move-wide/from16 v27, v30

    move-wide/from16 v29, v46

    move-wide/from16 v31, v34

    move-object/from16 v34, v37

    .line 322
    invoke-static/range {v20 .. v34}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->create(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    move-result-object v2

    move/from16 v6, v24

    .line 326
    iget-object v7, v1, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 327
    invoke-interface {v7}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7, v2}, [Ljava/lang/Object;

    move-result-object v7

    .line 326
    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 328
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-virtual {v1, v3, v6}, Lcom/android/server/art/Dexopter;->onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V

    .line 338
    iget-object v2, v1, Lcom/android/server/art/Dexopter;->mCancellationSignal:Landroid/os/CancellationSignal;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 339
    throw v0

    :catchall_7d6
    move-exception v0

    move-object/from16 v41, v3

    goto/16 :goto_119

    :catch_7db
    move-exception v0

    move-object/from16 v41, v3

    goto/16 :goto_11e

    :cond_7e0
    move-object/from16 v41, v3

    move-object v5, v9

    move/from16 v42, v10

    move-object v4, v11

    move-object v10, v14

    move-object v14, v15

    const/4 v3, 0x0

    if-eqz v41, :cond_80f

    if-eqz v39, :cond_80f

    .line 343
    invoke-virtual/range {v41 .. v41}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v0

    const/4 v8, 0x5

    if-ne v0, v8, :cond_7ff

    .line 345
    invoke-virtual/range {v41 .. v41}, Lcom/android/server/art/ProfilePath;->getTmpProfilePath()Lcom/android/server/art/ProfilePath$TmpProfilePath;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/server/art/Dexopter;->commitProfileChanges(Lcom/android/server/art/ProfilePath$TmpProfilePath;)Z

    move-result v0
    :try_end_7fc
    .catch Landroid/os/RemoteException; {:try_start_732 .. :try_end_7fc} :catch_780
    .catch Ljava/lang/RuntimeException; {:try_start_732 .. :try_end_7fc} :catch_780
    .catchall {:try_start_732 .. :try_end_7fc} :catchall_77d

    if-eqz v0, :cond_7ff

    goto :goto_801

    :cond_7ff
    move-object/from16 v3, v41

    :goto_801
    if-eqz v42, :cond_811

    .line 351
    :try_start_803
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result v0

    if-nez v0, :cond_811

    .line 361
    invoke-direct {v1, v10}, Lcom/android/server/art/Dexopter;->cleanupCurProfiles(Lcom/android/server/art/model/DetailedDexInfo;)V
    :try_end_80e
    .catch Landroid/os/RemoteException; {:try_start_803 .. :try_end_80e} :catch_550
    .catch Ljava/lang/RuntimeException; {:try_start_803 .. :try_end_80e} :catch_550
    .catchall {:try_start_803 .. :try_end_80e} :catchall_54d

    goto :goto_811

    :cond_80f
    move-object/from16 v3, v41

    .line 368
    :cond_811
    :goto_811
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getReporterExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v2, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;

    invoke-direct {v2, v14}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Session;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    if-eqz v3, :cond_831

    .line 369
    invoke-virtual {v3}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v0

    const/4 v8, 0x5

    if-ne v0, v8, :cond_831

    .line 370
    iget-object v0, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V

    :cond_831
    move-object v11, v4

    move-object v9, v5

    move/from16 v10, v22

    goto/16 :goto_26

    .line 365
    :goto_837
    :try_start_837
    invoke-static {}, Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;->failedToStart()Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/android/server/art/Dex2OatStatsReporter$Session;->recordResultForRemainingAbis(Lcom/android/server/art/Dex2OatStatsReporter$Dex2OatResult;)V

    .line 366
    throw v0
    :try_end_83f
    .catchall {:try_start_837 .. :try_end_83f} :catchall_54d

    .line 368
    :goto_83f
    iget-object v2, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/Dexopter$Injector;->getReporterExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v4, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;

    invoke-direct {v4, v14}, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/Dex2OatStatsReporter$Session;)V

    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    if-eqz v3, :cond_85f

    .line 369
    invoke-virtual {v3}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v2

    const/4 v8, 0x5

    if-ne v2, v8, :cond_85f

    .line 370
    iget-object v1, v1, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v1

    invoke-interface {v1, v3}, Lcom/android/server/art/IArtd;->deleteProfile(Lcom/android/server/art/ProfilePath;)V

    .line 372
    :cond_85f
    throw v0

    :cond_860
    move-object v4, v11

    :cond_861
    :goto_861
    return-object v4
.end method

.method protected abstract getAllAbis(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
.end method

.method protected abstract getCurProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
.end method

.method protected abstract getDexInfoList()Ljava/util/List;
.end method

.method getDexoptNeeded(Lcom/android/server/art/Dexopter$DexoptTarget;Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;)Lcom/android/server/art/GetDexoptNeededResult;
    .registers 9

    .line 524
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/Dexopter;->getDexoptTrigger(Lcom/android/server/art/Dexopter$DexoptTarget;Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;)I

    move-result v5

    .line 531
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v0

    .line 532
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/art/model/DetailedDexInfo;->classLoaderContext()Ljava/lang/String;

    move-result-object v3

    .line 533
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->compilerFilter()Ljava/lang/String;

    move-result-object v4

    .line 531
    invoke-interface/range {v0 .. v5}, Lcom/android/server/art/IArtd;->getDexoptNeeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/art/GetDexoptNeededResult;

    move-result-object p0

    return-object p0
.end method

.method getDexoptTrigger(Lcom/android/server/art/Dexopter$DexoptTarget;Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;)I
    .registers 7

    .line 540
    invoke-virtual {p2}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->flags()I

    move-result v0

    and-int/lit8 v0, v0, 0x10

    const/16 v1, 0x1f

    if-eqz v0, :cond_b

    return v1

    .line 547
    :cond_b
    invoke-virtual {p2}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->flags()I

    move-result v0

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_15

    const/4 p0, 0x4

    return p0

    .line 553
    :cond_15
    invoke-virtual {p2}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->profileMerged()Z

    move-result v0

    if-eqz v0, :cond_1e

    const/16 v0, 0x1b

    goto :goto_20

    :cond_1e
    const/16 v0, 0x19

    .line 558
    :goto_20
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/art/model/DetailedDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isInDalvikCache()Z

    move-result p1

    .line 557
    invoke-static {v2, v3, p1}, Lcom/android/server/art/AidlUtils;->buildArtifactsPathAsInput(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;

    move-result-object p1

    .line 560
    invoke-virtual {p2}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->needsToBePublic()Z

    move-result p2

    if-eqz p2, :cond_48

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 561
    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->getArtifactsVisibility(Lcom/android/server/art/ArtifactsPath;)I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_48

    return v1

    :cond_48
    return v0
.end method

.method protected abstract getExternalProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
.end method

.method protected abstract getPermissionSettings(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;
.end method

.method protected abstract isDexFileFound(Lcom/android/server/art/model/DetailedDexInfo;)Z
.end method

.method protected abstract isDexFilePublic(Lcom/android/server/art/model/DetailedDexInfo;)Z
.end method

.method protected abstract isDexoptable(Lcom/android/server/art/model/DetailedDexInfo;)Z
.end method

.method protected abstract isInDalvikCache()Z
.end method

.method protected abstract needsToBeShared(Lcom/android/server/art/model/DetailedDexInfo;)Z
.end method

.method protected onDexoptStart(Lcom/android/server/art/model/DetailedDexInfo;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V
    .registers 3

    .line 0
    return-void
.end method
