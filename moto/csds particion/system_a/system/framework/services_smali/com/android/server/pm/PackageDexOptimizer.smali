.class public Lcom/android/server/pm/PackageDexOptimizer;
.super Ljava/lang/Object;
.source "PackageDexOptimizer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/PackageDexOptimizer$Injector;,
        Lcom/android/server/pm/PackageDexOptimizer$ForcedUpdatePackageDexOptimizer;,
        Lcom/android/server/pm/PackageDexOptimizer$DexOptResult;
    }
.end annotation


# static fields
.field public static final DEX_OPT_CANCELLED:I = 0x2

.field public static final DEX_OPT_FAILED:I = -0x1

.field public static final DEX_OPT_PERFORMED:I = 0x1

.field public static final DEX_OPT_SKIPPED:I = 0x0

.field static final OAT_DIR_NAME:Ljava/lang/String; = "oat"

.field private static final TAG:Ljava/lang/String; = "PackageDexOptimizer"

.field private static final WAKELOCK_TIMEOUT_MS:J = 0xea600L

.field private static final sRandom:Ljava/util/Random;


# instance fields
.field private final mArtStatsLogger:Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;

.field private final mContext:Landroid/content/Context;

.field private final mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mInstallLock"
        }
    .end annotation
.end field

.field private final mInjector:Lcom/android/server/pm/PackageDexOptimizer$Injector;

.field private final mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

.field private final mInstaller:Lcom/android/server/pm/Installer;

.field private volatile mSystemReady:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 144
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/android/server/pm/PackageDexOptimizer;->sRandom:Ljava/util/Random;

    return-void
.end method

.method constructor <init>(Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Landroid/content/Context;Ljava/lang/String;)V
    .registers 11
    .param p1, "installer"    # Lcom/android/server/pm/Installer;
    .param p2, "installLock"    # Lcom/android/server/pm/PackageManagerTracedLock;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "wakeLockTag"    # Ljava/lang/String;

    .line 148
    new-instance v1, Lcom/android/server/pm/PackageDexOptimizer$1;

    invoke-direct {v1}, Lcom/android/server/pm/PackageDexOptimizer$1;-><init>()V

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/PackageDexOptimizer;-><init>(Lcom/android/server/pm/PackageDexOptimizer$Injector;Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Landroid/content/Context;Ljava/lang/String;)V

    .line 159
    return-void
.end method

.method constructor <init>(Lcom/android/server/pm/PackageDexOptimizer$Injector;Lcom/android/server/pm/Installer;Lcom/android/server/pm/PackageManagerTracedLock;Landroid/content/Context;Ljava/lang/String;)V
    .registers 8
    .param p1, "injector"    # Lcom/android/server/pm/PackageDexOptimizer$Injector;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "installer"    # Lcom/android/server/pm/Installer;
    .param p3, "installLock"    # Lcom/android/server/pm/PackageManagerTracedLock;
    .param p4, "context"    # Landroid/content/Context;
    .param p5, "wakeLockTag"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    new-instance v0, Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;

    invoke-direct {v0}, Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mArtStatsLogger:Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;

    .line 173
    iput-object p4, p0, Lcom/android/server/pm/PackageDexOptimizer;->mContext:Landroid/content/Context;

    .line 174
    iput-object p2, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInstaller:Lcom/android/server/pm/Installer;

    .line 175
    iput-object p3, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 177
    invoke-interface {p1, p4}, Lcom/android/server/pm/PackageDexOptimizer$Injector;->getPowerManager(Landroid/content/Context;)Landroid/os/PowerManager;

    move-result-object v0

    .line 178
    .local v0, "powerManager":Landroid/os/PowerManager;
    const/4 v1, 0x1

    invoke-virtual {v0, v1, p5}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 179
    iput-object p1, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInjector:Lcom/android/server/pm/PackageDexOptimizer$Injector;

    .line 180
    return-void
.end method

.method protected constructor <init>(Lcom/android/server/pm/PackageDexOptimizer;)V
    .registers 3
    .param p1, "from"    # Lcom/android/server/pm/PackageDexOptimizer;

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    new-instance v0, Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;

    invoke-direct {v0}, Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mArtStatsLogger:Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;

    .line 162
    iget-object v0, p1, Lcom/android/server/pm/PackageDexOptimizer;->mContext:Landroid/content/Context;

    iput-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mContext:Landroid/content/Context;

    .line 163
    iget-object v0, p1, Lcom/android/server/pm/PackageDexOptimizer;->mInstaller:Lcom/android/server/pm/Installer;

    iput-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInstaller:Lcom/android/server/pm/Installer;

    .line 164
    iget-object v0, p1, Lcom/android/server/pm/PackageDexOptimizer;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    iput-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    .line 165
    iget-object v0, p1, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    iput-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 166
    iget-boolean v0, p1, Lcom/android/server/pm/PackageDexOptimizer;->mSystemReady:Z

    iput-boolean v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mSystemReady:Z

    .line 167
    iget-object v0, p1, Lcom/android/server/pm/PackageDexOptimizer;->mInjector:Lcom/android/server/pm/PackageDexOptimizer$Injector;

    iput-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInjector:Lcom/android/server/pm/PackageDexOptimizer$Injector;

    .line 168
    return-void
.end method

.method private acquireWakeLockLI(I)J
    .registers 5
    .param p1, "uid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mInstallLock"
        }
    .end annotation

    .line 533
    iget-boolean v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mSystemReady:Z

    if-nez v0, :cond_7

    .line 534
    const-wide/16 v0, -0x1

    return-wide v0

    .line 536
    :cond_7
    iget-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    new-instance v1, Landroid/os/WorkSource;

    invoke-direct {v1, p1}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setWorkSource(Landroid/os/WorkSource;)V

    .line 537
    iget-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0xea600

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 538
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method private analyseProfiles(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/lang/String;Ljava/lang/String;)I
    .registers 6
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "uid"    # I
    .param p3, "profileName"    # Ljava/lang/String;
    .param p4, "compilerFilter"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;
        }
    .end annotation

    .line 795
    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0
.end method

.method private compilerFilterDependsOnProfiles(Ljava/lang/String;)Z
    .registers 3
    .param p1, "compilerFilter"    # Ljava/lang/String;

    .line 775
    const-string v0, "-profile"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private dexOptPath(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILcom/android/server/pm/CompilerStats$PackageStats;ZLjava/lang/String;Ljava/lang/String;I)I
    .registers 45
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "isa"    # Ljava/lang/String;
    .param p5, "compilerFilter"    # Ljava/lang/String;
    .param p6, "profileAnalysisResult"    # I
    .param p7, "classLoaderContext"    # Ljava/lang/String;
    .param p8, "dexoptFlags"    # I
    .param p9, "uid"    # I
    .param p10, "packageStats"    # Lcom/android/server/pm/CompilerStats$PackageStats;
    .param p11, "downgrade"    # Z
    .param p12, "profileName"    # Ljava/lang/String;
    .param p13, "dexMetadataPath"    # Ljava/lang/String;
    .param p14, "compilationReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mInstallLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;
        }
    .end annotation

    .line 475
    move-object/from16 v11, p0

    move-object/from16 v15, p3

    move-object/from16 v14, p10

    move-object/from16 v13, p1

    move-object/from16 v12, p2

    invoke-direct {v11, v12, v13}, Lcom/android/server/pm/PackageDexOptimizer;->getPackageOatDirIfSupported(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v10

    .line 477
    .local v10, "oatDir":Ljava/lang/String;
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v1, p0

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p7

    move/from16 v7, p6

    move/from16 v8, p11

    move/from16 v9, p8

    move-object/from16 v29, v10

    .end local v10    # "oatDir":Ljava/lang/String;
    .local v29, "oatDir":Ljava/lang/String;
    invoke-direct/range {v1 .. v10}, Lcom/android/server/pm/PackageDexOptimizer;->getDexoptNeeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;)I

    move-result v1

    .line 479
    .local v1, "dexoptNeeded":I
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_30

    .line 480
    return v2

    .line 483
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Running dexopt (dexoptNeeded="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") on: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " pkg="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " isa="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, p4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " dexoptFlags="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    move/from16 v4, p8

    invoke-direct {v11, v4}, Lcom/android/server/pm/PackageDexOptimizer;->printDexoptFlags(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " targetFilter="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " oatDir="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v29

    .end local v29    # "oatDir":Ljava/lang/String;
    .local v6, "oatDir":Ljava/lang/String;
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " classLoaderContext="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 483
    const-string v8, "PackageDexOptimizer"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    :try_start_90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 495
    .local v9, "startTime":J
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageState;->getSeInfo()Ljava/lang/String;

    move-result-object v23

    .line 496
    .local v23, "seInfo":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/PackageDexOptimizer;->getInstallerLI()Lcom/android/server/pm/Installer;

    move-result-object v0

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v16

    .line 497
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v21

    .line 499
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v25

    const/16 v29, 0x1

    if-eqz p13, :cond_ae

    move/from16 v2, v29

    .line 500
    :cond_ae
    move/from16 v3, p14

    invoke-direct {v11, v3, v2}, Lcom/android/server/pm/PackageDexOptimizer;->getAugmentedReasonName(IZ)Ljava/lang/String;

    move-result-object v28
    :try_end_b4
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_90 .. :try_end_b4} :catch_f8

    .line 496
    const/16 v24, 0x0

    move-object v12, v0

    move-object/from16 v13, p3

    move-object v2, v14

    move/from16 v14, p9

    move-object v3, v15

    move-object/from16 v15, v16

    move-object/from16 v16, p4

    move/from16 v17, v1

    move-object/from16 v18, v6

    move/from16 v19, p8

    move-object/from16 v20, p5

    move-object/from16 v22, p7

    move-object/from16 v26, p12

    move-object/from16 v27, p13

    :try_start_cf
    invoke-virtual/range {v12 .. v28}, Lcom/android/server/pm/Installer;->dexopt(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 501
    .local v0, "completed":Z
    if-nez v0, :cond_d7

    .line 502
    const/4 v8, 0x2

    return v8

    .line 504
    :cond_d7
    if-eqz v2, :cond_e7

    .line 505
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 506
    .local v12, "endTime":J
    sub-long v14, v12, v9

    long-to-int v14, v14

    int-to-long v14, v14

    invoke-virtual {v2, v3, v14, v15}, Lcom/android/server/pm/CompilerStats$PackageStats;->setCompileTime(Ljava/lang/String;J)V

    goto :goto_e7

    .line 516
    .end local v0    # "completed":Z
    .end local v9    # "startTime":J
    .end local v12    # "endTime":J
    .end local v23    # "seInfo":Ljava/lang/String;
    :catch_e5
    move-exception v0

    goto :goto_fb

    .line 508
    .restart local v0    # "completed":Z
    .restart local v9    # "startTime":J
    .restart local v23    # "seInfo":Ljava/lang/String;
    :cond_e7
    :goto_e7
    if-eqz v6, :cond_f7

    .line 512
    iget-object v12, v11, Lcom/android/server/pm/PackageDexOptimizer;->mContext:Landroid/content/Context;

    invoke-virtual {v12}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v12

    .line 513
    .local v12, "resolver":Landroid/content/ContentResolver;
    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v12, v13}, Lcom/android/internal/content/F2fsUtils;->releaseCompressedBlocks(Landroid/content/ContentResolver;Ljava/io/File;)V
    :try_end_f7
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_cf .. :try_end_f7} :catch_e5

    .line 515
    .end local v12    # "resolver":Landroid/content/ContentResolver;
    :cond_f7
    return v29

    .line 516
    .end local v0    # "completed":Z
    .end local v9    # "startTime":J
    .end local v23    # "seInfo":Ljava/lang/String;
    :catch_f8
    move-exception v0

    move-object v2, v14

    move-object v3, v15

    :goto_fb
    nop

    .line 517
    .local v0, "e":Lcom/android/server/pm/Installer$InstallerException;
    const-string v9, "Failed to dexopt"

    invoke-static {v8, v9, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 518
    const/4 v8, -0x1

    return v8
.end method

.method private getAugmentedReasonName(IZ)Ljava/lang/String;
    .registers 6
    .param p1, "compilationReason"    # I
    .param p2, "useDexMetadata"    # Z

    .line 523
    if-eqz p2, :cond_5

    .line 524
    const-string v0, "-dm"

    goto :goto_7

    :cond_5
    const-string v0, ""

    .line 525
    .local v0, "annotation":Ljava/lang/String;
    :goto_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/android/server/pm/PackageManagerServiceCompilerMapping;->getReasonName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getDexFlags(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Lcom/android/server/pm/dex/DexoptOptions;)I
    .registers 13
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "compilerFilter"    # Ljava/lang/String;
    .param p3, "options"    # Lcom/android/server/pm/dex/DexoptOptions;

    .line 652
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    :goto_7
    move v2, v0

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_7

    .line 653
    :goto_b
    invoke-virtual {p1}, Landroid/content/pm/ApplicationInfo;->getHiddenApiEnforcementPolicy()I

    move-result v3

    iget-object v4, p1, Landroid/content/pm/ApplicationInfo;->splitDependencies:Landroid/util/SparseArray;

    .line 654
    invoke-virtual {p1}, Landroid/content/pm/ApplicationInfo;->requestsIsolatedSplitLoading()Z

    move-result v5

    .line 652
    const/4 v7, 0x0

    move-object v1, p0

    move-object v6, p2

    move-object v8, p3

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/PackageDexOptimizer;->getDexFlags(ZILandroid/util/SparseArray;ZLjava/lang/String;ZLcom/android/server/pm/dex/DexoptOptions;)I

    move-result v0

    return v0
.end method

.method private getDexFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;ZLcom/android/server/pm/dex/DexoptOptions;)I
    .registers 14
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "compilerFilter"    # Ljava/lang/String;
    .param p4, "useCloudProfile"    # Z
    .param p5, "options"    # Lcom/android/server/pm/dex/DexoptOptions;

    .line 660
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isDebuggable()Z

    move-result v1

    .line 661
    invoke-static {p1, p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getHiddenApiEnforcementPolicy(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)I

    move-result v2

    .line 662
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitDependencies()Landroid/util/SparseArray;

    move-result-object v3

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isIsolatedSplitLoading()Z

    move-result v4

    .line 660
    move-object v0, p0

    move-object v5, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/server/pm/PackageDexOptimizer;->getDexFlags(ZILandroid/util/SparseArray;ZLjava/lang/String;ZLcom/android/server/pm/dex/DexoptOptions;)I

    move-result v0

    return v0
.end method

.method private getDexFlags(ZILandroid/util/SparseArray;ZLjava/lang/String;ZLcom/android/server/pm/dex/DexoptOptions;)I
    .registers 18
    .param p1, "debuggable"    # Z
    .param p2, "hiddenApiEnforcementPolicy"    # I
    .param p4, "requestsIsolatedSplitLoading"    # Z
    .param p5, "compilerFilter"    # Ljava/lang/String;
    .param p6, "useCloudProfile"    # Z
    .param p7, "options"    # Lcom/android/server/pm/dex/DexoptOptions;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Landroid/util/SparseArray<",
            "[I>;Z",
            "Ljava/lang/String;",
            "Z",
            "Lcom/android/server/pm/dex/DexoptOptions;",
            ")I"
        }
    .end annotation

    .line 678
    .local p3, "splitDependencies":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    invoke-static {p5}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result v0

    .line 679
    .local v0, "isProfileGuidedFilter":Z
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    invoke-virtual/range {p7 .. p7}, Lcom/android/server/pm/dex/DexoptOptions;->isDexoptInstallWithDexMetadata()Z

    move-result v3

    if-nez v3, :cond_10

    if-eqz p6, :cond_11

    :cond_10
    goto :goto_13

    :cond_11
    move v3, v2

    goto :goto_14

    :goto_13
    move v3, v1

    .line 681
    .local v3, "isPublic":Z
    :goto_14
    if-eqz v0, :cond_19

    const/16 v4, 0x10

    goto :goto_1a

    :cond_19
    move v4, v2

    .line 687
    .local v4, "profileFlag":I
    :goto_1a
    if-nez p2, :cond_1e

    .line 688
    move v5, v2

    goto :goto_20

    .line 689
    :cond_1e
    const/16 v5, 0x400

    :goto_20
    nop

    .line 691
    .local v5, "hiddenApiFlag":I
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/pm/dex/DexoptOptions;->getCompilationReason()I

    move-result v6

    .line 692
    .local v6, "compilationReason":I
    const/4 v7, 0x1

    .line 693
    .local v7, "generateCompactDex":Z
    packed-switch v6, :pswitch_data_7a

    goto :goto_2b

    .line 698
    :pswitch_2a
    const/4 v7, 0x0

    .line 706
    :goto_2b
    if-eqz v0, :cond_38

    if-eqz p3, :cond_31

    if-nez p4, :cond_38

    .line 707
    :cond_31
    invoke-direct {p0}, Lcom/android/server/pm/PackageDexOptimizer;->isAppImageEnabled()Z

    move-result v8

    if-eqz v8, :cond_38

    goto :goto_39

    :cond_38
    move v1, v2

    :goto_39
    nop

    .line 709
    .local v1, "generateAppImage":Z
    if-eqz v3, :cond_3e

    const/4 v8, 0x2

    goto :goto_3f

    :cond_3e
    move v8, v2

    .line 710
    :goto_3f
    if-eqz p1, :cond_43

    const/4 v9, 0x4

    goto :goto_44

    :cond_43
    move v9, v2

    :goto_44
    or-int/2addr v8, v9

    or-int/2addr v8, v4

    .line 712
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/pm/dex/DexoptOptions;->isBootComplete()Z

    move-result v9

    if-eqz v9, :cond_4f

    const/16 v9, 0x8

    goto :goto_50

    :cond_4f
    move v9, v2

    :goto_50
    or-int/2addr v8, v9

    .line 713
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/pm/dex/DexoptOptions;->isDexoptIdleBackgroundJob()Z

    move-result v9

    if-eqz v9, :cond_5a

    const/16 v9, 0x200

    goto :goto_5b

    :cond_5a
    move v9, v2

    :goto_5b
    or-int/2addr v8, v9

    .line 714
    if-eqz v7, :cond_61

    const/16 v9, 0x800

    goto :goto_62

    :cond_61
    move v9, v2

    :goto_62
    or-int/2addr v8, v9

    .line 715
    if-eqz v1, :cond_68

    const/16 v9, 0x1000

    goto :goto_69

    :cond_68
    move v9, v2

    :goto_69
    or-int/2addr v8, v9

    .line 716
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/pm/dex/DexoptOptions;->isDexoptInstallForRestore()Z

    move-result v9

    if-eqz v9, :cond_72

    const/16 v2, 0x2000

    :cond_72
    or-int/2addr v2, v8

    or-int/2addr v2, v5

    .line 718
    .local v2, "dexFlags":I
    move-object v8, p0

    invoke-virtual {p0, v2}, Lcom/android/server/pm/PackageDexOptimizer;->adjustDexoptFlags(I)I

    move-result v9

    return v9

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_2a
        :pswitch_2a
        :pswitch_2a
    .end packed-switch
.end method

.method private getDexoptNeeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;)I
    .registers 28
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "isa"    # Ljava/lang/String;
    .param p4, "compilerFilter"    # Ljava/lang/String;
    .param p5, "classLoaderContext"    # Ljava/lang/String;
    .param p6, "profileAnalysisResult"    # I
    .param p7, "downgrade"    # Z
    .param p8, "dexoptFlags"    # I
    .param p9, "oatDir"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;
        }
    .end annotation

    .line 730
    move-object/from16 v1, p0

    move-object/from16 v8, p2

    move/from16 v9, p6

    const-string v10, "PackageDexOptimizer"

    iget-object v0, v1, Lcom/android/server/pm/PackageDexOptimizer;->mInstaller:Lcom/android/server/pm/Installer;

    invoke-virtual {v0}, Lcom/android/server/pm/Installer;->isIsolated()Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 734
    and-int/lit8 v0, p8, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_18

    move v0, v3

    goto :goto_19

    :cond_18
    move v0, v2

    :goto_19
    move v11, v0

    .line 735
    .local v11, "shouldBePublic":Z
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_20

    move v0, v3

    goto :goto_21

    :cond_20
    move v0, v2

    :goto_21
    move v12, v0

    .line 736
    .local v12, "isProfileGuidedFilter":Z
    if-ne v9, v3, :cond_25

    move v2, v3

    :cond_25
    move v0, v2

    .line 738
    .local v0, "newProfile":Z
    if-nez v0, :cond_3c

    if-eqz v12, :cond_3c

    if-eqz v11, :cond_3c

    .line 739
    move-object/from16 v13, p1

    move-object/from16 v14, p3

    move-object/from16 v15, p9

    invoke-direct {v1, v13, v8, v14, v15}, Lcom/android/server/pm/PackageDexOptimizer;->isOdexPrivate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 743
    const/4 v0, 0x1

    move/from16 v16, v0

    goto :goto_44

    .line 738
    :cond_3c
    move-object/from16 v13, p1

    move-object/from16 v14, p3

    move-object/from16 v15, p9

    .line 756
    :cond_42
    move/from16 v16, v0

    .end local v0    # "newProfile":Z
    .local v16, "newProfile":Z
    :goto_44
    move-object/from16 v0, p4

    .line 757
    .local v0, "actualCompilerFilter":Ljava/lang/String;
    const/16 v17, -0x1

    move-object/from16 v7, p4

    :try_start_4a
    invoke-direct {v1, v7}, Lcom/android/server/pm/PackageDexOptimizer;->compilerFilterDependsOnProfiles(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const/4 v2, 0x3

    if-ne v9, v2, :cond_5c

    .line 759
    const-string/jumbo v2, "verify"

    move-object v0, v2

    goto :goto_5c

    .line 766
    .end local v0    # "actualCompilerFilter":Ljava/lang/String;
    :catch_58
    move-exception v0

    goto :goto_72

    .line 763
    :catch_5a
    move-exception v0

    goto :goto_88

    .line 761
    .restart local v0    # "actualCompilerFilter":Ljava/lang/String;
    :cond_5c
    :goto_5c
    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object v4, v0

    move-object/from16 v5, p5

    move/from16 v6, v16

    move/from16 v7, p7

    invoke-static/range {v2 .. v7}, Ldalvik/system/DexFile;->getDexOptNeeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)I

    move-result v2
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_6b} :catch_5a
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_6b} :catch_58

    move v0, v2

    .line 769
    .local v0, "dexoptNeeded":I
    nop

    .line 770
    invoke-virtual {v1, v0}, Lcom/android/server/pm/PackageDexOptimizer;->adjustDexoptNeeded(I)I

    move-result v2

    return v2

    .line 766
    .end local v0    # "dexoptNeeded":I
    :goto_72
    nop

    .line 767
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected exception when calling dexoptNeeded on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 768
    return v17

    .line 763
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_88
    nop

    .line 764
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IOException reading apk: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 765
    return v17

    .line 731
    .end local v0    # "ioe":Ljava/io/IOException;
    .end local v11    # "shouldBePublic":Z
    .end local v12    # "isProfileGuidedFilter":Z
    .end local v16    # "newProfile":Z
    :cond_9e
    move-object/from16 v13, p1

    move-object/from16 v14, p3

    move-object/from16 v15, p9

    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0
.end method

.method private getInstallerLI()Lcom/android/server/pm/Installer;
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mInstallLock"
        }
    .end annotation

    .line 909
    iget-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInstaller:Lcom/android/server/pm/Installer;

    return-object v0
.end method

.method public static getOatDir(Ljava/io/File;)Ljava/io/File;
    .registers 3
    .param p0, "codePath"    # Ljava/io/File;

    .line 825
    new-instance v0, Ljava/io/File;

    const-string/jumbo v1, "oat"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private getPackageOatDirIfSupported(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/lang/String;
    .registers 6
    .param p1, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 813
    invoke-static {p1, p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->canHaveOatDir(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 814
    return-object v1

    .line 816
    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-interface {p2}, Lcom/android/server/pm/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 817
    .local v0, "codePath":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_18

    .line 818
    return-object v1

    .line 820
    :cond_18
    invoke-static {v0}, Lcom/android/server/pm/PackageDexOptimizer;->getOatDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getRealCompilerFilter(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 6
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "targetCompilerFilter"    # Ljava/lang/String;
    .param p3, "isUsedByOtherApps"    # Z

    .line 583
    invoke-virtual {p1}, Landroid/content/pm/ApplicationInfo;->isEmbeddedDexUsed()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 585
    invoke-static {p2}, Ldalvik/system/DexFile;->isOptimizedCompilerFilter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string/jumbo v0, "verify"

    goto :goto_11

    .line 586
    :cond_10
    move-object v0, p2

    .line 585
    :goto_11
    return-object v0

    .line 599
    :cond_12
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v0, v0, 0x4000

    if-nez v0, :cond_1e

    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_1f

    :cond_1e
    goto :goto_21

    :cond_1f
    const/4 v0, 0x0

    goto :goto_22

    :goto_21
    const/4 v0, 0x1

    .line 602
    .local v0, "vmSafeModeOrDebuggable":Z
    :goto_22
    if-eqz v0, :cond_29

    .line 603
    invoke-static {p2}, Ldalvik/system/DexFile;->getSafeModeCompilerFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 606
    :cond_29
    invoke-static {p2}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    if-eqz p3, :cond_38

    .line 608
    const/16 v1, 0xe

    invoke-static {v1}, Lcom/android/server/pm/PackageManagerServiceCompilerMapping;->getCompilerFilterForReason(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 612
    :cond_38
    return-object p2
.end method

.method private getRealCompilerFilter(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "targetCompilerFilter"    # Ljava/lang/String;

    .line 622
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isUseEmbeddedDex()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 624
    invoke-static {p2}, Ldalvik/system/DexFile;->isOptimizedCompilerFilter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string/jumbo v0, "verify"

    goto :goto_11

    .line 625
    :cond_10
    move-object v0, p2

    .line 624
    :goto_11
    return-object v0

    .line 638
    :cond_12
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isVmSafeMode()Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_1f

    :cond_1e
    goto :goto_21

    :cond_1f
    const/4 v0, 0x0

    goto :goto_22

    :goto_21
    const/4 v0, 0x1

    .line 640
    .local v0, "vmSafeModeOrDebuggable":Z
    :goto_22
    if-eqz v0, :cond_29

    .line 641
    invoke-static {p2}, Ldalvik/system/DexFile;->getSafeModeCompilerFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 644
    :cond_29
    return-object p2
.end method

.method private isAppImageEnabled()Z
    .registers 3

    .line 648
    const-string v0, "dalvik.vm.appimageformat"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private isOdexPrivate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "isa"    # Ljava/lang/String;
    .param p4, "oatDir"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;
        }
    .end annotation

    .line 781
    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0
.end method

.method private performDexOptLI(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;[Ljava/lang/String;Lcom/android/server/pm/CompilerStats$PackageStats;Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;Lcom/android/server/pm/dex/DexoptOptions;)I
    .registers 58
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "targetInstructionSets"    # [Ljava/lang/String;
    .param p4, "packageStats"    # Lcom/android/server/pm/CompilerStats$PackageStats;
    .param p5, "packageUseInfo"    # Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;
    .param p6, "options"    # Lcom/android/server/pm/dex/DexoptOptions;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mInstallLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;
        }
    .end annotation

    .line 258
    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p4

    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getTransientState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v0

    .line 259
    invoke-virtual {v0}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->getNonNativeUsesLibraryInfos()Ljava/util/List;

    move-result-object v12

    .line 260
    .local v12, "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    if-eqz p3, :cond_13

    .line 261
    move-object/from16 v0, p3

    goto :goto_1f

    .line 262
    :cond_13
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageState;->getPrimaryCpuAbi()Ljava/lang/String;

    move-result-object v0

    .line 263
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageState;->getSecondaryCpuAbi()Ljava/lang/String;

    move-result-object v1

    .line 261
    invoke-static {v0, v1}, Lcom/android/server/pm/InstructionSets;->getAppDexInstructionSets(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :goto_1f
    move-object/from16 v16, v0

    .line 264
    .local v16, "instructionSets":[Ljava/lang/String;
    invoke-static/range {v16 .. v16}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSets([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 265
    .local v11, "dexCodeInstructionSets":[Ljava/lang/String;
    invoke-static/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getAllCodePaths(Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object v10

    .line 267
    .local v10, "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getSharedAppGid(I)I

    move-result v0

    .line 268
    .local v0, "sharedGid":I
    const/4 v8, -0x1

    if-ne v0, v8, :cond_63

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Well this is awkward; package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " had UID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    .line 269
    const-string v3, "PackageDexOptimizer"

    invoke-static {v3, v1, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    const/16 v0, 0x270f

    move v7, v0

    goto :goto_64

    .line 268
    :cond_63
    move v7, v0

    .line 277
    .end local v0    # "sharedGid":I
    .local v7, "sharedGid":I
    :goto_64
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    new-array v9, v0, [Z

    .line 278
    .local v9, "pathsWithCode":[Z
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isDeclaredHavingCode()Z

    move-result v0

    const/16 v17, 0x0

    aput-boolean v0, v9, v17

    .line 279
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_73
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    const/16 v18, 0x1

    if-ge v0, v1, :cond_8f

    .line 280
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitFlags()[I

    move-result-object v1

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_88

    goto :goto_8a

    :cond_88
    move/from16 v18, v17

    :goto_8a
    aput-boolean v18, v9, v0

    .line 279
    add-int/lit8 v0, v0, 0x1

    goto :goto_73

    :cond_8f
    nop

    .line 282
    .end local v0    # "i":I
    invoke-static {v14, v12, v9}, Lcom/android/server/pm/dex/DexoptUtils;->getClassLoaderContexts(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;[Z)[Ljava/lang/String;

    move-result-object v6

    .line 286
    .local v6, "classLoaderContexts":[Ljava/lang/String;
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    array-length v1, v6

    if-eq v0, v1, :cond_d4

    .line 287
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v0

    .line 288
    .local v0, "splitCodePaths":[Ljava/lang/String;
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Inconsistent information between AndroidPackage and its ApplicationInfo. pkg.getAllCodePaths="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " pkg.getBaseCodePath="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 291
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " pkg.getSplitCodePaths="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    if-nez v0, :cond_c5

    const-string/jumbo v3, "null"

    goto :goto_c9

    :cond_c5
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_c9
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 296
    .end local v0    # "splitCodePaths":[Ljava/lang/String;
    :cond_d4
    const/4 v0, 0x0

    .line 297
    .local v0, "result":I
    const/4 v1, 0x0

    move/from16 v19, v0

    move v5, v1

    .end local v0    # "result":I
    .local v5, "i":I
    .local v19, "result":I
    :goto_d9
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_3bd

    .line 299
    aget-boolean v0, v9, v5

    if-nez v0, :cond_e4

    .line 300
    goto :goto_109

    .line 302
    :cond_e4
    aget-object v0, v6, v5

    if-eqz v0, :cond_391

    .line 309
    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 310
    .local v4, "path":Ljava/lang/String;
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->getSplitName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11c

    .line 313
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->getSplitName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11c

    .line 314
    nop

    .line 297
    .end local v4    # "path":Ljava/lang/String;
    :goto_109
    move/from16 v50, v5

    move-object/from16 v40, v6

    move/from16 v44, v7

    move v0, v8

    move-object/from16 v41, v9

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v49, v12

    move-object v2, v13

    move-object v3, v15

    goto/16 :goto_346

    .line 319
    .restart local v4    # "path":Ljava/lang/String;
    :cond_11c
    if-nez v5, :cond_120

    const/4 v1, 0x0

    goto :goto_128

    :cond_120
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitNames()[Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v2, v5, -0x1

    aget-object v1, v1, v2

    .line 318
    :goto_128
    invoke-static {v1}, Landroid/content/pm/dex/ArtManager;->getProfileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 322
    .local v1, "profileName":Ljava/lang/String;
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->isDexoptAsSharedLibrary()Z

    move-result v2

    if-eqz v2, :cond_136

    .line 323
    const/4 v2, 0x1

    move/from16 v33, v2

    .local v2, "isUsedByOtherApps":Z
    goto :goto_139

    .line 331
    .end local v2    # "isUsedByOtherApps":Z
    :cond_136
    const/4 v2, 0x0

    move/from16 v33, v2

    .line 334
    .local v33, "isUsedByOtherApps":Z
    :goto_139
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->getCompilerFilter()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v14, v2}, Lcom/android/server/pm/PackageDexOptimizer;->getRealCompilerFilter(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 337
    .local v2, "compilerFilter":Ljava/lang/String;
    invoke-static {v2}, Ldalvik/system/DexFile;->isProfileGuidedCompilerFilter(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_153

    if-eqz v33, :cond_153

    .line 339
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->getCompilationReason()I

    move-result v3

    const/4 v0, 0x3

    if-eq v3, v0, :cond_153

    move/from16 v0, v18

    goto :goto_155

    :cond_153
    move/from16 v0, v17

    :goto_155
    move/from16 v34, v0

    .line 341
    .local v34, "useCloudProfile":Z
    const/4 v0, 0x0

    .line 342
    .local v0, "dexMetadataPath":Ljava/lang/String;
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->isDexoptInstallWithDexMetadata()Z

    move-result v3

    if-nez v3, :cond_160

    if-eqz v34, :cond_161

    :cond_160
    goto :goto_163

    :cond_161
    move-object v3, v0

    goto :goto_178

    .line 343
    :goto_163
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/content/pm/dex/DexMetadataHelper;->findDexMetadataForFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    .line 344
    .local v3, "dexMetadataFile":Ljava/io/File;
    if-nez v3, :cond_171

    .line 345
    const/16 v20, 0x0

    goto :goto_175

    :cond_171
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v20

    :goto_175
    move-object/from16 v0, v20

    move-object v3, v0

    .line 351
    .end local v0    # "dexMetadataPath":Ljava/lang/String;
    .local v3, "dexMetadataPath":Ljava/lang/String;
    :goto_178
    const/4 v0, 0x2

    .line 352
    .local v0, "profileAnalysisResult":I
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->isCheckForProfileUpdates()Z

    move-result v20

    if-eqz v20, :cond_187

    .line 353
    nop

    .line 354
    invoke-direct {v15, v14, v7, v1, v2}, Lcom/android/server/pm/PackageDexOptimizer;->analyseProfiles(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    move/from16 v20, v0

    goto :goto_189

    .line 352
    :cond_187
    move/from16 v20, v0

    .line 356
    .end local v0    # "profileAnalysisResult":I
    .local v20, "profileAnalysisResult":I
    :goto_189
    const/16 v21, 0x0

    .line 358
    .local v21, "cloudProfileName":Ljava/lang/String;
    if-eqz v34, :cond_1f1

    .line 359
    :try_start_18d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "cloud-"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_19e
    .catchall {:try_start_18d .. :try_end_19e} :catchall_1d8

    move-object v8, v0

    .line 360
    .end local v21    # "cloudProfileName":Ljava/lang/String;
    .local v8, "cloudProfileName":Ljava/lang/String;
    :try_start_19f
    invoke-direct {v15, v14, v8, v4, v3}, Lcom/android/server/pm/PackageDexOptimizer;->prepareCloudProfile(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a8

    .line 361
    move-object v0, v8

    move-object v1, v0

    .end local v1    # "profileName":Ljava/lang/String;
    .local v0, "profileName":Ljava/lang/String;
    goto :goto_1b2

    .line 364
    .end local v0    # "profileName":Ljava/lang/String;
    .restart local v1    # "profileName":Ljava/lang/String;
    :cond_1a8
    nop

    .line 365
    const/16 v0, 0xe

    invoke-static {v0}, Lcom/android/server/pm/PackageManagerServiceCompilerMapping;->getCompilerFilterForReason(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1af
    .catchall {:try_start_19f .. :try_end_1af} :catchall_1bd

    move-object v2, v0

    .line 367
    const/4 v0, 0x0

    move-object v1, v0

    .line 374
    :goto_1b2
    const/16 v20, 0x2

    move-object/from16 v35, v1

    move-object/from16 v36, v2

    move-object/from16 v38, v8

    move/from16 v37, v20

    goto :goto_1f9

    .line 432
    :catchall_1bd
    move-exception v0

    move-object/from16 v35, v1

    move-object/from16 v36, v2

    move-object/from16 v39, v3

    move v1, v5

    move-object/from16 v40, v6

    move/from16 v44, v7

    move-object/from16 v21, v8

    move-object/from16 v41, v9

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v49, v12

    move-object v2, v13

    move-object v3, v15

    move-object v8, v4

    goto/16 :goto_388

    .end local v8    # "cloudProfileName":Ljava/lang/String;
    .restart local v21    # "cloudProfileName":Ljava/lang/String;
    :catchall_1d8
    move-exception v0

    move-object/from16 v35, v1

    move-object/from16 v36, v2

    move-object/from16 v39, v3

    move-object v8, v4

    move v1, v5

    move-object/from16 v40, v6

    move/from16 v44, v7

    move-object/from16 v41, v9

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v49, v12

    move-object v2, v13

    move-object v3, v15

    goto/16 :goto_388

    .line 358
    :cond_1f1
    move-object/from16 v35, v1

    move-object/from16 v36, v2

    move/from16 v37, v20

    move-object/from16 v38, v21

    .line 379
    .end local v1    # "profileName":Ljava/lang/String;
    .end local v2    # "compilerFilter":Ljava/lang/String;
    .end local v20    # "profileAnalysisResult":I
    .end local v21    # "cloudProfileName":Ljava/lang/String;
    .local v35, "profileName":Ljava/lang/String;
    .local v36, "compilerFilter":Ljava/lang/String;
    .local v37, "profileAnalysisResult":I
    .local v38, "cloudProfileName":Ljava/lang/String;
    :goto_1f9
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v39, v3

    .end local v3    # "dexMetadataPath":Ljava/lang/String;
    .local v39, "dexMetadataPath":Ljava/lang/String;
    move-object/from16 v3, p2

    move-object v8, v4

    .end local v4    # "path":Ljava/lang/String;
    .local v8, "path":Ljava/lang/String;
    move-object/from16 v4, v36

    move v15, v5

    .end local v5    # "i":I
    .local v15, "i":I
    move/from16 v5, v34

    move-object/from16 v40, v6

    .end local v6    # "classLoaderContexts":[Ljava/lang/String;
    .local v40, "classLoaderContexts":[Ljava/lang/String;
    move-object/from16 v6, p6

    :try_start_20b
    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/PackageDexOptimizer;->getDexFlags(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;ZLcom/android/server/pm/dex/DexoptOptions;)I

    move-result v0
    :try_end_20f
    .catchall {:try_start_20b .. :try_end_20f} :catchall_375

    move-object/from16 v41, v9

    .end local v9    # "pathsWithCode":[Z
    .local v41, "pathsWithCode":[Z
    move v9, v0

    .line 382
    .local v9, "dexoptFlags":I
    :try_start_212
    array-length v0, v11
    :try_end_213
    .catchall {:try_start_212 .. :try_end_213} :catchall_363

    move/from16 v4, v17

    move/from16 v6, v19

    .end local v19    # "result":I
    .local v6, "result":I
    :goto_217
    if-ge v4, v0, :cond_333

    :try_start_219
    aget-object v5, v11, v4

    .line 383
    .local v5, "dexCodeIsa":Ljava/lang/String;
    aget-object v19, v40, v15

    .line 385
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->isDowngrade()Z

    move-result v20

    .line 386
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->getCompilationReason()I

    move-result v21
    :try_end_225
    .catchall {:try_start_219 .. :try_end_225} :catchall_31a

    .line 383
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v42, v4

    move-object v4, v8

    move/from16 v43, v6

    .end local v6    # "result":I
    .local v43, "result":I
    move-object/from16 v6, v36

    move/from16 v44, v7

    .end local v7    # "sharedGid":I
    .local v44, "sharedGid":I
    move/from16 v7, v37

    move/from16 v45, v0

    move-object/from16 v46, v8

    const/4 v0, -0x1

    .end local v8    # "path":Ljava/lang/String;
    .local v46, "path":Ljava/lang/String;
    move-object/from16 v8, v19

    move-object/from16 v47, v10

    .end local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v47, "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move/from16 v10, v44

    move-object/from16 v48, v11

    .end local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .local v48, "dexCodeInstructionSets":[Ljava/lang/String;
    move-object/from16 v11, p4

    move-object/from16 v49, v12

    .end local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .local v49, "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    move/from16 v12, v20

    move-object/from16 v13, v35

    move-object/from16 v14, v39

    move/from16 v50, v15

    .end local v15    # "i":I
    .local v50, "i":I
    move/from16 v15, v21

    :try_start_251
    invoke-direct/range {v1 .. v15}, Lcom/android/server/pm/PackageDexOptimizer;->dexOptPath(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILcom/android/server/pm/CompilerStats$PackageStats;ZLjava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 388
    .local v1, "newResult":I
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_ART_STATSLOG:Z
    :try_end_257
    .catchall {:try_start_251 .. :try_end_257} :catchall_307

    if-eqz v2, :cond_2c9

    .line 390
    move-object/from16 v2, p4

    if-eqz v2, :cond_2c4

    .line 391
    :try_start_25d
    const-string v3, "dex2oat-metrics"

    const-wide/16 v6, 0x4000

    invoke-static {v6, v7, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_264
    .catchall {:try_start_25d .. :try_end_264} :catchall_2b5

    .line 393
    :try_start_264
    sget-object v3, Lcom/android/server/pm/PackageDexOptimizer;->sRandom:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextLong()J

    move-result-wide v21
    :try_end_26a
    .catchall {:try_start_264 .. :try_end_26a} :catchall_2ac

    .line 394
    .local v21, "sessionId":J
    move-object/from16 v3, p0

    :try_start_26c
    iget-object v4, v3, Lcom/android/server/pm/PackageDexOptimizer;->mArtStatsLogger:Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;

    .line 398
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v24
    :try_end_272
    .catchall {:try_start_26c .. :try_end_272} :catchall_2a8

    .line 399
    move-object/from16 v8, v46

    .end local v46    # "path":Ljava/lang/String;
    .restart local v8    # "path":Ljava/lang/String;
    :try_start_274
    invoke-virtual {v2, v8}, Lcom/android/server/pm/CompilerStats$PackageStats;->getCompileTime(Ljava/lang/String;)J

    move-result-wide v25

    .line 401
    invoke-virtual/range {p6 .. p6}, Lcom/android/server/pm/dex/DexoptOptions;->getCompilationReason()I

    move-result v28

    .line 403
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v10

    .line 404
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v11

    .line 403
    invoke-static {v8, v10, v11}, Lcom/android/server/pm/dex/ArtStatsLogUtils;->getApkType(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v30

    .line 394
    move-object/from16 v20, v4

    move-object/from16 v23, v36

    move-object/from16 v27, v39

    move/from16 v29, v1

    move-object/from16 v31, v5

    move-object/from16 v32, v8

    invoke-static/range {v20 .. v32}, Lcom/android/server/pm/dex/ArtStatsLogUtils;->writeStatsLog(Lcom/android/server/pm/dex/ArtStatsLogUtils$ArtStatsLogger;JLjava/lang/String;IJLjava/lang/String;IIILjava/lang/String;Ljava/lang/String;)V
    :try_end_297
    .catchall {:try_start_274 .. :try_end_297} :catchall_2a6

    .line 408
    .end local v21    # "sessionId":J
    :try_start_297
    invoke-static {v6, v7}, Landroid/os/Trace;->traceEnd(J)V

    .line 409
    goto :goto_2cf

    .line 432
    .end local v1    # "newResult":I
    .end local v5    # "dexCodeIsa":Ljava/lang/String;
    .end local v9    # "dexoptFlags":I
    :catchall_29b
    move-exception v0

    move/from16 v20, v37

    move-object/from16 v21, v38

    move/from16 v19, v43

    move/from16 v1, v50

    goto/16 :goto_388

    .line 408
    .restart local v1    # "newResult":I
    .restart local v5    # "dexCodeIsa":Ljava/lang/String;
    .restart local v9    # "dexoptFlags":I
    :catchall_2a6
    move-exception v0

    goto :goto_2b0

    .end local v8    # "path":Ljava/lang/String;
    .restart local v46    # "path":Ljava/lang/String;
    :catchall_2a8
    move-exception v0

    :goto_2a9
    move-object/from16 v8, v46

    .end local v46    # "path":Ljava/lang/String;
    .restart local v8    # "path":Ljava/lang/String;
    goto :goto_2b0

    .end local v8    # "path":Ljava/lang/String;
    .restart local v46    # "path":Ljava/lang/String;
    :catchall_2ac
    move-exception v0

    move-object/from16 v3, p0

    goto :goto_2a9

    .end local v46    # "path":Ljava/lang/String;
    .restart local v8    # "path":Ljava/lang/String;
    :goto_2b0
    invoke-static {v6, v7}, Landroid/os/Trace;->traceEnd(J)V

    .line 409
    nop

    .end local v8    # "path":Ljava/lang/String;
    .end local v16    # "instructionSets":[Ljava/lang/String;
    .end local v33    # "isUsedByOtherApps":Z
    .end local v34    # "useCloudProfile":Z
    .end local v35    # "profileName":Ljava/lang/String;
    .end local v36    # "compilerFilter":Ljava/lang/String;
    .end local v37    # "profileAnalysisResult":I
    .end local v38    # "cloudProfileName":Ljava/lang/String;
    .end local v39    # "dexMetadataPath":Ljava/lang/String;
    .end local v40    # "classLoaderContexts":[Ljava/lang/String;
    .end local v41    # "pathsWithCode":[Z
    .end local v43    # "result":I
    .end local v44    # "sharedGid":I
    .end local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v50    # "i":I
    .end local p0    # "this":Lcom/android/server/pm/PackageDexOptimizer;
    .end local p1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p2    # "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p3    # "targetInstructionSets":[Ljava/lang/String;
    .end local p4    # "packageStats":Lcom/android/server/pm/CompilerStats$PackageStats;
    .end local p5    # "packageUseInfo":Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;
    .end local p6    # "options":Lcom/android/server/pm/dex/DexoptOptions;
    throw v0
    :try_end_2b5
    .catchall {:try_start_297 .. :try_end_2b5} :catchall_29b

    .line 432
    .end local v1    # "newResult":I
    .end local v5    # "dexCodeIsa":Ljava/lang/String;
    .end local v9    # "dexoptFlags":I
    .restart local v16    # "instructionSets":[Ljava/lang/String;
    .restart local v33    # "isUsedByOtherApps":Z
    .restart local v34    # "useCloudProfile":Z
    .restart local v35    # "profileName":Ljava/lang/String;
    .restart local v36    # "compilerFilter":Ljava/lang/String;
    .restart local v37    # "profileAnalysisResult":I
    .restart local v38    # "cloudProfileName":Ljava/lang/String;
    .restart local v39    # "dexMetadataPath":Ljava/lang/String;
    .restart local v40    # "classLoaderContexts":[Ljava/lang/String;
    .restart local v41    # "pathsWithCode":[Z
    .restart local v43    # "result":I
    .restart local v44    # "sharedGid":I
    .restart local v46    # "path":Ljava/lang/String;
    .restart local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v50    # "i":I
    .restart local p0    # "this":Lcom/android/server/pm/PackageDexOptimizer;
    .restart local p1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local p2    # "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p3    # "targetInstructionSets":[Ljava/lang/String;
    .restart local p4    # "packageStats":Lcom/android/server/pm/CompilerStats$PackageStats;
    .restart local p5    # "packageUseInfo":Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;
    .restart local p6    # "options":Lcom/android/server/pm/dex/DexoptOptions;
    :catchall_2b5
    move-exception v0

    move-object/from16 v3, p0

    move-object/from16 v8, v46

    move/from16 v20, v37

    move-object/from16 v21, v38

    move/from16 v19, v43

    move/from16 v1, v50

    .end local v46    # "path":Ljava/lang/String;
    .restart local v8    # "path":Ljava/lang/String;
    goto/16 :goto_388

    .line 390
    .end local v8    # "path":Ljava/lang/String;
    .restart local v1    # "newResult":I
    .restart local v5    # "dexCodeIsa":Ljava/lang/String;
    .restart local v9    # "dexoptFlags":I
    .restart local v46    # "path":Ljava/lang/String;
    :cond_2c4
    move-object/from16 v3, p0

    move-object/from16 v8, v46

    .end local v46    # "path":Ljava/lang/String;
    .restart local v8    # "path":Ljava/lang/String;
    goto :goto_2cf

    .line 388
    .end local v8    # "path":Ljava/lang/String;
    .restart local v46    # "path":Ljava/lang/String;
    :cond_2c9
    move-object/from16 v3, p0

    move-object/from16 v2, p4

    move-object/from16 v8, v46

    .line 414
    .end local v46    # "path":Ljava/lang/String;
    .restart local v8    # "path":Ljava/lang/String;
    :goto_2cf
    const/4 v4, 0x2

    if-ne v1, v4, :cond_2ea

    .line 416
    move/from16 v4, v43

    .end local v43    # "result":I
    .local v4, "result":I
    if-ne v4, v0, :cond_2e0

    .line 417
    nop

    .line 432
    if-nez v38, :cond_2da

    .line 417
    return v4

    .line 433
    :cond_2da
    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0

    .line 419
    :cond_2e0
    nop

    .line 432
    if-nez v38, :cond_2e4

    .line 419
    return v1

    .line 433
    :cond_2e4
    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0

    .line 425
    .end local v4    # "result":I
    .restart local v43    # "result":I
    :cond_2ea
    move/from16 v4, v43

    .end local v43    # "result":I
    .restart local v4    # "result":I
    if-eq v4, v0, :cond_2f3

    if-eqz v1, :cond_2f3

    .line 426
    move v4, v1

    move v6, v4

    goto :goto_2f4

    .line 382
    .end local v1    # "newResult":I
    .end local v5    # "dexCodeIsa":Ljava/lang/String;
    :cond_2f3
    move v6, v4

    .end local v4    # "result":I
    .restart local v6    # "result":I
    :goto_2f4
    add-int/lit8 v4, v42, 0x1

    move-object/from16 v14, p1

    move-object v13, v2

    move/from16 v7, v44

    move/from16 v0, v45

    move-object/from16 v10, v47

    move-object/from16 v11, v48

    move-object/from16 v12, v49

    move/from16 v15, v50

    goto/16 :goto_217

    .line 432
    .end local v6    # "result":I
    .end local v8    # "path":Ljava/lang/String;
    .end local v9    # "dexoptFlags":I
    .restart local v43    # "result":I
    .restart local v46    # "path":Ljava/lang/String;
    :catchall_307
    move-exception v0

    move-object/from16 v3, p0

    move-object/from16 v2, p4

    move/from16 v4, v43

    move-object/from16 v8, v46

    move/from16 v19, v4

    move/from16 v20, v37

    move-object/from16 v21, v38

    move/from16 v1, v50

    .end local v43    # "result":I
    .end local v46    # "path":Ljava/lang/String;
    .restart local v4    # "result":I
    .restart local v8    # "path":Ljava/lang/String;
    goto/16 :goto_388

    .end local v4    # "result":I
    .end local v44    # "sharedGid":I
    .end local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v50    # "i":I
    .restart local v6    # "result":I
    .restart local v7    # "sharedGid":I
    .restart local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v15    # "i":I
    :catchall_31a
    move-exception v0

    move-object/from16 v3, p0

    move v4, v6

    move/from16 v44, v7

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v49, v12

    move-object v2, v13

    move/from16 v50, v15

    move/from16 v19, v4

    move/from16 v20, v37

    move-object/from16 v21, v38

    move/from16 v1, v50

    .end local v6    # "result":I
    .end local v7    # "sharedGid":I
    .end local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v15    # "i":I
    .restart local v4    # "result":I
    .restart local v44    # "sharedGid":I
    .restart local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v50    # "i":I
    goto/16 :goto_388

    .line 382
    .end local v4    # "result":I
    .end local v44    # "sharedGid":I
    .end local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v50    # "i":I
    .restart local v6    # "result":I
    .restart local v7    # "sharedGid":I
    .restart local v9    # "dexoptFlags":I
    .restart local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v15    # "i":I
    :cond_333
    move-object/from16 v3, p0

    move v4, v6

    move/from16 v44, v7

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v49, v12

    move-object v2, v13

    move/from16 v50, v15

    const/4 v0, -0x1

    .line 432
    .end local v6    # "result":I
    .end local v7    # "sharedGid":I
    .end local v9    # "dexoptFlags":I
    .end local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v15    # "i":I
    .restart local v4    # "result":I
    .restart local v44    # "sharedGid":I
    .restart local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v50    # "i":I
    if-nez v38, :cond_35d

    move/from16 v19, v4

    .line 297
    .end local v4    # "result":I
    .end local v8    # "path":Ljava/lang/String;
    .end local v33    # "isUsedByOtherApps":Z
    .end local v34    # "useCloudProfile":Z
    .end local v35    # "profileName":Ljava/lang/String;
    .end local v36    # "compilerFilter":Ljava/lang/String;
    .end local v37    # "profileAnalysisResult":I
    .end local v38    # "cloudProfileName":Ljava/lang/String;
    .end local v39    # "dexMetadataPath":Ljava/lang/String;
    .restart local v19    # "result":I
    :goto_346
    move/from16 v1, v50

    .end local v50    # "i":I
    .local v1, "i":I
    add-int/lit8 v5, v1, 0x1

    move-object/from16 v14, p1

    move v8, v0

    move-object v13, v2

    move-object v15, v3

    move-object/from16 v6, v40

    move-object/from16 v9, v41

    move/from16 v7, v44

    move-object/from16 v10, v47

    move-object/from16 v11, v48

    move-object/from16 v12, v49

    .end local v1    # "i":I
    .local v5, "i":I
    goto/16 :goto_d9

    .line 433
    .end local v5    # "i":I
    .end local v19    # "result":I
    .restart local v4    # "result":I
    .restart local v8    # "path":Ljava/lang/String;
    .restart local v33    # "isUsedByOtherApps":Z
    .restart local v34    # "useCloudProfile":Z
    .restart local v35    # "profileName":Ljava/lang/String;
    .restart local v36    # "compilerFilter":Ljava/lang/String;
    .restart local v37    # "profileAnalysisResult":I
    .restart local v38    # "cloudProfileName":Ljava/lang/String;
    .restart local v39    # "dexMetadataPath":Ljava/lang/String;
    .restart local v50    # "i":I
    :cond_35d
    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0

    .line 432
    .end local v4    # "result":I
    .end local v44    # "sharedGid":I
    .end local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v50    # "i":I
    .restart local v7    # "sharedGid":I
    .restart local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v15    # "i":I
    .restart local v19    # "result":I
    :catchall_363
    move-exception v0

    move-object/from16 v3, p0

    move/from16 v44, v7

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v49, v12

    move-object v2, v13

    move v1, v15

    move/from16 v20, v37

    move-object/from16 v21, v38

    .end local v7    # "sharedGid":I
    .end local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v15    # "i":I
    .restart local v1    # "i":I
    .restart local v44    # "sharedGid":I
    .restart local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    goto :goto_388

    .end local v1    # "i":I
    .end local v41    # "pathsWithCode":[Z
    .end local v44    # "sharedGid":I
    .end local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v7    # "sharedGid":I
    .local v9, "pathsWithCode":[Z
    .restart local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v15    # "i":I
    :catchall_375
    move-exception v0

    move-object/from16 v3, p0

    move/from16 v44, v7

    move-object/from16 v41, v9

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v49, v12

    move-object v2, v13

    move v1, v15

    move/from16 v20, v37

    move-object/from16 v21, v38

    .end local v7    # "sharedGid":I
    .end local v9    # "pathsWithCode":[Z
    .end local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .end local v15    # "i":I
    .end local v37    # "profileAnalysisResult":I
    .end local v38    # "cloudProfileName":Ljava/lang/String;
    .restart local v1    # "i":I
    .restart local v20    # "profileAnalysisResult":I
    .local v21, "cloudProfileName":Ljava/lang/String;
    .restart local v41    # "pathsWithCode":[Z
    .restart local v44    # "sharedGid":I
    .restart local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    :goto_388
    if-eqz v21, :cond_390

    .line 433
    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0

    .line 435
    :cond_390
    throw v0

    .line 303
    .end local v1    # "i":I
    .end local v8    # "path":Ljava/lang/String;
    .end local v20    # "profileAnalysisResult":I
    .end local v21    # "cloudProfileName":Ljava/lang/String;
    .end local v33    # "isUsedByOtherApps":Z
    .end local v34    # "useCloudProfile":Z
    .end local v35    # "profileName":Ljava/lang/String;
    .end local v36    # "compilerFilter":Ljava/lang/String;
    .end local v39    # "dexMetadataPath":Ljava/lang/String;
    .end local v40    # "classLoaderContexts":[Ljava/lang/String;
    .end local v41    # "pathsWithCode":[Z
    .end local v44    # "sharedGid":I
    .end local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v48    # "dexCodeInstructionSets":[Ljava/lang/String;
    .end local v49    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    .restart local v5    # "i":I
    .local v6, "classLoaderContexts":[Ljava/lang/String;
    .restart local v7    # "sharedGid":I
    .restart local v9    # "pathsWithCode":[Z
    .restart local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "dexCodeInstructionSets":[Ljava/lang/String;
    .restart local v12    # "sharedLibraries":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/SharedLibraryInfo;>;"
    :cond_391
    move v1, v5

    move-object/from16 v40, v6

    move-object/from16 v47, v10

    .end local v5    # "i":I
    .end local v6    # "classLoaderContexts":[Ljava/lang/String;
    .end local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "i":I
    .restart local v40    # "classLoaderContexts":[Ljava/lang/String;
    .restart local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Inconsistent information in the package structure. A split is marked to contain code but has no dependency listed. Index="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " path="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    move-object/from16 v5, v47

    .end local v47    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v5, "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 297
    .end local v1    # "i":I
    .end local v40    # "classLoaderContexts":[Ljava/lang/String;
    .local v5, "i":I
    .restart local v6    # "classLoaderContexts":[Ljava/lang/String;
    .restart local v10    # "paths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3bd
    nop

    .line 437
    .end local v5    # "i":I
    return v19
.end method

.method private prepareCloudProfile(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "profileName"    # Ljava/lang/String;
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "dexMetadataPath"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;
        }
    .end annotation

    .line 448
    if-eqz p4, :cond_12

    .line 451
    iget-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInstaller:Lcom/android/server/pm/Installer;

    invoke-virtual {v0}, Lcom/android/server/pm/Installer;->isIsolated()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 454
    const/4 v0, 0x1

    return v0

    .line 452
    :cond_c
    new-instance v0, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;

    invoke-direct {v0}, Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;-><init>()V

    throw v0

    .line 456
    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private printDexoptFlags(I)Ljava/lang/String;
    .registers 5
    .param p1, "flags"    # I

    .line 833
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 835
    .local v0, "flagsList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    and-int/lit8 v1, p1, 0x8

    const/16 v2, 0x8

    if-ne v1, v2, :cond_10

    .line 836
    const-string v1, "boot_complete"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 838
    :cond_10
    and-int/lit8 v1, p1, 0x4

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1a

    .line 839
    const-string v1, "debuggable"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 841
    :cond_1a
    and-int/lit8 v1, p1, 0x10

    const/16 v2, 0x10

    if-ne v1, v2, :cond_26

    .line 842
    const-string/jumbo v1, "profile_guided"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 844
    :cond_26
    and-int/lit8 v1, p1, 0x2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_31

    .line 845
    const-string/jumbo v1, "public"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 847
    :cond_31
    and-int/lit8 v1, p1, 0x20

    const/16 v2, 0x20

    if-ne v1, v2, :cond_3d

    .line 848
    const-string/jumbo v1, "secondary"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 850
    :cond_3d
    and-int/lit8 v1, p1, 0x40

    const/16 v2, 0x40

    if-ne v1, v2, :cond_48

    .line 851
    const-string v1, "force"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 853
    :cond_48
    and-int/lit16 v1, p1, 0x80

    const/16 v2, 0x80

    if-ne v1, v2, :cond_54

    .line 854
    const-string/jumbo v1, "storage_ce"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 856
    :cond_54
    and-int/lit16 v1, p1, 0x100

    const/16 v2, 0x100

    if-ne v1, v2, :cond_60

    .line 857
    const-string/jumbo v1, "storage_de"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 859
    :cond_60
    and-int/lit16 v1, p1, 0x200

    const/16 v2, 0x200

    if-ne v1, v2, :cond_6c

    .line 860
    const-string/jumbo v1, "idle_background_job"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 862
    :cond_6c
    and-int/lit16 v1, p1, 0x400

    const/16 v2, 0x400

    if-ne v1, v2, :cond_77

    .line 863
    const-string v1, "enable_hidden_api_checks"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 866
    :cond_77
    const-string v1, ","

    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private releaseWakeLockLI(J)V
    .registers 8
    .param p1, "acquireTime"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mInstallLock"
        }
    .end annotation

    .line 543
    const-string v0, "PackageDexOptimizer"

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-gez v1, :cond_9

    .line 544
    return-void

    .line 547
    :cond_9
    :try_start_9
    iget-object v1, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 548
    iget-object v1, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_19

    .line 556
    :catch_17
    move-exception v1

    goto :goto_58

    .line 550
    :cond_19
    :goto_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long/2addr v1, p1

    .line 551
    .local v1, "duration":J
    const-wide/32 v3, 0xea600

    cmp-long v3, v1, v3

    if-ltz v3, :cond_57

    .line 552
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "WakeLock "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v4}, Landroid/os/PowerManager$WakeLock;->getTag()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " time out. Operation took "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ms. Thread: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 554
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 552
    invoke-static {v0, v3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_57} :catch_17

    .line 558
    .end local v1    # "duration":J
    :cond_57
    goto :goto_78

    .line 556
    :goto_58
    nop

    .line 557
    .local v1, "e":Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while releasing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/pm/PackageDexOptimizer;->mDexoptWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v3}, Landroid/os/PowerManager$WakeLock;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " lock"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 559
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_78
    return-void
.end method


# virtual methods
.method protected adjustDexoptFlags(I)I
    .registers 2
    .param p1, "dexoptFlags"    # I

    .line 573
    return p1
.end method

.method protected adjustDexoptNeeded(I)I
    .registers 2
    .param p1, "dexoptNeeded"    # I

    .line 566
    return p1
.end method

.method canOptimizePackage(Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .registers 5
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 184
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 185
    return v1

    .line 189
    :cond_e
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isDeclaredHavingCode()Z

    move-result v0

    if-nez v0, :cond_15

    .line 190
    return v1

    .line 194
    :cond_15
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isApex()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 195
    return v1

    .line 202
    :cond_1c
    iget-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInjector:Lcom/android/server/pm/PackageDexOptimizer$Injector;

    invoke-interface {v0}, Lcom/android/server/pm/PackageDexOptimizer$Injector;->getAppHibernationManagerInternal()Lcom/android/server/apphibernation/AppHibernationManagerInternal;

    move-result-object v0

    .line 203
    .local v0, "ahm":Lcom/android/server/apphibernation/AppHibernationManagerInternal;
    if-eqz v0, :cond_35

    .line 204
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/apphibernation/AppHibernationManagerInternal;->isHibernatingGlobally(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 205
    invoke-virtual {v0}, Lcom/android/server/apphibernation/AppHibernationManagerInternal;->isOatArtifactDeletionEnabled()Z

    move-result v2

    if-eqz v2, :cond_35

    .line 206
    return v1

    .line 209
    :cond_35
    const/4 v1, 0x1

    return v1
.end method

.method performDexOpt(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;[Ljava/lang/String;Lcom/android/server/pm/CompilerStats$PackageStats;Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;Lcom/android/server/pm/dex/DexoptOptions;)I
    .registers 11
    .param p1, "pkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "pkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "instructionSets"    # [Ljava/lang/String;
    .param p4, "packageStats"    # Lcom/android/server/pm/CompilerStats$PackageStats;
    .param p5, "packageUseInfo"    # Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;
    .param p6, "options"    # Lcom/android/server/pm/dex/DexoptOptions;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$LegacyDexoptDisabledException;
        }
    .end annotation

    .line 224
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    .line 228
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_49

    .line 232
    invoke-virtual {p0, p1}, Lcom/android/server/pm/PackageDexOptimizer;->canOptimizePackage(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 233
    const/4 v0, 0x0

    return v0

    .line 235
    :cond_1b
    iget-object v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v0

    .line 236
    .local v0, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_21
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/pm/PackageDexOptimizer;->acquireWakeLockLI(I)J

    move-result-wide v1
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_36

    .line 238
    .local v1, "acquireTime":J
    :try_start_29
    invoke-direct/range {p0 .. p6}, Lcom/android/server/pm/PackageDexOptimizer;->performDexOptLI(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;[Ljava/lang/String;Lcom/android/server/pm/CompilerStats$PackageStats;Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;Lcom/android/server/pm/dex/DexoptOptions;)I

    move-result v3
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_38

    .line 241
    :try_start_2d
    invoke-direct {p0, v1, v2}, Lcom/android/server/pm/PackageDexOptimizer;->releaseWakeLockLI(J)V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_36

    .line 243
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 238
    :cond_35
    return v3

    .line 235
    .end local v1    # "acquireTime":J
    :catchall_36
    move-exception v1

    goto :goto_3e

    .line 241
    .restart local v1    # "acquireTime":J
    :catchall_38
    move-exception v3

    :try_start_39
    invoke-direct {p0, v1, v2}, Lcom/android/server/pm/PackageDexOptimizer;->releaseWakeLockLI(J)V

    .line 242
    nop

    .end local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local p0    # "this":Lcom/android/server/pm/PackageDexOptimizer;
    .end local p1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p2    # "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p3    # "instructionSets":[Ljava/lang/String;
    .end local p4    # "packageStats":Lcom/android/server/pm/CompilerStats$PackageStats;
    .end local p5    # "packageUseInfo":Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;
    .end local p6    # "options":Lcom/android/server/pm/dex/DexoptOptions;
    throw v3
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_36

    .line 235
    .end local v1    # "acquireTime":J
    .restart local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local p0    # "this":Lcom/android/server/pm/PackageDexOptimizer;
    .restart local p1    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local p2    # "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p3    # "instructionSets":[Ljava/lang/String;
    .restart local p4    # "packageStats":Lcom/android/server/pm/CompilerStats$PackageStats;
    .restart local p5    # "packageUseInfo":Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;
    .restart local p6    # "options":Lcom/android/server/pm/dex/DexoptOptions;
    :goto_3e
    if-eqz v0, :cond_48

    :try_start_40
    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_48
    :goto_48
    throw v1

    .line 229
    .end local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_49
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dexopt for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " has invalid uid."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 225
    :cond_69
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "System server dexopting should be done via odrefresh"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method systemReady()V
    .registers 2

    .line 829
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/pm/PackageDexOptimizer;->mSystemReady:Z

    .line 830
    return-void
.end method
