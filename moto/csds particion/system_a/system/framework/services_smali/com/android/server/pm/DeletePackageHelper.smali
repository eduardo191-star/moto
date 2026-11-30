.class public final Lcom/android/server/pm/DeletePackageHelper;
.super Ljava/lang/Object;
.source "DeletePackageHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/DeletePackageHelper$TempUserState;
    }
.end annotation


# static fields
.field private static final DEBUG_CLEAN_APKS:Z = false

.field private static final DEBUG_SD_INSTALL:Z = false


# instance fields
.field private final mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

.field private mHbtUninstallResult:Z

.field private final mPm:Lcom/android/server/pm/PackageManagerService;

.field private mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

.field private final mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

.field private final mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;


# direct methods
.method public static synthetic $r8$lambda$7Hr_v2af0PSvgDGHaWT-s7nAcws(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/DeletePackageHelper;->lambda$deletePackageVersionedInternal$1(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    return-void
.end method

.method public static synthetic $r8$lambda$At051VPPk0B3rzESNnDqgcryRsc(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/DeletePackageHelper;->lambda$deletePackageVersionedInternal$3(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$K8jinxL8TaNMNq1r3FA2gQNwNFQ(Lcom/android/server/pm/DeletePackageHelper;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/DeletePackageHelper;->lambda$removeUnusedPackagesLPw$6(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$MC3hsuSffYYhEszBQHJvs-FTT6I(Lcom/android/server/pm/DeletePackageHelper;Ljava/lang/String;IZZJII[ILandroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V
    .registers 12

    .line 0
    invoke-direct/range {p0 .. p11}, Lcom/android/server/pm/DeletePackageHelper;->lambda$deletePackageVersionedInternal$5(Ljava/lang/String;IZZJII[ILandroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OmU3_QuZgW_Cze1CVHdRM6F2mcY(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/DeletePackageHelper;->lambda$deletePackageVersionedInternal$4(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RQQgPNIc9pnksz9sGvFB4kTgrj8(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/DeletePackageHelper;->lambda$deletePackageVersionedInternal$2(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SBXapJPgGBoMXMi6p58uHkhI7wU(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/pm/DeletePackageHelper;->lambda$deletePackageVersionedInternal$0(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/RemovePackageHelper;Lcom/android/server/pm/BroadcastHelper;)V
    .registers 5
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;
    .param p2, "removePackageHelper"    # Lcom/android/server/pm/RemovePackageHelper;
    .param p3, "broadcastHelper"    # Lcom/android/server/pm/BroadcastHelper;

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mHbtUninstallResult:Z

    .line 103
    nop

    .line 104
    invoke-static {}, Lcom/mediatek/server/MtkSystemServiceFactory;->getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/server/MtkSystemServiceFactory;->makePowerHalManager()Lcom/mediatek/server/powerhal/PowerHalManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    .line 109
    iput-object p1, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 110
    iget-object v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 111
    iput-object p2, p0, Lcom/android/server/pm/DeletePackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    .line 112
    iput-object p3, p0, Lcom/android/server/pm/DeletePackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    .line 113
    return-void
.end method

.method private deleteArtDexoptArtifacts(Ljava/lang/String;)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;

    .line 386
    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceUtils;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v0

    .line 387
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v0

    .line 389
    .local v0, "filteredSnapshot":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    :try_start_8
    invoke-static {}, Lcom/android/server/pm/DexOptHelper;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/android/server/art/ArtManagerLocal;->deleteDexoptArtifacts(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DeleteResult;
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_f} :catch_12
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_f} :catch_12
    .catchall {:try_start_8 .. :try_end_f} :catchall_10

    .line 393
    goto :goto_1d

    .line 385
    :catchall_10
    move-exception v1

    goto :goto_23

    .line 391
    :catch_12
    move-exception v1

    nop

    .line 392
    .local v1, "e":Ljava/lang/RuntimeException;
    :try_start_14
    const-string v2, "PackageManager"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_10

    .line 394
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_1d
    if-eqz v0, :cond_22

    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    .line 395
    .end local v0    # "filteredSnapshot":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    :cond_22
    return-void

    .line 385
    .restart local v0    # "filteredSnapshot":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    :goto_23
    if-eqz v0, :cond_2d

    :try_start_25
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2d
    :goto_2d
    throw v1
.end method

.method private deleteInstalledPackageLIF(Lcom/android/server/pm/PackageSetting;IZI[ILcom/android/server/pm/PackageRemovedInfo;Z)V
    .registers 20
    .param p1, "ps"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "userId"    # I
    .param p3, "deleteCodeAndResources"    # Z
    .param p4, "flags"    # I
    .param p5, "allUserHandles"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "outInfo"    # Lcom/android/server/pm/PackageRemovedInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p7, "writeSettings"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPm.mInstallLock"
        }
    .end annotation

    .line 608
    move-object v1, p0

    move-object/from16 v9, p6

    iget-object v0, v1, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 610
    :try_start_b
    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v0

    iput v0, v9, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    .line 611
    iget-object v0, v1, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    iget-object v3, v1, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 612
    invoke-virtual {v3}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v3

    iget-object v4, v1, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    .line 613
    invoke-virtual {v4}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v4
    :try_end_23
    .catchall {:try_start_b .. :try_end_23} :catchall_5f

    .line 611
    move-object v10, p1

    move-object/from16 v11, p5

    :try_start_26
    invoke-virtual {v0, v3, p1, v11, v4}, Lcom/android/server/pm/AppsFilterBase;->getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILcom/android/server/utils/WatchedArrayMap;)Landroid/util/SparseArray;

    move-result-object v0

    iput-object v0, v9, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastAllowList:Landroid/util/SparseArray;

    .line 614
    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_26 .. :try_end_2d} :catchall_5d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 617
    iget-object v2, v1, Lcom/android/server/pm/DeletePackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    move-object v3, p1

    move v4, p2

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p4

    move/from16 v8, p7

    invoke-virtual/range {v2 .. v8}, Lcom/android/server/pm/RemovePackageHelper;->removePackageDataLIF(Lcom/android/server/pm/PackageSetting;I[ILcom/android/server/pm/PackageRemovedInfo;IZ)V

    .line 621
    if-eqz p3, :cond_5c

    .line 622
    new-instance v0, Lcom/android/server/pm/CleanUpArgs;

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getName()Ljava/lang/String;

    move-result-object v2

    .line 623
    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v3

    .line 624
    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v5

    .line 623
    invoke-static {v4, v5}, Lcom/android/server/pm/InstructionSets;->getAppDexInstructionSets(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4}, Lcom/android/server/pm/CleanUpArgs;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, v9, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/CleanUpArgs;

    .line 627
    :cond_5c
    return-void

    .line 614
    :catchall_5d
    move-exception v0

    goto :goto_63

    :catchall_5f
    move-exception v0

    move-object v10, p1

    move-object/from16 v11, p5

    :goto_63
    :try_start_63
    monitor-exit v2
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_5d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method private deleteInstalledSystemPackage(Lcom/android/server/pm/DeletePackageAction;[IZ)V
    .registers 22
    .param p1, "action"    # Lcom/android/server/pm/DeletePackageAction;
    .param p2, "allUserHandles"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "writeSettings"    # Z

    .line 690
    move-object/from16 v1, p1

    move-object/from16 v10, p2

    iget v0, v1, Lcom/android/server/pm/DeletePackageAction;->mFlags:I

    .line 691
    .local v0, "flags":I
    iget-object v11, v1, Lcom/android/server/pm/DeletePackageAction;->mDeletingPs:Lcom/android/server/pm/PackageSetting;

    .line 692
    .local v11, "deletedPs":Lcom/android/server/pm/PackageSetting;
    iget-object v12, v1, Lcom/android/server/pm/DeletePackageAction;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    .line 693
    .local v12, "outInfo":Lcom/android/server/pm/PackageRemovedInfo;
    iget-object v2, v12, Lcom/android/server/pm/PackageRemovedInfo;->mOrigUsers:[I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_12

    move v2, v4

    goto :goto_13

    :cond_12
    move v2, v3

    :goto_13
    move v13, v2

    .line 694
    .local v13, "applyUserRestrictions":Z
    invoke-virtual {v11}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v14

    .line 699
    .local v14, "deletedPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    iget-object v15, v1, Lcom/android/server/pm/DeletePackageAction;->mDisabledPs:Lcom/android/server/pm/PackageSetting;

    .line 700
    .local v15, "disabledPs":Lcom/android/server/pm/PackageSetting;
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    const-string v5, "PackageManager"

    if-eqz v2, :cond_40

    .line 701
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "deleteSystemPackageLI: newPs="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v14}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " disabledPs="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 704
    :cond_40
    const-string v2, "Deleting system pkg from data partition"

    invoke-static {v5, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v2, :cond_7b

    .line 707
    if-eqz v13, :cond_7b

    .line 708
    const-string v2, "Remembering install states:"

    invoke-static {v5, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    array-length v2, v10

    :goto_51
    nop

    if-ge v3, v2, :cond_7b

    aget v6, v10, v3

    .line 710
    .local v6, "userId":I
    iget-object v7, v12, Lcom/android/server/pm/PackageRemovedInfo;->mOrigUsers:[I

    invoke-static {v7, v6}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v7

    .line 711
    .local v7, "finstalled":Z
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "   u="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " inst="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    .end local v6    # "userId":I
    .end local v7    # "finstalled":Z
    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    .line 717
    :cond_7b
    iput-boolean v4, v12, Lcom/android/server/pm/PackageRemovedInfo;->mIsRemovedPackageSystemUpdate:Z

    .line 719
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v2

    invoke-virtual {v11}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v5

    cmp-long v2, v2, v5

    if-ltz v2, :cond_98

    .line 720
    invoke-virtual {v15}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v2

    invoke-virtual {v11}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v3

    if-eq v2, v3, :cond_94

    goto :goto_98

    .line 725
    :cond_94
    or-int/2addr v0, v4

    move/from16 v16, v0

    goto :goto_9c

    .line 722
    :cond_98
    :goto_98
    and-int/lit8 v0, v0, -0x2

    move/from16 v16, v0

    .line 727
    .end local v0    # "flags":I
    .local v16, "flags":I
    :goto_9c
    move-object/from16 v9, p0

    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v17

    .line 728
    .local v17, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    const/4 v4, -0x1

    const/4 v5, 0x1

    move-object/from16 v2, p0

    move-object v3, v11

    move/from16 v6, v16

    move-object/from16 v7, p2

    move-object v8, v12

    move/from16 v9, p3

    :try_start_b2
    invoke-direct/range {v2 .. v9}, Lcom/android/server/pm/DeletePackageHelper;->deleteInstalledPackageLIF(Lcom/android/server/pm/PackageSetting;IZI[ILcom/android/server/pm/PackageRemovedInfo;Z)V
    :try_end_b5
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_bb

    .line 730
    if-eqz v17, :cond_ba

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 731
    .end local v17    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_ba
    return-void

    .line 727
    .restart local v17    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_bb
    move-exception v0

    move-object v2, v0

    if-eqz v17, :cond_c8

    :try_start_bf
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_c3

    goto :goto_c8

    :catchall_c3
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c8
    :goto_c8
    throw v2
.end method

.method private executeDeletePackageLIF(Lcom/android/server/pm/DeletePackageAction;Ljava/lang/String;Z[IZ)V
    .registers 27
    .param p1, "action"    # Lcom/android/server/pm/DeletePackageAction;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "deleteCodeAndResources"    # Z
    .param p4, "allUserHandles"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "writeSettings"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPm.mInstallLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/SystemDeleteException;
        }
    .end annotation

    .line 491
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p4

    move/from16 v13, p5

    iget-object v14, v10, Lcom/android/server/pm/DeletePackageAction;->mDeletingPs:Lcom/android/server/pm/PackageSetting;

    .line 492
    .local v14, "ps":Lcom/android/server/pm/PackageSetting;
    iget-object v15, v10, Lcom/android/server/pm/DeletePackageAction;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    .line 493
    .local v15, "outInfo":Lcom/android/server/pm/PackageRemovedInfo;
    iget-object v8, v10, Lcom/android/server/pm/DeletePackageAction;->mUser:Landroid/os/UserHandle;

    .line 494
    .local v8, "user":Landroid/os/UserHandle;
    iget v7, v10, Lcom/android/server/pm/DeletePackageAction;->mFlags:I

    .line 495
    .local v7, "flags":I
    invoke-static {v14}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemApp(Lcom/android/server/pm/pkg/PackageStateInternal;)Z

    move-result v16

    .line 498
    .local v16, "systemApp":Z
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    move-object v6, v0

    .line 499
    .local v6, "hadSuspendAppsPermission":Landroid/util/SparseBooleanArray;
    array-length v0, v12

    const/16 v17, 0x0

    move/from16 v1, v17

    :goto_21
    const/4 v5, 0x1

    if-ge v1, v0, :cond_39

    aget v2, v12, v1

    .line 500
    .local v2, "userId":I
    iget-object v3, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v4, "android.permission.SUSPEND_APPS"

    invoke-virtual {v3, v4, v11, v2}, Lcom/android/server/pm/PackageManagerService;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_31

    goto :goto_33

    :cond_31
    move/from16 v5, v17

    :goto_33
    invoke-virtual {v6, v2, v5}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 499
    .end local v2    # "userId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 504
    :cond_39
    const/4 v0, -0x1

    if-nez v8, :cond_3e

    move v1, v0

    goto :goto_42

    :cond_3e
    invoke-virtual {v8}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    :goto_42
    move v4, v1

    .line 506
    .local v4, "userId":I
    if-ne v4, v0, :cond_4a

    .line 507
    invoke-virtual {v14, v12}, Lcom/android/server/pm/PackageSetting;->queryUsersInstalledOrHasData([I)[I

    move-result-object v1

    goto :goto_4e

    .line 508
    :cond_4a
    new-array v1, v5, [I

    aput v4, v1, v17

    :goto_4e
    iput-object v1, v15, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedUsers:[I

    .line 509
    invoke-virtual {v15, v14}, Lcom/android/server/pm/PackageRemovedInfo;->populateBroadcastUsers(Lcom/android/server/pm/PackageSetting;)V

    .line 510
    and-int/lit8 v1, v7, 0x1

    if-nez v1, :cond_59

    move v1, v5

    goto :goto_5b

    :cond_59
    move/from16 v1, v17

    :goto_5b
    iput-boolean v1, v15, Lcom/android/server/pm/PackageRemovedInfo;->mDataRemoved:Z

    .line 511
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    .line 512
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getInstallSource()Lcom/android/server/pm/InstallSource;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/pm/InstallSource;->mInstallerPackageName:Ljava/lang/String;

    iput-object v1, v15, Lcom/android/server/pm/PackageRemovedInfo;->mInstallerPackageName:Ljava/lang/String;

    .line 513
    nop

    .line 514
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    if-eqz v1, :cond_7e

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7e

    move v1, v5

    goto :goto_80

    :cond_7e
    move/from16 v1, v17

    :goto_80
    iput-boolean v1, v15, Lcom/android/server/pm/PackageRemovedInfo;->mIsStaticSharedLib:Z

    .line 515
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->isExternalStorage()Z

    move-result v1

    iput-boolean v1, v15, Lcom/android/server/pm/PackageRemovedInfo;->mIsExternal:Z

    .line 516
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v1

    iput-wide v1, v15, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackageVersionCode:J

    .line 518
    if-eqz v16, :cond_94

    and-int/lit8 v1, v7, 0x4

    if-eqz v1, :cond_10b

    :cond_94
    if-eq v4, v0, :cond_10b

    .line 526
    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 527
    :try_start_9e
    invoke-direct {v9, v14, v8, v7}, Lcom/android/server/pm/DeletePackageHelper;->markPackageUninstalledForUserLPw(Lcom/android/server/pm/PackageSetting;Landroid/os/UserHandle;I)V

    .line 528
    if-nez v16, :cond_dc

    .line 530
    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 531
    invoke-virtual {v0, v11}, Lcom/android/server/pm/PackageManagerService;->shouldKeepUninstalledPackageLPr(Ljava/lang/String;)Z

    move-result v0

    .line 532
    .local v0, "keepUninstalledPackage":Z
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 533
    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v2

    .line 532
    invoke-virtual {v14, v2, v4}, Lcom/android/server/pm/PackageSetting;->isInstalledOnAnyOtherUser([II)Z

    move-result v2

    if-nez v2, :cond_b7

    if-eqz v0, :cond_b8

    :cond_b7
    goto :goto_cf

    .line 540
    :cond_b8
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v2, :cond_c6

    const-string v2, "PackageManager"

    const-string v3, "Not installed by other users, full delete"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c6

    .line 552
    .end local v0    # "keepUninstalledPackage":Z
    :catchall_c4
    move-exception v0

    goto :goto_106

    .line 541
    .restart local v0    # "keepUninstalledPackage":Z
    :cond_c6
    :goto_c6
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2, v14}, Lcom/android/server/pm/Settings;->writeKernelMappingLPr(Lcom/android/server/pm/PackageSetting;)V

    .line 542
    const/4 v2, 0x0

    .local v2, "clearPackageStateAndReturn":Z
    goto :goto_db

    .line 537
    .end local v2    # "clearPackageStateAndReturn":Z
    :goto_cf
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v2, :cond_da

    const-string v2, "PackageManager"

    const-string v3, "Still installed by other users"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    :cond_da
    const/4 v2, 0x1

    .line 544
    .end local v0    # "keepUninstalledPackage":Z
    .restart local v2    # "clearPackageStateAndReturn":Z
    :goto_db
    goto :goto_e9

    .line 549
    .end local v2    # "clearPackageStateAndReturn":Z
    :cond_dc
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v0, :cond_e7

    const-string v0, "PackageManager"

    const-string v2, "Deleting system app"

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    :cond_e7
    const/4 v0, 0x1

    move v2, v0

    .line 552
    .restart local v2    # "clearPackageStateAndReturn":Z
    :goto_e9
    monitor-exit v1
    :try_end_ea
    .catchall {:try_start_9e .. :try_end_ea} :catchall_c4

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 553
    if-eqz v2, :cond_10b

    .line 554
    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-virtual {v0, v14, v4, v7}, Lcom/android/server/pm/RemovePackageHelper;->clearPackageStateForUserLIF(Lcom/android/server/pm/PackageSetting;II)V

    .line 557
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v0

    iput v0, v15, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    .line 560
    iget-boolean v0, v15, Lcom/android/server/pm/PackageRemovedInfo;->mDataRemoved:Z

    if-eqz v0, :cond_100

    .line 561
    iput-boolean v5, v15, Lcom/android/server/pm/PackageRemovedInfo;->mIsAppIdRemoved:Z

    .line 563
    :cond_100
    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v8}, Lcom/android/server/pm/PackageManagerService;->scheduleWritePackageRestrictions(Landroid/os/UserHandle;)V

    .line 564
    return-void

    .line 552
    .end local v2    # "clearPackageStateAndReturn":Z
    :goto_106
    :try_start_106
    monitor-exit v1
    :try_end_107
    .catchall {:try_start_106 .. :try_end_107} :catchall_c4

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 570
    :cond_10b
    if-eqz v16, :cond_144

    sget-object v0, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    invoke-virtual {v0, v11}, Lcom/mediatek/server/pm/PmsExt;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_144

    .line 571
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v0, :cond_133

    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removing system package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    :cond_133
    invoke-direct {v9, v10, v12, v13}, Lcom/android/server/pm/DeletePackageHelper;->deleteInstalledSystemPackage(Lcom/android/server/pm/DeletePackageAction;[IZ)V

    .line 575
    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v10, v12, v13}, Lcom/android/server/pm/PackageManagerService;->restoreDisabledSystemPackageLIF(Lcom/android/server/pm/DeletePackageAction;[IZ)V

    move/from16 v18, v4

    move v0, v5

    move-object v10, v6

    move/from16 v19, v7

    move-object/from16 v20, v8

    goto :goto_182

    .line 577
    :cond_144
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v0, :cond_162

    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removing non-system package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    :cond_162
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->isIncremental()Z

    move-result v0

    if-eqz v0, :cond_16b

    .line 581
    invoke-direct {v9, v11}, Lcom/android/server/pm/DeletePackageHelper;->deleteArtDexoptArtifacts(Ljava/lang/String;)V

    .line 583
    :cond_16b
    move-object/from16 v1, p0

    move-object v2, v14

    move v3, v4

    move/from16 v18, v4

    .end local v4    # "userId":I
    .local v18, "userId":I
    move/from16 v4, p3

    move v0, v5

    move v5, v7

    move-object v10, v6

    .end local v6    # "hadSuspendAppsPermission":Landroid/util/SparseBooleanArray;
    .local v10, "hadSuspendAppsPermission":Landroid/util/SparseBooleanArray;
    move-object/from16 v6, p4

    move/from16 v19, v7

    .end local v7    # "flags":I
    .local v19, "flags":I
    move-object v7, v15

    move-object/from16 v20, v8

    .end local v8    # "user":Landroid/os/UserHandle;
    .local v20, "user":Landroid/os/UserHandle;
    move/from16 v8, p5

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/DeletePackageHelper;->deleteInstalledPackageLIF(Lcom/android/server/pm/PackageSetting;IZI[ILcom/android/server/pm/PackageRemovedInfo;Z)V

    .line 589
    :goto_182
    iget-object v1, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    .line 590
    .local v1, "snapshot":Lcom/android/server/pm/Computer;
    iget-object v2, v15, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedUsers:[I

    array-length v3, v2

    move/from16 v4, v17

    :goto_18d
    if-ge v4, v3, :cond_1a4

    aget v5, v2, v4

    .line 591
    .local v5, "affectedUserId":I
    invoke-virtual {v10, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v6

    if-eqz v6, :cond_1a1

    .line 592
    iget-object v6, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v6, v1, v11, v5, v0}, Lcom/android/server/pm/PackageManagerService;->unsuspendForSuspendingPackage(Lcom/android/server/pm/Computer;Ljava/lang/String;IZ)V

    .line 594
    iget-object v6, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v6, v1, v5}, Lcom/android/server/pm/PackageManagerService;->removeAllDistractingPackageRestrictions(Lcom/android/server/pm/Computer;I)V

    .line 590
    .end local v5    # "affectedUserId":I
    :cond_1a1
    add-int/lit8 v4, v4, 0x1

    goto :goto_18d

    .line 599
    :cond_1a4
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 600
    :try_start_1ac
    iget-object v3, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1bb

    goto :goto_1bd

    :cond_1bb
    move/from16 v0, v17

    :goto_1bd
    iput-boolean v0, v15, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedForAllUsers:Z

    .line 601
    monitor-exit v2
    :try_end_1c0
    .catchall {:try_start_1ac .. :try_end_1c0} :catchall_1c4

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 602
    return-void

    .line 601
    :catchall_1c4
    move-exception v0

    :try_start_1c5
    monitor-exit v2
    :try_end_1c6
    .catchall {:try_start_1c5 .. :try_end_1c6} :catchall_1c4

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method private getBlockUninstallForUsers(Lcom/android/server/pm/Computer;Ljava/lang/String;[I)[I
    .registers 9
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "userIds"    # [I

    .line 986
    sget-object v0, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    .line 987
    .local v0, "result":[I
    array-length v1, p3

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_15

    aget v3, p3, v2

    .line 988
    .local v3, "userId":I
    invoke-interface {p1, p2, v3}, Lcom/android/server/pm/Computer;->getBlockUninstallForUser(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 989
    invoke-static {v0, v3}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v0

    .line 987
    .end local v3    # "userId":I
    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 992
    :cond_15
    return-object v0
.end method

.method private isCallerAllowedToSilentlyUninstall(Lcom/android/server/pm/Computer;ILjava/lang/String;I)Z
    .registers 15
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callingUid"    # I
    .param p3, "pkgName"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 948
    invoke-static {p2}, Lcom/android/server/pm/PackageManagerServiceUtils;->isRootOrShell(I)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_66

    .line 949
    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v2, 0x3e8

    if-ne v0, v2, :cond_10

    goto :goto_66

    .line 952
    :cond_10
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 954
    .local v0, "callingUserId":I
    nop

    .line 955
    invoke-interface {p1, p3, p4}, Lcom/android/server/pm/Computer;->getInstallerPackageName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 954
    const-wide/16 v3, 0x0

    invoke-interface {p1, v2, v3, v4, v0}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v2

    if-ne p2, v2, :cond_22

    .line 956
    return v1

    .line 960
    :cond_22
    iget-object v2, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackages:[Ljava/lang/String;

    array-length v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_29
    if-ge v7, v5, :cond_38

    aget-object v8, v2, v7

    .line 961
    .local v8, "verifierPackageName":Ljava/lang/String;
    invoke-interface {p1, v8, v3, v4, v0}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v9

    if-ne p2, v9, :cond_34

    .line 962
    return v1

    .line 961
    :cond_34
    nop

    .line 960
    .end local v8    # "verifierPackageName":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_29

    .line 967
    :cond_38
    iget-object v2, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mRequiredUninstallerPackage:Ljava/lang/String;

    nop

    if-eqz v2, :cond_4a

    iget-object v2, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mRequiredUninstallerPackage:Ljava/lang/String;

    .line 968
    invoke-interface {p1, v2, v3, v4, v0}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v2

    if-ne p2, v2, :cond_4a

    .line 969
    return v1

    .line 973
    :cond_4a
    iget-object v2, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mStorageManagerPackage:Ljava/lang/String;

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mStorageManagerPackage:Ljava/lang/String;

    invoke-interface {p1, v2, v3, v4, v0}, Lcom/android/server/pm/Computer;->getPackageUid(Ljava/lang/String;JI)I

    move-result v2

    if-ne p2, v2, :cond_5b

    .line 975
    return v1

    .line 980
    :cond_5b
    const-string v2, "android.permission.MANAGE_PROFILE_AND_DEVICE_OWNERS"

    invoke-interface {p1, v2, p2}, Lcom/android/server/pm/Computer;->checkUidPermission(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_64

    goto :goto_65

    :cond_64
    move v1, v6

    :goto_65
    return v1

    .line 950
    .end local v0    # "callingUserId":I
    :cond_66
    :goto_66
    return v1
.end method

.method private isOrphaned(Lcom/android/server/pm/Computer;Ljava/lang/String;)Z
    .registers 5
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;

    .line 942
    invoke-interface {p1, p2}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 943
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v0, :cond_10

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageStateInternal;->getInstallSource()Lcom/android/server/pm/InstallSource;

    move-result-object v1

    iget-boolean v1, v1, Lcom/android/server/pm/InstallSource;->mIsOrphaned:Z

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    return v1
.end method

.method private static synthetic lambda$deletePackageVersionedInternal$0(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V
    .registers 5
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;

    .line 773
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.UNINSTALL_PACKAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 774
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "package"

    const/4 v2, 0x0

    invoke-static {v1, p0, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 775
    const-string v1, "android.content.pm.extra.CALLBACK"

    invoke-interface {p1}, Landroid/content/pm/IPackageDeleteObserver2;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/IBinder;)Landroid/content/Intent;

    .line 776
    invoke-interface {p1, v0}, Landroid/content/pm/IPackageDeleteObserver2;->onUserActionRequired(Landroid/content/Intent;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1e} :catch_1f

    .line 778
    .end local v0    # "intent":Landroid/content/Intent;
    goto :goto_20

    .line 777
    :catch_1f
    move-exception v0

    .line 779
    :goto_20
    return-void
.end method

.method private static synthetic lambda$deletePackageVersionedInternal$1(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V
    .registers 5
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;

    .line 798
    :try_start_0
    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not removing package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": has active device admin"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    const/4 v0, -0x2

    const/4 v1, 0x0

    invoke-interface {p1, p0, v0, v1}, Landroid/content/pm/IPackageDeleteObserver2;->onPackageDeleted(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_20} :catch_21

    .line 804
    goto :goto_22

    .line 802
    :catch_21
    move-exception v0

    .line 805
    :goto_22
    return-void
.end method

.method private static synthetic lambda$deletePackageVersionedInternal$2(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V
    .registers 5
    .param p0, "packageName"    # Ljava/lang/String;
    .param p1, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;

    .line 811
    :try_start_0
    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempted to delete protected package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-interface {p1, p0, v0, v1}, Landroid/content/pm/IPackageDeleteObserver2;->onPackageDeleted(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1b} :catch_1c

    .line 816
    goto :goto_1d

    .line 814
    :catch_1c
    move-exception v0

    .line 817
    :goto_1d
    return-void
.end method

.method private static synthetic lambda$deletePackageVersionedInternal$3(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V
    .registers 4
    .param p0, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;
    .param p1, "packageName"    # Ljava/lang/String;

    .line 828
    const/4 v0, -0x3

    const/4 v1, 0x0

    :try_start_2
    invoke-interface {p0, p1, v0, v1}, Landroid/content/pm/IPackageDeleteObserver2;->onPackageDeleted(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_5} :catch_6

    .line 831
    goto :goto_7

    .line 830
    :catch_6
    move-exception v0

    .line 832
    :goto_7
    return-void
.end method

.method private static synthetic lambda$deletePackageVersionedInternal$4(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V
    .registers 4
    .param p0, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;
    .param p1, "packageName"    # Ljava/lang/String;

    .line 839
    const/4 v0, -0x4

    const/4 v1, 0x0

    :try_start_2
    invoke-interface {p0, p1, v0, v1}, Landroid/content/pm/IPackageDeleteObserver2;->onPackageDeleted(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_5} :catch_6

    .line 842
    goto :goto_7

    .line 841
    :catch_6
    move-exception v0

    .line 843
    :goto_7
    return-void
.end method

.method private synthetic lambda$deletePackageVersionedInternal$5(Ljava/lang/String;IZZJII[ILandroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V
    .registers 38
    .param p1, "internalPackageName"    # Ljava/lang/String;
    .param p2, "callingUid"    # I
    .param p3, "canViewInstantApps"    # Z
    .param p4, "deleteAllUsers"    # Z
    .param p5, "versionCode"    # J
    .param p7, "userId"    # I
    .param p8, "deleteFlags"    # I
    .param p9, "users"    # [I
    .param p10, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;
    .param p11, "packageName"    # Ljava/lang/String;

    .line 856
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p7

    move-object/from16 v11, p9

    iget-object v0, v8, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v12

    .line 857
    .local v12, "innerSnapshot":Lcom/android/server/pm/Computer;
    nop

    .line 858
    invoke-interface {v12, v9}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v13

    .line 859
    .local v13, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    const/4 v0, 0x1

    .line 860
    .local v0, "doDeletePackage":Z
    const/4 v15, 0x1

    if-eqz v13, :cond_30

    .line 861
    nop

    .line 862
    invoke-static/range {p2 .. p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    invoke-interface {v13, v1}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v1

    .line 863
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageUserState;->isInstantApp()Z

    move-result v1

    .line 864
    .local v1, "targetIsInstantApp":Z
    if-eqz v1, :cond_28

    if-eqz p3, :cond_29

    :cond_28
    goto :goto_2b

    :cond_29
    const/4 v2, 0x0

    goto :goto_2c

    :goto_2b
    move v2, v15

    :goto_2c
    move v0, v2

    move/from16 v16, v0

    goto :goto_32

    .line 860
    .end local v1    # "targetIsInstantApp":Z
    :cond_30
    move/from16 v16, v0

    .line 867
    .end local v0    # "doDeletePackage":Z
    .local v16, "doDeletePackage":Z
    :goto_32
    const-string v7, "PackageManager"

    if-eqz v16, :cond_18d

    .line 868
    const-string v0, ", returnCode "

    const-string v6, "Package delete failed for user "

    if-nez p4, :cond_103

    .line 869
    const/16 v17, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p5

    move/from16 v5, p7

    move-object v14, v6

    move/from16 v6, p8

    move-object/from16 v19, v7

    move/from16 v7, v17

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    move-result v1

    .line 873
    .local v1, "returnCode":I
    if-ne v1, v15, :cond_fe

    if-eqz v13, :cond_fe

    .line 876
    iget-object v2, v8, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v2, v10, v15}, Lcom/android/server/pm/UserManagerInternal;->getProfileIds(IZ)[I

    move-result-object v7

    .line 878
    .local v7, "childUserIds":[I
    array-length v6, v7

    move/from16 v17, v1

    const/4 v5, 0x0

    .end local v1    # "returnCode":I
    .local v17, "returnCode":I
    :goto_5f
    if-ge v5, v6, :cond_f5

    aget v3, v7, v5

    .line 879
    .local v3, "childId":I
    if-ne v3, v10, :cond_6f

    move/from16 v22, v5

    move/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v7, v19

    goto/16 :goto_eb

    .line 880
    :cond_6f
    iget-object v1, v8, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v1, v3}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result v1

    if-eq v1, v10, :cond_81

    .line 881
    move/from16 v22, v5

    move/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v7, v19

    goto/16 :goto_eb

    .line 885
    :cond_81
    invoke-interface {v13, v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v1

    if-nez v1, :cond_94

    .line 886
    move/from16 v22, v5

    move/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v7, v19

    goto :goto_eb

    .line 889
    :cond_94
    iget-object v1, v8, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 890
    invoke-virtual {v1, v3}, Lcom/android/server/pm/UserManagerInternal;->getUserProperties(I)Landroid/content/pm/UserProperties;

    move-result-object v18

    .line 891
    .local v18, "userProperties":Landroid/content/pm/UserProperties;
    if-eqz v18, :cond_e3

    invoke-virtual/range {v18 .. v18}, Landroid/content/pm/UserProperties;->getDeleteAppWithParent()Z

    move-result v1

    if-eqz v1, :cond_e3

    .line 892
    const/16 v20, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v21, v3

    .end local v3    # "childId":I
    .local v21, "childId":I
    move-wide/from16 v3, p5

    move/from16 v22, v5

    move/from16 v5, v21

    move/from16 v23, v6

    move/from16 v6, p8

    move-object/from16 v24, v7

    .end local v7    # "childUserIds":[I
    .local v24, "childUserIds":[I
    move/from16 v7, v20

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    move-result v1

    .line 894
    .local v1, "returnCodeOfChild":I
    if-eq v1, v15, :cond_de

    .line 895
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, v21

    .end local v21    # "childId":I
    .restart local v3    # "childId":I
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v7, v19

    invoke-static {v7, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 897
    const/4 v2, -0x8

    move/from16 v17, v2

    .end local v17    # "returnCode":I
    .local v2, "returnCode":I
    goto :goto_eb

    .line 894
    .end local v2    # "returnCode":I
    .end local v3    # "childId":I
    .restart local v17    # "returnCode":I
    .restart local v21    # "childId":I
    :cond_de
    move-object/from16 v7, v19

    move/from16 v3, v21

    .end local v21    # "childId":I
    .restart local v3    # "childId":I
    goto :goto_eb

    .line 891
    .end local v1    # "returnCodeOfChild":I
    .end local v24    # "childUserIds":[I
    .restart local v7    # "childUserIds":[I
    :cond_e3
    move/from16 v22, v5

    move/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v7, v19

    .line 878
    .end local v3    # "childId":I
    .end local v7    # "childUserIds":[I
    .end local v18    # "userProperties":Landroid/content/pm/UserProperties;
    .restart local v24    # "childUserIds":[I
    :goto_eb
    add-int/lit8 v5, v22, 0x1

    move-object/from16 v19, v7

    move/from16 v6, v23

    move-object/from16 v7, v24

    goto/16 :goto_5f

    .end local v24    # "childUserIds":[I
    .restart local v7    # "childUserIds":[I
    :cond_f5
    move-object/from16 v24, v7

    move-object/from16 v7, v19

    .line 901
    .end local v7    # "childUserIds":[I
    move-object v4, v7

    move/from16 v1, v17

    goto/16 :goto_18f

    .line 873
    .end local v17    # "returnCode":I
    .local v1, "returnCode":I
    :cond_fe
    move-object/from16 v7, v19

    .line 931
    move-object v4, v7

    goto/16 :goto_18f

    .line 903
    .end local v1    # "returnCode":I
    :cond_103
    move-object v14, v6

    invoke-direct {v8, v12, v9, v11}, Lcom/android/server/pm/DeletePackageHelper;->getBlockUninstallForUsers(Lcom/android/server/pm/Computer;Ljava/lang/String;[I)[I

    move-result-object v6

    .line 906
    .local v6, "blockUninstallUserIds":[I
    invoke-static {v6}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v1

    if-eqz v1, :cond_126

    .line 907
    const/4 v0, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p5

    move/from16 v5, p7

    move-object v14, v6

    .end local v6    # "blockUninstallUserIds":[I
    .local v14, "blockUninstallUserIds":[I
    move/from16 v6, p8

    move-object/from16 v25, v7

    move v7, v0

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    move-result v0

    move v1, v0

    move-object/from16 v4, v25

    .local v0, "returnCode":I
    goto/16 :goto_18c

    .line 911
    .end local v0    # "returnCode":I
    .end local v14    # "blockUninstallUserIds":[I
    .restart local v6    # "blockUninstallUserIds":[I
    :cond_126
    move-object/from16 v25, v7

    move-object v7, v6

    .end local v6    # "blockUninstallUserIds":[I
    .local v7, "blockUninstallUserIds":[I
    and-int/lit8 v17, p8, -0x3

    .line 912
    .local v17, "userFlags":I
    array-length v6, v11

    const/4 v5, 0x0

    :goto_12d
    if-ge v5, v6, :cond_186

    aget v3, v11, v5

    .line 913
    .local v3, "userId1":I
    invoke-static {v7, v3}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v1

    if-nez v1, :cond_175

    .line 914
    const/16 v18, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v19, v3

    .end local v3    # "userId1":I
    .local v19, "userId1":I
    move-wide/from16 v3, p5

    move/from16 v20, v5

    move/from16 v5, v19

    move/from16 v21, v6

    move/from16 v6, v17

    move-object/from16 v22, v7

    .end local v7    # "blockUninstallUserIds":[I
    .local v22, "blockUninstallUserIds":[I
    move/from16 v7, v18

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    move-result v1

    .line 916
    .restart local v1    # "returnCode":I
    if-eq v1, v15, :cond_170

    .line 917
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, v19

    .end local v19    # "userId1":I
    .restart local v3    # "userId1":I
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v4, v25

    invoke-static {v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_17d

    .line 916
    .end local v3    # "userId1":I
    .restart local v19    # "userId1":I
    :cond_170
    move/from16 v3, v19

    move-object/from16 v4, v25

    .end local v19    # "userId1":I
    .restart local v3    # "userId1":I
    goto :goto_17d

    .line 913
    .end local v1    # "returnCode":I
    .end local v22    # "blockUninstallUserIds":[I
    .restart local v7    # "blockUninstallUserIds":[I
    :cond_175
    move/from16 v20, v5

    move/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v4, v25

    .line 912
    .end local v3    # "userId1":I
    .end local v7    # "blockUninstallUserIds":[I
    .restart local v22    # "blockUninstallUserIds":[I
    :goto_17d
    add-int/lit8 v5, v20, 0x1

    move-object/from16 v25, v4

    move/from16 v6, v21

    move-object/from16 v7, v22

    goto :goto_12d

    .line 924
    .end local v22    # "blockUninstallUserIds":[I
    .restart local v7    # "blockUninstallUserIds":[I
    :cond_186
    move-object/from16 v22, v7

    move-object/from16 v4, v25

    .end local v7    # "blockUninstallUserIds":[I
    .restart local v22    # "blockUninstallUserIds":[I
    const/4 v0, -0x4

    move v1, v0

    .line 926
    .end local v17    # "userFlags":I
    .end local v22    # "blockUninstallUserIds":[I
    .restart local v1    # "returnCode":I
    :goto_18c
    goto :goto_18f

    .line 928
    .end local v1    # "returnCode":I
    :cond_18d
    move-object v4, v7

    const/4 v1, -0x1

    .line 931
    .restart local v1    # "returnCode":I
    :goto_18f
    const/4 v0, 0x0

    move-object/from16 v2, p10

    move-object/from16 v3, p11

    :try_start_194
    invoke-interface {v2, v3, v1, v0}, Landroid/content/pm/IPackageDeleteObserver2;->onPackageDeleted(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_197
    .catch Landroid/os/RemoteException; {:try_start_194 .. :try_end_197} :catch_198

    .line 934
    goto :goto_1a0

    .line 932
    :catch_198
    move-exception v0

    move-object v5, v0

    move-object v0, v5

    .line 933
    .local v0, "e":Landroid/os/RemoteException;
    const-string v5, "Observer no longer exists."

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1a0
    iget-object v0, v8, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v15}, Lcom/android/server/pm/PackageManagerService;->schedulePruneUnusedStaticSharedLibraries(Z)V

    .line 938
    return-void
.end method

.method private synthetic lambda$removeUnusedPackagesLPw$6(Ljava/lang/String;I)V
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 1055
    const/4 v5, 0x0

    const/4 v6, 0x1

    const-wide/16 v2, -0x1

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageX(Ljava/lang/String;JIIZ)I

    return-void
.end method

.method private markPackageUninstalledForUserLPw(Lcom/android/server/pm/PackageSetting;Landroid/os/UserHandle;I)V
    .registers 37
    .param p1, "ps"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "user"    # Landroid/os/UserHandle;
    .param p3, "flags"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPm.mLock"
        }
    .end annotation

    .line 631
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    const/4 v1, 0x0

    if-eqz p2, :cond_e

    invoke-virtual/range {p2 .. p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_f

    :cond_e
    goto :goto_19

    .line 633
    :cond_f
    const/4 v3, 0x1

    new-array v3, v3, [I

    invoke-virtual/range {p2 .. p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    aput v4, v3, v1

    goto :goto_1f

    .line 632
    :goto_19
    iget-object v3, v0, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v3}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v3

    .line 633
    :goto_1f
    move-object v15, v3

    .line 634
    .local v15, "userIds":[I
    array-length v14, v15

    :goto_21
    if-ge v1, v14, :cond_df

    aget v13, v15, v1

    .line 635
    .local v13, "nextUserId":I
    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v3, :cond_4b

    .line 636
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Marking package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " uninstalled for user:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PackageManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    :cond_4b
    const/4 v3, 0x0

    .line 642
    .local v3, "enabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 643
    .local v4, "disabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    and-int/lit8 v5, p3, 0x1

    if-eqz v5, :cond_72

    .line 644
    new-instance v5, Landroid/util/ArraySet;

    .line 645
    invoke-virtual {v2, v13}, Lcom/android/server/pm/PackageSetting;->readUserState(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v6

    invoke-interface {v6}, Lcom/android/server/pm/pkg/PackageUserState;->getEnabledComponents()Landroid/util/ArraySet;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    move-object v3, v5

    .line 646
    new-instance v5, Landroid/util/ArraySet;

    .line 647
    invoke-virtual {v2, v13}, Lcom/android/server/pm/PackageSetting;->readUserState(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v6

    invoke-interface {v6}, Lcom/android/server/pm/pkg/PackageUserState;->getDisabledComponents()Landroid/util/ArraySet;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    move-object v4, v5

    move-object/from16 v27, v3

    move-object/from16 v28, v4

    goto :goto_76

    .line 643
    :cond_72
    move-object/from16 v27, v3

    move-object/from16 v28, v4

    .line 652
    .end local v3    # "enabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v4    # "disabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v27, "enabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .local v28, "disabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    :goto_76
    and-int/lit8 v3, p3, 0x1

    if-nez v3, :cond_7e

    .line 653
    const/4 v3, 0x0

    move-object/from16 v26, v3

    goto :goto_88

    .line 654
    :cond_7e
    invoke-interface {v2, v13}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageUserState;->getArchiveState()Lcom/android/server/pm/pkg/ArchiveState;

    move-result-object v3

    move-object/from16 v26, v3

    :goto_88
    nop

    .line 658
    .local v26, "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    and-int/lit8 v3, p3, 0x1

    if-nez v3, :cond_92

    .line 659
    const-wide/16 v3, 0x0

    move-wide/from16 v23, v3

    goto :goto_9c

    .line 660
    :cond_92
    invoke-interface {v2, v13}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageUserState;->getFirstInstallTimeMillis()J

    move-result-wide v3

    move-wide/from16 v23, v3

    :goto_9c
    nop

    .line 662
    .local v23, "firstInstallTime":J
    nop

    .line 663
    invoke-virtual {v2, v13}, Lcom/android/server/pm/PackageSetting;->getCeDataInode(I)J

    move-result-wide v3

    .line 664
    invoke-virtual {v2, v13}, Lcom/android/server/pm/PackageSetting;->getDeDataInode(I)J

    move-result-wide v5

    .line 662
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    move/from16 v29, v13

    .end local v13    # "nextUserId":I
    .local v29, "nextUserId":I
    move-object/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v30, v14

    move/from16 v14, v16

    move-object/from16 v31, v15

    .end local v15    # "userIds":[I
    .local v31, "userIds":[I
    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x0

    move/from16 v32, v1

    move-object/from16 v1, p1

    move/from16 v2, v29

    move-object/from16 v17, v27

    move-object/from16 v18, v28

    invoke-virtual/range {v1 .. v26}, Lcom/android/server/pm/PackageSetting;->setUserState(IJJIZZZZILandroid/util/ArrayMap;ZZLjava/lang/String;Landroid/util/ArraySet;Landroid/util/ArraySet;IILjava/lang/String;Ljava/lang/String;JILcom/android/server/pm/pkg/ArchiveState;)V

    .line 634
    .end local v23    # "firstInstallTime":J
    .end local v26    # "archiveState":Lcom/android/server/pm/pkg/ArchiveState;
    .end local v27    # "enabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v28    # "disabledComponents":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/String;>;"
    .end local v29    # "nextUserId":I
    add-int/lit8 v1, v32, 0x1

    move-object/from16 v2, p1

    move/from16 v14, v30

    move-object/from16 v15, v31

    goto/16 :goto_21

    .line 685
    .end local v31    # "userIds":[I
    .restart local v15    # "userIds":[I
    :cond_df
    iget-object v1, v0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Lcom/android/server/pm/Settings;->writeKernelMappingLPr(Lcom/android/server/pm/PackageSetting;)V

    .line 686
    return-void
.end method

.method public static mayDeletePackageLocked(Lcom/android/server/pm/PackageRemovedInfo;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;ILandroid/os/UserHandle;)Lcom/android/server/pm/DeletePackageAction;
    .registers 16
    .param p0, "outInfo"    # Lcom/android/server/pm/PackageRemovedInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "ps"    # Lcom/android/server/pm/PackageSetting;
    .param p2, "disabledPs"    # Lcom/android/server/pm/PackageSetting;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "user"    # Landroid/os/UserHandle;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 456
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 457
    return-object v0

    .line 459
    :cond_4
    invoke-static {p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemApp(Lcom/android/server/pm/pkg/PackageStateInternal;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 460
    and-int/lit8 v1, p3, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_12

    move v1, v3

    goto :goto_13

    :cond_12
    move v1, v2

    .line 461
    .local v1, "deleteSystem":Z
    :goto_13
    if-eqz p4, :cond_1c

    .line 462
    invoke-virtual {p4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1d

    :cond_1c
    move v2, v3

    .line 464
    .local v2, "deleteAllUsers":Z
    :cond_1d
    sget-object v3, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    iget-object v4, p1, Lcom/android/server/pm/PackageSetting;->pkg:Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    invoke-interface {v4}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/server/pm/PmsExt;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4e

    if-eqz v1, :cond_2f

    if-eqz v2, :cond_4e

    :cond_2f
    if-nez p2, :cond_4e

    .line 466
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Attempt to delete removable system package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/android/server/pm/PackageSetting;->pkg:Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    .line 467
    invoke-interface {v4}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 466
    const-string v4, "PackageManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    return-object v0

    .line 474
    .end local v1    # "deleteSystem":Z
    .end local v2    # "deleteAllUsers":Z
    :cond_4e
    new-instance v0, Lcom/android/server/pm/DeletePackageAction;

    move-object v5, v0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p0

    move v9, p3

    move-object v10, p4

    invoke-direct/range {v5 .. v10}, Lcom/android/server/pm/DeletePackageAction;-><init>(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageRemovedInfo;ILandroid/os/UserHandle;)V

    return-object v0
.end method


# virtual methods
.method public deleteExistingPackageAsUser(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;I)V
    .registers 15
    .param p1, "versionedPackage"    # Landroid/content/pm/VersionedPackage;
    .param p2, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;
    .param p3, "userId"    # I

    .line 1064
    iget-object v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DELETE_PACKAGES"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1066
    invoke-static {p1}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1067
    invoke-static {p2}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1068
    invoke-virtual {p1}, Landroid/content/pm/VersionedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 1069
    .local v7, "packageName":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v8

    .line 1071
    .local v8, "versionCode":J
    const/4 v1, 0x0

    .line 1072
    .local v1, "installedForUsersCount":I
    iget-object v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v3

    .line 1074
    :try_start_21
    iget-object v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 1075
    invoke-interface {v0, v7, v8, v9}, Lcom/android/server/pm/Computer;->resolveInternalPackageName(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    .line 1076
    .local v0, "internalPkgName":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4, v0}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v4

    .line 1077
    .local v4, "ps":Lcom/android/server/pm/PackageSetting;
    const/4 v5, 0x1

    if-eqz v4, :cond_45

    .line 1078
    iget-object v6, p0, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v6}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v6

    invoke-virtual {v4, v6, v5}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v6

    .line 1080
    .local v6, "installedUsers":[I
    array-length v10, v6
    :try_end_41
    .catchall {:try_start_21 .. :try_end_41} :catchall_43

    move v1, v10

    goto :goto_46

    .line 1082
    .end local v0    # "internalPkgName":Ljava/lang/String;
    .end local v4    # "ps":Lcom/android/server/pm/PackageSetting;
    .end local v6    # "installedUsers":[I
    :catchall_43
    move-exception v0

    goto :goto_5f

    .line 1077
    .restart local v0    # "internalPkgName":Ljava/lang/String;
    .restart local v4    # "ps":Lcom/android/server/pm/PackageSetting;
    :cond_45
    move v10, v1

    .line 1082
    .end local v0    # "internalPkgName":Ljava/lang/String;
    .end local v1    # "installedForUsersCount":I
    .end local v4    # "ps":Lcom/android/server/pm/PackageSetting;
    .local v10, "installedForUsersCount":I
    :goto_46
    :try_start_46
    monitor-exit v3
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_5d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 1084
    if-le v10, v5, :cond_56

    .line 1085
    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageVersionedInternal(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;IIZ)V

    goto :goto_5c

    .line 1088
    :cond_56
    const/4 v0, -0x1

    :try_start_57
    invoke-interface {p2, v7, v0, v2}, Landroid/content/pm/IPackageDeleteObserver2;->onPackageDeleted(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_57 .. :try_end_5a} :catch_5b

    .line 1091
    goto :goto_5c

    .line 1090
    :catch_5b
    move-exception v0

    .line 1093
    :goto_5c
    return-void

    .line 1082
    :catchall_5d
    move-exception v0

    move v1, v10

    .end local v10    # "installedForUsersCount":I
    .restart local v1    # "installedForUsersCount":I
    :goto_5f
    :try_start_5f
    monitor-exit v3
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_43

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method public deletePackageLIF(Ljava/lang/String;Landroid/os/UserHandle;Z[IILcom/android/server/pm/PackageRemovedInfo;Z)Z
    .registers 22
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "user"    # Landroid/os/UserHandle;
    .param p3, "deleteCodeAndResources"    # Z
    .param p4, "allUserHandles"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "flags"    # I
    .param p6, "outInfo"    # Lcom/android/server/pm/PackageRemovedInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p7, "writeSettings"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPm.mInstallLock"
        }
    .end annotation

    .line 405
    move-object v7, p0

    move-object v8, p1

    move-object/from16 v9, p2

    iget-object v0, v7, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 406
    :try_start_c
    iget-object v0, v7, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    .line 407
    .local v0, "ps":Lcom/android/server/pm/PackageSetting;
    const/4 v10, 0x0

    if-nez v0, :cond_3e

    .line 408
    sget-boolean v2, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v2, :cond_39

    .line 409
    const-string v2, "PackageManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Attempted to remove non-existent package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    .line 431
    .end local v0    # "ps":Lcom/android/server/pm/PackageSetting;
    :catchall_32
    move-exception v0

    move/from16 v11, p5

    move-object/from16 v12, p6

    goto/16 :goto_e5

    .line 411
    .restart local v0    # "ps":Lcom/android/server/pm/PackageSetting;
    :cond_39
    :goto_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_c .. :try_end_3a} :catchall_32

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v10

    .line 413
    :cond_3e
    :try_start_3e
    iget-object v2, v7, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2, v0}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2

    .line 416
    .local v2, "disabledPs":Lcom/android/server/pm/PackageSetting;
    sget-boolean v3, Landroid/os/Build;->MTK_HBT_SUPPORT:Z

    nop

    if-eqz v3, :cond_5e

    .line 417
    nop

    .line 420
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v3

    .line 421
    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbiLegacy()Ljava/lang/String;

    move-result-object v4

    .line 419
    invoke-static {v3, v4}, Lcom/android/server/pm/InstructionSets;->getAppDexInstructionSets(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 417
    invoke-static {p1, v3}, Lcom/mediatek/server/pm/hbtpackage/HBTPackage;->HBTcheckUninstall(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v7, Lcom/android/server/pm/DeletePackageHelper;->mHbtUninstallResult:Z

    .line 424
    :cond_5e
    invoke-static {v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->isSystemApp(Lcom/android/server/pm/pkg/PackageStateInternal;)Z

    move-result v3

    if-eqz v3, :cond_89

    iget-object v3, v7, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v4, "android.permission.CONTROL_KEYGUARD"

    .line 425
    invoke-virtual {v3, v4, p1, v10}, Lcom/android/server/pm/PackageManagerService;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_89

    .line 427
    const-string v3, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Attempt to delete keyguard system package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    monitor-exit v1
    :try_end_85
    .catchall {:try_start_3e .. :try_end_85} :catchall_32

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v10

    .line 430
    :cond_89
    move/from16 v11, p5

    move-object/from16 v12, p6

    :try_start_8d
    invoke-static {v12, v0, v2, v11, v9}, Lcom/android/server/pm/DeletePackageHelper;->mayDeletePackageLocked(Lcom/android/server/pm/PackageRemovedInfo;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;ILandroid/os/UserHandle;)Lcom/android/server/pm/DeletePackageAction;

    move-result-object v3

    move-object v13, v3

    .line 431
    .end local v0    # "ps":Lcom/android/server/pm/PackageSetting;
    .end local v2    # "disabledPs":Lcom/android/server/pm/PackageSetting;
    .local v13, "action":Lcom/android/server/pm/DeletePackageAction;
    monitor-exit v1
    :try_end_93
    .catchall {:try_start_8d .. :try_end_93} :catchall_e4

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 432
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v0, :cond_b8

    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deletePackageLI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    :cond_b8
    if-nez v13, :cond_c6

    .line 434
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v0, :cond_c5

    const-string v0, "PackageManager"

    const-string v1, "deletePackageLI: action was null"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    :cond_c5
    return v10

    .line 439
    :cond_c6
    move-object v1, p0

    move-object v2, v13

    move-object v3, p1

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p7

    :try_start_cf
    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/DeletePackageHelper;->executeDeletePackageLIF(Lcom/android/server/pm/DeletePackageAction;Ljava/lang/String;Z[IZ)V
    :try_end_d2
    .catch Lcom/android/server/pm/SystemDeleteException; {:try_start_cf .. :try_end_d2} :catch_d5

    .line 444
    nop

    .line 445
    const/4 v0, 0x1

    return v0

    .line 441
    :catch_d5
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .line 442
    .local v0, "e":Lcom/android/server/pm/SystemDeleteException;
    sget-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v1, :cond_e3

    const-string v1, "PackageManager"

    const-string v2, "deletePackageLI: system deletion failure"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 443
    :cond_e3
    return v10

    .line 431
    .end local v0    # "e":Lcom/android/server/pm/SystemDeleteException;
    .end local v13    # "action":Lcom/android/server/pm/DeletePackageAction;
    :catchall_e4
    move-exception v0

    :goto_e5
    :try_start_e5
    monitor-exit v1
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_e4

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0
.end method

.method public deletePackageVersionedInternal(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;IIZ)V
    .registers 34
    .param p1, "versionedPackage"    # Landroid/content/pm/VersionedPackage;
    .param p2, "observer"    # Landroid/content/pm/IPackageDeleteObserver2;
    .param p3, "userId"    # I
    .param p4, "deleteFlags"    # I
    .param p5, "allowSilentUninstall"    # Z

    .line 736
    move-object/from16 v14, p0

    move-object/from16 v15, p2

    move/from16 v13, p3

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v12

    .line 737
    .local v12, "callingUid":I
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DELETE_PACKAGES"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 739
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v11

    .line 740
    .local v11, "snapshot":Lcom/android/server/pm/Computer;
    invoke-interface {v11, v12, v13}, Lcom/android/server/pm/Computer;->canViewInstantApps(II)Z

    move-result v16

    .line 741
    .local v16, "canViewInstantApps":Z
    invoke-static/range {p1 .. p1}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 742
    invoke-static/range {p2 .. p2}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 743
    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v3

    const-wide v7, 0x7fffffffffffffffL

    const-string/jumbo v9, "versionCode must be >= -1"

    const-wide/16 v5, -0x1

    invoke-static/range {v3 .. v9}, Lcom/android/internal/util/Preconditions;->checkArgumentInRange(JJJLjava/lang/String;)J

    .line 747
    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/VersionedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 748
    .local v10, "packageName":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v7

    .line 751
    .local v7, "versionCode":J
    :try_start_3d
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v1, Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 752
    invoke-virtual {v0, v10}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isBaseOfLockedTask(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 753
    const/4 v0, -0x7

    invoke-interface {v15, v10, v0, v2}, Landroid/content/pm/IPackageDeleteObserver2;->onPackageDeleted(Ljava/lang/String;ILjava/lang/String;)V

    .line 755
    const-string v0, "127605586"

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x534e4554

    invoke-static {v1, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_66} :catch_67

    .line 756
    return-void

    .line 758
    :catch_67
    move-exception v0

    goto :goto_6a

    .line 760
    :cond_69
    goto :goto_6e

    .line 758
    :goto_6a
    nop

    .line 759
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 763
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_6e
    nop

    .line 764
    invoke-interface {v11, v10, v7, v8}, Lcom/android/server/pm/Computer;->resolveInternalPackageName(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v9

    .line 766
    .local v9, "internalPackageName":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 767
    .local v6, "uid":I
    invoke-direct {v14, v11, v9}, Lcom/android/server/pm/DeletePackageHelper;->isOrphaned(Lcom/android/server/pm/Computer;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    if-nez p5, :cond_92

    .line 769
    invoke-direct {v14, v11, v6, v9, v13}, Lcom/android/server/pm/DeletePackageHelper;->isCallerAllowedToSilentlyUninstall(Lcom/android/server/pm/Computer;ILjava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_92

    .line 771
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, v10, v15}, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 780
    return-void

    .line 782
    :cond_92
    and-int/lit8 v0, p4, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_9a

    move v0, v2

    goto :goto_9b

    :cond_9a
    move v0, v1

    :goto_9b
    move v5, v0

    .line 783
    .local v5, "deleteAllUsers":Z
    if-eqz v5, :cond_a5

    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v0

    goto :goto_a9

    :cond_a5
    new-array v0, v2, [I

    aput v13, v0, v1

    :goto_a9
    move-object v4, v0

    .line 784
    .local v4, "users":[I
    invoke-static {v6}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    if-ne v0, v13, :cond_b5

    if-eqz v5, :cond_cf

    array-length v0, v4

    if-le v0, v2, :cond_cf

    .line 785
    :cond_b5
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deletePackage for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 790
    :cond_cf
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v17

    .line 794
    .local v17, "token":J
    :try_start_d3
    array-length v0, v4
    :try_end_d4
    .catchall {:try_start_d3 .. :try_end_d4} :catchall_1c2

    :goto_d4
    if-ge v1, v0, :cond_121

    :try_start_d6
    aget v2, v4, v1

    .line 795
    .local v2, "user":I
    iget-object v3, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v3, v10, v2}, Lcom/android/server/pm/PackageManagerService;->isPackageDeviceAdmin(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_103

    .line 796
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda1;

    invoke-direct {v1, v10, v15}, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_ec
    .catchall {:try_start_d6 .. :try_end_ec} :catchall_f0

    .line 822
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 806
    return-void

    .line 822
    .end local v2    # "user":I
    :catchall_f0
    move-exception v0

    move-object/from16 v19, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move-wide/from16 v22, v7

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    move-object/from16 v26, v11

    move/from16 v27, v12

    goto/16 :goto_1d3

    .line 808
    .restart local v2    # "user":I
    :cond_103
    :try_start_103
    iget-object v3, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mProtectedPackages:Lcom/android/server/pm/ProtectedPackages;

    invoke-virtual {v3, v2, v10}, Lcom/android/server/pm/ProtectedPackages;->isPackageDataProtected(ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11d

    .line 809
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda2;

    invoke-direct {v1, v10, v15}, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_119
    .catchall {:try_start_103 .. :try_end_119} :catchall_f0

    .line 822
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 818
    return-void

    .line 808
    :cond_11d
    nop

    .line 794
    .end local v2    # "user":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_d4

    .line 822
    :cond_121
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 823
    nop

    .line 825
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string/jumbo v1, "no_uninstall_apps"

    invoke-virtual {v0, v13, v1}, Lcom/android/server/pm/PackageManagerService;->isUserRestricted(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13d

    .line 826
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda3;

    invoke-direct {v1, v15, v10}, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda3;-><init>(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 833
    return-void

    .line 836
    :cond_13d
    if-nez v5, :cond_152

    invoke-interface {v11, v9, v13}, Lcom/android/server/pm/Computer;->getBlockUninstallForUser(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_152

    .line 837
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda4;

    invoke-direct {v1, v15, v10}, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda4;-><init>(Landroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 844
    return-void

    .line 847
    :cond_152
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v0, :cond_191

    .line 848
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deletePackageAsUser: pkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " user="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " deleteAllUsers: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 850
    const-wide/16 v1, -0x1

    cmp-long v1, v7, v1

    if-nez v1, :cond_181

    .line 851
    const-string v1, "VERSION_CODE_HIGHEST"

    goto :goto_185

    :cond_181
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_185
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 848
    const-string v1, "PackageManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 854
    :cond_191
    iget-object v0, v14, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda5;

    move-object v1, v3

    move-object/from16 v2, p0

    move-object v14, v3

    move-object v3, v9

    move-object/from16 v19, v4

    .end local v4    # "users":[I
    .local v19, "users":[I
    move v4, v12

    move/from16 v20, v5

    .end local v5    # "deleteAllUsers":Z
    .local v20, "deleteAllUsers":Z
    move/from16 v5, v16

    move/from16 v21, v6

    .end local v6    # "uid":I
    .local v21, "uid":I
    move/from16 v6, v20

    move-wide/from16 v22, v7

    .end local v7    # "versionCode":J
    .local v22, "versionCode":J
    move-object/from16 v24, v9

    .end local v9    # "internalPackageName":Ljava/lang/String;
    .local v24, "internalPackageName":Ljava/lang/String;
    move/from16 v9, p3

    move-object/from16 v25, v10

    .end local v10    # "packageName":Ljava/lang/String;
    .local v25, "packageName":Ljava/lang/String;
    move/from16 v10, p4

    move-object/from16 v26, v11

    .end local v11    # "snapshot":Lcom/android/server/pm/Computer;
    .local v26, "snapshot":Lcom/android/server/pm/Computer;
    move-object/from16 v11, v19

    move/from16 v27, v12

    .end local v12    # "callingUid":I
    .local v27, "callingUid":I
    move-object/from16 v12, p2

    move-object/from16 v13, v25

    invoke-direct/range {v1 .. v13}, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/pm/DeletePackageHelper;Ljava/lang/String;IZZJII[ILandroid/content/pm/IPackageDeleteObserver2;Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 939
    return-void

    .line 822
    .end local v19    # "users":[I
    .end local v20    # "deleteAllUsers":Z
    .end local v21    # "uid":I
    .end local v22    # "versionCode":J
    .end local v24    # "internalPackageName":Ljava/lang/String;
    .end local v25    # "packageName":Ljava/lang/String;
    .end local v26    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v27    # "callingUid":I
    .restart local v4    # "users":[I
    .restart local v5    # "deleteAllUsers":Z
    .restart local v6    # "uid":I
    .restart local v7    # "versionCode":J
    .restart local v9    # "internalPackageName":Ljava/lang/String;
    .restart local v10    # "packageName":Ljava/lang/String;
    .restart local v11    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v12    # "callingUid":I
    :catchall_1c2
    move-exception v0

    move-object/from16 v19, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move-wide/from16 v22, v7

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    move-object/from16 v26, v11

    move/from16 v27, v12

    .end local v4    # "users":[I
    .end local v5    # "deleteAllUsers":Z
    .end local v6    # "uid":I
    .end local v7    # "versionCode":J
    .end local v9    # "internalPackageName":Ljava/lang/String;
    .end local v10    # "packageName":Ljava/lang/String;
    .end local v11    # "snapshot":Lcom/android/server/pm/Computer;
    .end local v12    # "callingUid":I
    .restart local v19    # "users":[I
    .restart local v20    # "deleteAllUsers":Z
    .restart local v21    # "uid":I
    .restart local v22    # "versionCode":J
    .restart local v24    # "internalPackageName":Ljava/lang/String;
    .restart local v25    # "packageName":Ljava/lang/String;
    .restart local v26    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local v27    # "callingUid":I
    :goto_1d3
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 823
    throw v0
.end method

.method public deletePackageX(Ljava/lang/String;JIIZ)I
    .registers 37
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "versionCode"    # J
    .param p4, "userId"    # I
    .param p5, "deleteFlags"    # I
    .param p6, "removedBySystem"    # Z

    .line 134
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-wide/from16 v11, p2

    move/from16 v13, p4

    move/from16 v14, p5

    new-instance v0, Lcom/android/server/pm/PackageRemovedInfo;

    invoke-direct {v0}, Lcom/android/server/pm/PackageRemovedInfo;-><init>()V

    move-object v15, v0

    .line 137
    .local v15, "info":Lcom/android/server/pm/PackageRemovedInfo;
    and-int/lit8 v0, v14, 0x2

    const/4 v8, -0x1

    if-eqz v0, :cond_17

    .line 138
    move v0, v8

    goto :goto_18

    :cond_17
    move v0, v13

    :goto_18
    move v7, v0

    .line 152
    .local v7, "removeUser":I
    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1

    .line 153
    :try_start_21
    iget-object v0, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    .line 154
    .local v0, "computer":Lcom/android/server/pm/Computer;
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2, v10}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_644

    move-object v6, v2

    .line 155
    .local v6, "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    if-nez v6, :cond_52

    .line 156
    :try_start_32
    const-string v2, "PackageManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Not removing non-existent package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_32 .. :try_end_49} :catchall_4d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v8

    .line 258
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :catchall_4d
    move-exception v0

    move v2, v7

    move-object v11, v9

    goto/16 :goto_648

    .line 160
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :cond_52
    const-wide/16 v2, -0x1

    cmp-long v2, v11, v2

    if-eqz v2, :cond_8f

    .line 161
    :try_start_58
    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v2

    cmp-long v2, v2, v11

    if-eqz v2, :cond_8f

    .line 162
    const-string v2, "PackageManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Not removing package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " with versionCode "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " != "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 162
    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_58 .. :try_end_8b} :catchall_4d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    return v8

    .line 167
    :cond_8f
    :try_start_8f
    invoke-static {v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->isUpdatedSystemApp(Lcom/android/server/pm/pkg/PackageStateInternal;)Z

    move-result v2
    :try_end_93
    .catchall {:try_start_8f .. :try_end_93} :catchall_644

    if-eqz v2, :cond_ea

    and-int/lit8 v2, v14, 0x4

    if-nez v2, :cond_ea

    .line 169
    :try_start_99
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v2, v13}, Lcom/android/server/pm/UserManagerInternal;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v2

    .line 170
    .local v2, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v2, :cond_b9

    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v3

    if-nez v3, :cond_ea

    iget-object v3, v9, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    iget-object v4, v9, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 171
    invoke-virtual {v4, v13}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result v4

    .line 170
    invoke-virtual {v3, v4}, Lcom/android/server/pm/UserManagerInternal;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v3

    .line 171
    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isAdmin()Z

    move-result v3

    if-nez v3, :cond_ea

    .line 172
    :cond_b9
    const-string v3, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Not removing package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " as only admin user (or their profile) may downgrade system apps"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    const-string v3, "170646036"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4, v10}, [Ljava/lang/Object;

    move-result-object v3

    const v4, 0x534e4554

    invoke-static {v4, v3}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 175
    monitor-exit v1
    :try_end_e5
    .catchall {:try_start_99 .. :try_end_e5} :catchall_4d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    const/4 v1, -0x3

    return v1

    .line 179
    .end local v2    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_ea
    :try_start_ea
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2, v10}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2

    move-object/from16 v22, v2

    .line 182
    .local v22, "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v2, v10}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/AndroidPackage;

    move-object v5, v2

    .line 184
    .local v5, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    iget-object v2, v9, Lcom/android/server/pm/DeletePackageHelper;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v2
    :try_end_105
    .catchall {:try_start_ea .. :try_end_105} :catchall_644

    move-object v4, v2

    .line 186
    .local v4, "allUsers":[I
    const/16 v23, 0x0

    if-eqz v5, :cond_220

    .line 187
    const/4 v2, 0x0

    .line 188
    .local v2, "libraryInfo":Landroid/content/pm/SharedLibraryInfo;
    :try_start_10b
    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_125

    .line 189
    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v3

    .line 190
    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getStaticSharedLibraryVersion()J

    move-result-wide v8

    .line 189
    invoke-interface {v0, v3, v8, v9}, Lcom/android/server/pm/Computer;->getSharedLibraryInfo(Ljava/lang/String;J)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v3

    move-object v2, v3

    goto :goto_139

    .line 258
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .end local v2    # "libraryInfo":Landroid/content/pm/SharedLibraryInfo;
    .end local v4    # "allUsers":[I
    .end local v5    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    :catchall_11f
    move-exception v0

    move-object/from16 v11, p0

    move v2, v7

    goto/16 :goto_648

    .line 191
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v2    # "libraryInfo":Landroid/content/pm/SharedLibraryInfo;
    .restart local v4    # "allUsers":[I
    .restart local v5    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    :cond_125
    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_139

    .line 192
    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v3

    .line 193
    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getSdkLibVersionMajor()I

    move-result v8

    int-to-long v8, v8

    .line 192
    invoke-interface {v0, v3, v8, v9}, Lcom/android/server/pm/Computer;->getSharedLibraryInfo(Ljava/lang/String;J)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v3

    move-object v2, v3

    .line 196
    :cond_139
    :goto_139
    if-eqz v2, :cond_21d

    .line 197
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->sdkLibIndependence()Z

    move-result v3

    .line 198
    .local v3, "flagSdkLibIndependence":Z
    array-length v8, v4

    move/from16 v9, v23

    :goto_142
    if-ge v9, v8, :cond_21a

    aget v16, v4, v9

    move/from16 v25, v16

    .line 199
    .local v25, "currUserId":I
    move/from16 v26, v8

    const/4 v8, -0x1

    if-eq v7, v8, :cond_155

    move/from16 v8, v25

    .end local v25    # "currUserId":I
    .local v8, "currUserId":I
    if-eq v7, v8, :cond_157

    .line 200
    move-object/from16 v16, v0

    goto/16 :goto_20e

    .line 199
    .end local v8    # "currUserId":I
    .restart local v25    # "currUserId":I
    :cond_155
    move/from16 v8, v25

    .line 202
    .end local v25    # "currUserId":I
    .restart local v8    # "currUserId":I
    :cond_157
    const-wide/32 v18, 0x402000

    const/16 v20, 0x3e8

    move-object/from16 v16, v0

    move-object/from16 v17, v2

    move/from16 v21, v8

    invoke-interface/range {v16 .. v21}, Lcom/android/server/pm/Computer;->getPackagesUsingSharedLibrary(Landroid/content/pm/SharedLibraryInfo;JII)Landroid/util/Pair;

    move-result-object v16

    move-object/from16 v17, v16

    .line 204
    .local v17, "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    move-object/from16 v16, v0

    move-object/from16 v0, v17

    .end local v17    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .local v0, "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .local v16, "computer":Lcom/android/server/pm/Computer;
    iget-object v11, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    .line 205
    .local v11, "libClientPackages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/VersionedPackage;>;"
    iget-object v12, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    .line 208
    .local v12, "libClientOptional":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    const/16 v17, 0x0

    .line 212
    .local v17, "allowLibIndependence":Z
    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v18

    if-eqz v18, :cond_1b8

    .line 213
    invoke-static {v11}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v18

    if-nez v18, :cond_1b5

    .line 214
    invoke-static {v12}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v18

    if-nez v18, :cond_1b2

    .line 215
    move-object/from16 v18, v0

    .end local v0    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .local v18, "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-ne v0, v13, :cond_1ba

    if-eqz v3, :cond_1ba

    .line 217
    const/16 v17, 0x1

    .line 218
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_199
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    if-ge v0, v13, :cond_1ba

    .line 219
    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    .line 220
    .local v13, "usesSdkLibOptional":Z
    if-nez v13, :cond_1ae

    .line 221
    const/16 v17, 0x0

    .line 222
    goto :goto_1ba

    .line 220
    :cond_1ae
    nop

    .line 218
    .end local v13    # "usesSdkLibOptional":Z
    add-int/lit8 v0, v0, 0x1

    goto :goto_199

    .line 214
    .end local v18    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .local v0, "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    :cond_1b2
    move-object/from16 v18, v0

    .end local v0    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v18    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    goto :goto_1ba

    .line 213
    .end local v18    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v0    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    :cond_1b5
    move-object/from16 v18, v0

    .end local v0    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v18    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    goto :goto_1ba

    .line 212
    .end local v18    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v0    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    :cond_1b8
    move-object/from16 v18, v0

    .line 226
    .end local v0    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    .restart local v18    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    :cond_1ba
    :goto_1ba
    invoke-static {v11}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_20c

    if-nez v17, :cond_20c

    .line 227
    const-string v0, "PackageManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Not removing package "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Lcom/android/server/pm/pkg/AndroidPackage;->getManifestPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " hosting lib "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " version "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    move-object/from16 v19, v12

    .end local v12    # "libClientOptional":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    .local v19, "libClientOptional":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getLongVersion()J

    move-result-wide v12

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, " used by "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, " for user "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 227
    invoke-static {v0, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    monitor-exit v1
    :try_end_207
    .catchall {:try_start_10b .. :try_end_207} :catchall_11f

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    const/4 v0, -0x6

    return v0

    .line 226
    .end local v19    # "libClientOptional":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    .restart local v12    # "libClientOptional":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    :cond_20c
    move-object/from16 v19, v12

    .line 198
    .end local v8    # "currUserId":I
    .end local v11    # "libClientPackages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/VersionedPackage;>;"
    .end local v12    # "libClientOptional":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    .end local v17    # "allowLibIndependence":Z
    .end local v18    # "libClientPackagesPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/util/List<Landroid/content/pm/VersionedPackage;>;Ljava/util/List<Ljava/lang/Boolean;>;>;"
    :goto_20e
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v11, p2

    move/from16 v13, p4

    move-object/from16 v0, v16

    move/from16 v8, v26

    goto/16 :goto_142

    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .local v0, "computer":Lcom/android/server/pm/Computer;
    :cond_21a
    move-object/from16 v16, v0

    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v16    # "computer":Lcom/android/server/pm/Computer;
    goto :goto_222

    .line 196
    .end local v3    # "flagSdkLibIndependence":Z
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    :cond_21d
    move-object/from16 v16, v0

    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v16    # "computer":Lcom/android/server/pm/Computer;
    goto :goto_222

    .line 186
    .end local v2    # "libraryInfo":Landroid/content/pm/SharedLibraryInfo;
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .restart local v0    # "computer":Lcom/android/server/pm/Computer;
    :cond_220
    move-object/from16 v16, v0

    .line 237
    .end local v0    # "computer":Lcom/android/server/pm/Computer;
    .restart local v16    # "computer":Lcom/android/server/pm/Computer;
    :goto_222
    const/4 v0, 0x1

    :try_start_223
    invoke-virtual {v6, v4, v0}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v2

    iput-object v2, v15, Lcom/android/server/pm/PackageRemovedInfo;->mOrigUsers:[I

    .line 239
    invoke-static {v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->isUpdatedSystemApp(Lcom/android/server/pm/pkg/PackageStateInternal;)Z

    move-result v2
    :try_end_22d
    .catchall {:try_start_223 .. :try_end_22d} :catchall_640

    if-eqz v2, :cond_279

    and-int/lit8 v2, v14, 0x4

    if-nez v2, :cond_279

    :try_start_233
    sget-object v2, Lcom/android/server/pm/PackageManagerService;->sPmsExt:Lcom/mediatek/server/pm/PmsExt;

    .line 241
    invoke-virtual {v2, v10}, Lcom/mediatek/server/pm/PmsExt;->isRemovableSysApp(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_275

    .line 244
    const/4 v2, -0x1

    .line 245
    .local v2, "freezeUser":I
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    .line 246
    .local v3, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_242
    array-length v11, v4

    if-ge v8, v11, :cond_26e

    .line 247
    aget v11, v4, v8

    invoke-virtual {v6, v11}, Lcom/android/server/pm/PackageSetting;->readUserState(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v11

    .line 248
    .local v11, "userState":Lcom/android/server/pm/pkg/PackageUserState;
    aget v12, v4, v8

    new-instance v13, Lcom/android/server/pm/DeletePackageHelper$TempUserState;

    .line 249
    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageUserState;->getEnabledState()I

    move-result v0

    .line 250
    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageUserState;->getLastDisableAppCaller()Ljava/lang/String;

    move-result-object v9

    move/from16 v19, v2

    .end local v2    # "freezeUser":I
    .local v19, "freezeUser":I
    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageUserState;->isInstalled()Z

    move-result v2

    move-object/from16 v20, v6

    const/4 v6, 0x0

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .local v20, "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    invoke-direct {v13, v0, v9, v2, v6}, Lcom/android/server/pm/DeletePackageHelper$TempUserState;-><init>(ILjava/lang/String;ZLcom/android/server/pm/DeletePackageHelper$TempUserState-IA;)V

    .line 248
    invoke-virtual {v3, v12, v13}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_266
    .catchall {:try_start_233 .. :try_end_266} :catchall_11f

    .line 246
    .end local v11    # "userState":Lcom/android/server/pm/pkg/PackageUserState;
    add-int/lit8 v8, v8, 0x1

    move/from16 v2, v19

    move-object/from16 v6, v20

    const/4 v0, 0x1

    goto :goto_242

    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v2    # "freezeUser":I
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :cond_26e
    move/from16 v19, v2

    move-object/from16 v20, v6

    const/4 v6, 0x0

    .end local v2    # "freezeUser":I
    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v19    # "freezeUser":I
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    move-object v9, v3

    .end local v8    # "i":I
    goto :goto_282

    .line 241
    .end local v3    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :cond_275
    move-object/from16 v20, v6

    const/4 v6, 0x0

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    goto :goto_27c

    .line 239
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :cond_279
    move-object/from16 v20, v6

    const/4 v6, 0x0

    .line 253
    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :goto_27c
    move v2, v7

    .line 254
    .restart local v2    # "freezeUser":I
    const/4 v0, 0x0

    move-object v3, v0

    move/from16 v19, v2

    move-object v9, v3

    .line 257
    .end local v2    # "freezeUser":I
    .local v9, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v19    # "freezeUser":I
    :goto_282
    move-object/from16 v11, p0

    :try_start_284
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v10}, Lcom/android/server/pm/Settings;->isInstallerPackage(Ljava/lang/String;)Z

    move-result v0

    move v12, v0

    .line 258
    .end local v16    # "computer":Lcom/android/server/pm/Computer;
    .local v12, "isInstallerPackage":Z
    monitor-exit v1
    :try_end_28e
    .catchall {:try_start_284 .. :try_end_28e} :catchall_63d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 260
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v13

    .line 261
    .local v13, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_299
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z
    :try_end_29b
    .catchall {:try_start_299 .. :try_end_29b} :catchall_628

    if-eqz v0, :cond_2d6

    :try_start_29d
    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deletePackageX: pkg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " user="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2b1
    .catchall {:try_start_29d .. :try_end_2b1} :catchall_2c9

    move/from16 v8, p4

    :try_start_2b3
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2bd
    .catchall {:try_start_2b3 .. :try_end_2bd} :catchall_2be

    goto :goto_2d8

    .line 260
    :catchall_2be
    move-exception v0

    move-object v1, v0

    move-object/from16 v24, v4

    move-object/from16 v27, v5

    move v2, v7

    move-object/from16 v18, v9

    goto/16 :goto_631

    :catchall_2c9
    move-exception v0

    move/from16 v8, p4

    move-object v1, v0

    move-object/from16 v24, v4

    move-object/from16 v27, v5

    move v2, v7

    move-object/from16 v18, v9

    goto/16 :goto_631

    .line 261
    :cond_2d6
    move/from16 v8, p4

    .line 262
    :goto_2d8
    :try_start_2d8
    iget-object v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v0, "deletePackageX"
    :try_end_2dc
    .catchall {:try_start_2d8 .. :try_end_2dc} :catchall_615

    const/16 v16, 0xd

    move-object/from16 v2, p1

    move/from16 v3, v19

    move-object/from16 v18, v4

    .end local v4    # "allUsers":[I
    .local v18, "allUsers":[I
    move/from16 v4, p5

    move-object/from16 v27, v5

    .end local v5    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .local v27, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    move-object v5, v0

    move-object v0, v6

    move-object/from16 v28, v20

    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .local v28, "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    move/from16 v6, v16

    :try_start_2ee
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/PackageManagerService;->freezePackageForDelete(Ljava/lang/String;IILjava/lang/String;I)Lcom/android/server/pm/PackageFreezer;

    move-result-object v1
    :try_end_2f2
    .catchall {:try_start_2ee .. :try_end_2f2} :catchall_60a

    move-object/from16 v16, v1

    .line 264
    .local v16, "freezer":Lcom/android/server/pm/PackageFreezer;
    :try_start_2f4
    invoke-static {v7}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3
    :try_end_2f8
    .catchall {:try_start_2f4 .. :try_end_2f8} :catchall_5ef

    const/high16 v1, -0x80000000

    or-int v6, v14, v1

    const/16 v20, 0x1

    const/4 v4, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v5, v18

    move/from16 v29, v7

    .end local v7    # "removeUser":I
    .local v29, "removeUser":I
    move-object v7, v15

    const/16 v21, -0x1

    move/from16 v8, v20

    :try_start_30c
    invoke-virtual/range {v1 .. v8}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageLIF(Ljava/lang/String;Landroid/os/UserHandle;Z[IILcom/android/server/pm/PackageRemovedInfo;Z)Z

    move-result v1
    :try_end_310
    .catchall {:try_start_30c .. :try_end_310} :catchall_5e4

    move v7, v1

    .line 266
    .local v7, "res":Z
    if-eqz v16, :cond_322

    :try_start_313
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_316
    .catchall {:try_start_313 .. :try_end_316} :catchall_317

    goto :goto_322

    .line 267
    .end local v7    # "res":Z
    .end local v16    # "freezer":Lcom/android/server/pm/PackageFreezer;
    :catchall_317
    move-exception v0

    move-object/from16 v24, v18

    move-object/from16 v20, v28

    move/from16 v2, v29

    move-object/from16 v18, v9

    goto/16 :goto_61f

    .restart local v7    # "res":Z
    :cond_322
    :goto_322
    :try_start_322
    iget-boolean v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mHbtUninstallResult:Z
    :try_end_324
    .catchall {:try_start_322 .. :try_end_324} :catchall_5d9

    if-eqz v1, :cond_336

    .line 268
    :try_start_326
    invoke-static/range {v21 .. v21}, Lcom/mediatek/server/pm/hbtpackage/HBTPackage;->updateHbtStatus(I)V
    :try_end_329
    .catchall {:try_start_326 .. :try_end_329} :catchall_32a

    goto :goto_336

    .line 260
    .end local v7    # "res":Z
    :catchall_32a
    move-exception v0

    move-object v1, v0

    move-object/from16 v24, v18

    move-object/from16 v20, v28

    move/from16 v2, v29

    move-object/from16 v18, v9

    goto/16 :goto_631

    .line 271
    .restart local v7    # "res":Z
    :cond_336
    :goto_336
    if-eqz v7, :cond_391

    move-object/from16 v8, v27

    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .local v8, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v8, :cond_38e

    .line 273
    :try_start_33c
    iget-object v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1
    :try_end_344
    .catchall {:try_start_33c .. :try_end_344} :catchall_374

    .line 274
    :try_start_344
    iget-object v2, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-interface {v8}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_354

    const/4 v2, 0x1

    goto :goto_356

    :cond_354
    move/from16 v2, v23

    .line 275
    .local v2, "packageInstalledForSomeUsers":Z
    :goto_356
    monitor-exit v1
    :try_end_357
    .catchall {:try_start_344 .. :try_end_357} :catchall_384

    :try_start_357
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 276
    iget-object v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    iget-object v3, v15, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedUsers:[I
    :try_end_360
    .catchall {:try_start_357 .. :try_end_360} :catchall_374

    move-object/from16 v6, v28

    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :try_start_362
    invoke-virtual {v1, v8, v6, v3, v2}, Lcom/android/server/pm/InstantAppRegistry;->onPackageUninstalled(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;[IZ)V
    :try_end_365
    .catchall {:try_start_362 .. :try_end_365} :catchall_366

    goto :goto_395

    .line 260
    .end local v2    # "packageInstalledForSomeUsers":Z
    .end local v7    # "res":Z
    :catchall_366
    move-exception v0

    move-object v1, v0

    move-object/from16 v20, v6

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move/from16 v2, v29

    move-object/from16 v18, v9

    goto/16 :goto_631

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :catchall_374
    move-exception v0

    move-object/from16 v6, v28

    move-object v1, v0

    move-object/from16 v20, v6

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move/from16 v2, v29

    move-object/from16 v18, v9

    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    goto/16 :goto_631

    .line 275
    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v7    # "res":Z
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :catchall_384
    move-exception v0

    move-object/from16 v6, v28

    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :goto_387
    :try_start_387
    monitor-exit v1
    :try_end_388
    .catchall {:try_start_387 .. :try_end_388} :catchall_38c

    :try_start_388
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v12    # "isInstallerPackage":Z
    .end local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .end local v18    # "allUsers":[I
    .end local v19    # "freezeUser":I
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .end local v29    # "removeUser":I
    .end local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "versionCode":J
    .end local p4    # "userId":I
    .end local p5    # "deleteFlags":I
    .end local p6    # "removedBySystem":Z
    throw v0
    :try_end_38c
    .catchall {:try_start_388 .. :try_end_38c} :catchall_366

    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v12    # "isInstallerPackage":Z
    .restart local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .restart local v18    # "allUsers":[I
    .restart local v19    # "freezeUser":I
    .restart local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .restart local v29    # "removeUser":I
    .restart local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "versionCode":J
    .restart local p4    # "userId":I
    .restart local p5    # "deleteFlags":I
    .restart local p6    # "removedBySystem":Z
    :catchall_38c
    move-exception v0

    goto :goto_387

    .line 271
    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :cond_38e
    move-object/from16 v6, v28

    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    goto :goto_395

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :cond_391
    move-object/from16 v8, v27

    move-object/from16 v6, v28

    .line 279
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_395
    :try_start_395
    iget-object v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v1
    :try_end_39d
    .catchall {:try_start_395 .. :try_end_39d} :catchall_5b5

    .line 280
    if-eqz v7, :cond_3b9

    .line 281
    :try_start_39f
    iget-object v2, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v15, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedUsers:[I

    invoke-virtual {v2, v6, v3}, Lcom/android/server/pm/PackageManagerService;->updateSequenceNumberLP(Lcom/android/server/pm/PackageSetting;[I)V

    .line 282
    iget-object v2, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2, v10}, Lcom/android/server/pm/PackageManagerService;->updateInstantAppInstallerLocked(Ljava/lang/String;)V
    :try_end_3ab
    .catchall {:try_start_39f .. :try_end_3ab} :catchall_3ac

    goto :goto_3b9

    .line 284
    :catchall_3ac
    move-exception v0

    move-object/from16 v20, v6

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move/from16 v2, v29

    move-object/from16 v18, v9

    goto/16 :goto_5ce

    :cond_3b9
    :goto_3b9
    :try_start_3b9
    monitor-exit v1
    :try_end_3ba
    .catchall {:try_start_3b9 .. :try_end_3ba} :catchall_5c3

    :try_start_3ba
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 285
    invoke-static {}, Landroid/app/ApplicationPackageManager;->invalidateGetPackagesForUidCache()V
    :try_end_3c0
    .catchall {:try_start_3ba .. :try_end_3c0} :catchall_5b5

    .line 286
    if-eqz v13, :cond_3c5

    invoke-virtual {v13}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 288
    .end local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_3c5
    if-eqz v7, :cond_3fd

    .line 289
    and-int/lit8 v1, v14, 0x8

    if-nez v1, :cond_3cd

    const/4 v4, 0x1

    goto :goto_3cf

    :cond_3cd
    move/from16 v4, v23

    .line 290
    .local v4, "killApp":Z
    :goto_3cf
    and-int/lit8 v1, v14, 0x10

    if-eqz v1, :cond_3d5

    const/4 v1, 0x1

    goto :goto_3d7

    :cond_3d5
    move/from16 v1, v23

    :goto_3d7
    move v13, v1

    .line 291
    .local v13, "isArchived":Z
    iget-object v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    iget-object v3, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    move-object v2, v15

    move/from16 v5, p6

    move-object/from16 v20, v6

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    move v6, v13

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/BroadcastHelper;->sendPackageRemovedBroadcasts(Lcom/android/server/pm/PackageRemovedInfo;Lcom/android/server/pm/PackageSender;ZZZ)V

    .line 293
    iget-object v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    invoke-virtual {v1, v15}, Lcom/android/server/pm/BroadcastHelper;->sendSystemPackageUpdatedBroadcasts(Lcom/android/server/pm/PackageRemovedInfo;)V

    .line 294
    move/from16 v2, v29

    .end local v29    # "removeUser":I
    .local v2, "removeUser":I
    invoke-static {v15, v14, v2}, Lcom/android/server/pm/PackageMetrics;->onUninstallSucceeded(Lcom/android/server/pm/PackageRemovedInfo;II)V

    .line 296
    if-nez v13, :cond_401

    .line 297
    const-class v1, Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-virtual {v1, v2, v10}, Lcom/motorola/server/pm/AppSettingsInternal;->onPackageRemoved(ILjava/lang/String;)V

    goto :goto_401

    .line 288
    .end local v2    # "removeUser":I
    .end local v4    # "killApp":Z
    .end local v13    # "isArchived":Z
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v29    # "removeUser":I
    :cond_3fd
    move-object/from16 v20, v6

    move/from16 v2, v29

    .line 303
    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v29    # "removeUser":I
    .restart local v2    # "removeUser":I
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :cond_401
    :goto_401
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v1

    invoke-virtual {v1}, Ldalvik/system/VMRuntime;->requestConcurrentGC()V

    .line 307
    iget-object v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v1

    .line 308
    .local v1, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_410
    iget-object v3, v15, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/CleanUpArgs;
    :try_end_412
    .catchall {:try_start_410 .. :try_end_412} :catchall_4f8

    if-eqz v3, :cond_436

    .line 309
    :try_start_414
    iget-object v3, v11, Lcom/android/server/pm/DeletePackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    iget-object v4, v15, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/CleanUpArgs;

    invoke-virtual {v4}, Lcom/android/server/pm/CleanUpArgs;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v15, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/CleanUpArgs;

    .line 310
    invoke-virtual {v5}, Lcom/android/server/pm/CleanUpArgs;->getCodeFile()Ljava/io/File;

    move-result-object v5

    iget-object v6, v15, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/CleanUpArgs;

    invoke-virtual {v6}, Lcom/android/server/pm/CleanUpArgs;->getInstructionSets()[Ljava/lang/String;

    move-result-object v6

    .line 309
    invoke-virtual {v3, v4, v5, v6}, Lcom/android/server/pm/RemovePackageHelper;->cleanUpResources(Ljava/lang/String;Ljava/io/File;[Ljava/lang/String;)V
    :try_end_42b
    .catchall {:try_start_414 .. :try_end_42b} :catchall_42c

    goto :goto_436

    .line 307
    :catchall_42c
    move-exception v0

    move-object v3, v0

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move-object/from16 v18, v9

    goto/16 :goto_5a9

    .line 313
    :cond_436
    :goto_436
    const/4 v3, 0x0

    .line 315
    .local v3, "reEnableStub":Z
    if-eqz v9, :cond_502

    .line 316
    :try_start_439
    iget-object v4, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v4
    :try_end_441
    .catchall {:try_start_439 .. :try_end_441} :catchall_4f8

    .line 317
    :try_start_441
    iget-object v5, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5, v10}, Lcom/android/server/pm/PackageManagerService;->getPackageSettingForMutation(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v5

    .line 318
    .local v5, "pkgSetting":Lcom/android/server/pm/PackageSetting;
    if-eqz v5, :cond_4c1

    .line 319
    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v6
    :try_end_44d
    .catchall {:try_start_441 .. :try_end_44d} :catchall_4b9

    .line 320
    .local v6, "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v6, :cond_461

    :try_start_44f
    invoke-interface {v6}, Lcom/android/server/pm/pkg/AndroidPackage;->isEnabled()Z

    move-result v13
    :try_end_453
    .catchall {:try_start_44f .. :try_end_453} :catchall_458

    if-eqz v13, :cond_461

    const/16 v23, 0x1

    goto :goto_461

    .line 342
    .end local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v6    # "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :catchall_458
    move-exception v0

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move-object/from16 v18, v9

    goto/16 :goto_4f3

    .line 320
    .restart local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_461
    :goto_461
    move/from16 v13, v23

    .line 321
    .local v13, "pkgEnabled":Z
    const/16 v16, 0x0

    move/from16 v0, v16

    .local v0, "i":I
    :goto_467
    move-object/from16 v16, v6

    move-object/from16 v27, v8

    move-object/from16 v6, v18

    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v18    # "allUsers":[I
    .local v6, "allUsers":[I
    .local v16, "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :try_start_46d
    array-length v8, v6

    if-ge v0, v8, :cond_4b3

    .line 322
    aget v8, v6, v0

    invoke-virtual {v9, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/DeletePackageHelper$TempUserState;
    :try_end_478
    .catchall {:try_start_46d .. :try_end_478} :catchall_4ad

    .line 323
    .local v8, "priorUserState":Lcom/android/server/pm/DeletePackageHelper$TempUserState;
    move-object/from16 v18, v9

    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    :try_start_47a
    iget v9, v8, Lcom/android/server/pm/DeletePackageHelper$TempUserState;->enabledState:I

    .line 324
    .local v9, "enabledState":I
    aget v14, v6, v0
    :try_end_47e
    .catchall {:try_start_47a .. :try_end_47e} :catchall_4a9

    move-object/from16 v24, v6

    .end local v6    # "allUsers":[I
    .local v24, "allUsers":[I
    :try_start_480
    iget-object v6, v8, Lcom/android/server/pm/DeletePackageHelper$TempUserState;->lastDisableAppCaller:Ljava/lang/String;

    invoke-virtual {v5, v9, v14, v6}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    .line 326
    if-nez v3, :cond_498

    iget-boolean v6, v8, Lcom/android/server/pm/DeletePackageHelper$TempUserState;->installed:Z

    if-eqz v6, :cond_498

    if-nez v9, :cond_48f

    if-nez v13, :cond_490

    :cond_48f
    goto :goto_492

    :cond_490
    const/4 v6, 0x1

    goto :goto_496

    :goto_492
    const/4 v6, 0x1

    nop

    if-ne v9, v6, :cond_49c

    .line 330
    :goto_496
    const/4 v3, 0x1

    goto :goto_49c

    .line 326
    :cond_498
    const/4 v6, 0x1

    goto :goto_49c

    .line 342
    .end local v0    # "i":I
    .end local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "priorUserState":Lcom/android/server/pm/DeletePackageHelper$TempUserState;
    .end local v9    # "enabledState":I
    .end local v13    # "pkgEnabled":Z
    .end local v16    # "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :catchall_49a
    move-exception v0

    goto :goto_4f3

    .line 321
    .restart local v0    # "i":I
    .restart local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v13    # "pkgEnabled":Z
    .restart local v16    # "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_49c
    :goto_49c
    add-int/lit8 v0, v0, 0x1

    move/from16 v14, p5

    move-object/from16 v6, v16

    move-object/from16 v9, v18

    move-object/from16 v18, v24

    move-object/from16 v8, v27

    goto :goto_467

    .line 342
    .end local v0    # "i":I
    .end local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v13    # "pkgEnabled":Z
    .end local v16    # "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v24    # "allUsers":[I
    .restart local v6    # "allUsers":[I
    :catchall_4a9
    move-exception v0

    move-object/from16 v24, v6

    .end local v6    # "allUsers":[I
    .restart local v24    # "allUsers":[I
    goto :goto_4f3

    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v24    # "allUsers":[I
    .restart local v6    # "allUsers":[I
    .local v9, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    :catchall_4ad
    move-exception v0

    move-object/from16 v24, v6

    move-object/from16 v18, v9

    .end local v6    # "allUsers":[I
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    goto :goto_4f3

    .line 321
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v24    # "allUsers":[I
    .restart local v0    # "i":I
    .restart local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v6    # "allUsers":[I
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v13    # "pkgEnabled":Z
    .restart local v16    # "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_4b3
    move-object/from16 v24, v6

    move-object/from16 v18, v9

    const/4 v6, 0x1

    .line 333
    .end local v0    # "i":I
    .end local v6    # "allUsers":[I
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v13    # "pkgEnabled":Z
    .end local v16    # "aPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    goto :goto_4e3

    .line 342
    .end local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .local v8, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "allUsers":[I
    :catchall_4b9
    move-exception v0

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move-object/from16 v18, v9

    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    goto :goto_4f3

    .line 338
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    .restart local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "allUsers":[I
    :cond_4c1
    move-object/from16 v27, v8

    move-object/from16 v24, v18

    const/4 v6, 0x1

    move-object/from16 v18, v9

    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    const-string v0, "PackageManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Missing PackageSetting after uninstalling the update for system app: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ". This should not happen."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    :goto_4e3
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0}, Lcom/android/server/pm/Settings;->writeAllUsersPackageRestrictionsLPr()V

    .line 342
    .end local v5    # "pkgSetting":Lcom/android/server/pm/PackageSetting;
    monitor-exit v4
    :try_end_4eb
    .catchall {:try_start_480 .. :try_end_4eb} :catchall_49a

    :try_start_4eb
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V
    :try_end_4ee
    .catchall {:try_start_4eb .. :try_end_4ee} :catchall_4ef

    goto :goto_509

    .line 307
    .end local v3    # "reEnableStub":Z
    :catchall_4ef
    move-exception v0

    move-object v3, v0

    goto/16 :goto_5a9

    .line 342
    .restart local v3    # "reEnableStub":Z
    :goto_4f3
    :try_start_4f3
    monitor-exit v4
    :try_end_4f4
    .catchall {:try_start_4f3 .. :try_end_4f4} :catchall_49a

    :try_start_4f4
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .end local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v2    # "removeUser":I
    .end local v7    # "res":Z
    .end local v12    # "isInstallerPackage":Z
    .end local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "versionCode":J
    .end local p4    # "userId":I
    .end local p5    # "deleteFlags":I
    .end local p6    # "removedBySystem":Z
    throw v0

    .line 307
    .end local v3    # "reEnableStub":Z
    .restart local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v2    # "removeUser":I
    .restart local v7    # "res":Z
    .restart local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v12    # "isInstallerPackage":Z
    .restart local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .local v18, "allUsers":[I
    .restart local v19    # "freezeUser":I
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .restart local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "versionCode":J
    .restart local p4    # "userId":I
    .restart local p5    # "deleteFlags":I
    .restart local p6    # "removedBySystem":Z
    :catchall_4f8
    move-exception v0

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move-object/from16 v18, v9

    move-object v3, v0

    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    goto/16 :goto_5a9

    .line 315
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v3    # "reEnableStub":Z
    .restart local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "allUsers":[I
    :cond_502
    move-object/from16 v27, v8

    move-object/from16 v24, v18

    const/4 v6, 0x1

    move-object/from16 v18, v9

    .line 346
    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_509
    if-nez v22, :cond_50d

    const/4 v9, 0x0

    goto :goto_511

    :cond_50d
    invoke-virtual/range {v22 .. v22}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v9

    :goto_511
    move-object v4, v9

    .line 347
    .local v4, "stubPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v4, :cond_57f

    invoke-interface {v4}, Lcom/android/server/pm/pkg/AndroidPackage;->isStub()Z

    move-result v0

    if-eqz v0, :cond_57f

    .line 349
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v5
    :try_end_522
    .catchall {:try_start_4f4 .. :try_end_522} :catchall_4ef

    .line 350
    :try_start_522
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {v4}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    .line 351
    .local v0, "stubPs":Lcom/android/server/pm/PackageSetting;
    monitor-exit v5
    :try_end_52f
    .catchall {:try_start_522 .. :try_end_52f} :catchall_579

    :try_start_52f
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 353
    if-eqz v0, :cond_57f

    .line 354
    if-eqz v3, :cond_55a

    .line 355
    sget-boolean v5, Lcom/android/server/pm/PackageManagerService;->DEBUG_COMPRESSION:Z

    if-eqz v5, :cond_554

    .line 356
    const-string v5, "PackageManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Enabling system stub after removal; pkg: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    invoke-interface {v4}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 356
    invoke-static {v5, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    :cond_554
    iget-object v5, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5, v4, v0}, Lcom/android/server/pm/PackageManagerService;->enableCompressedPackage(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)Z

    goto :goto_57f

    .line 360
    :cond_55a
    sget-boolean v5, Lcom/android/server/pm/PackageManagerService;->DEBUG_COMPRESSION:Z

    if-eqz v5, :cond_57f

    .line 361
    const-string v5, "PackageManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "System stub disabled for all users, leaving uncompressed after removal; pkg: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    invoke-interface {v4}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 361
    invoke-static {v5, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_578
    .catchall {:try_start_52f .. :try_end_578} :catchall_4ef

    goto :goto_57f

    .line 351
    .end local v0    # "stubPs":Lcom/android/server/pm/PackageSetting;
    :catchall_579
    move-exception v0

    :try_start_57a
    monitor-exit v5
    :try_end_57b
    .catchall {:try_start_57a .. :try_end_57b} :catchall_579

    :try_start_57b
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .end local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v2    # "removeUser":I
    .end local v7    # "res":Z
    .end local v12    # "isInstallerPackage":Z
    .end local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "versionCode":J
    .end local p4    # "userId":I
    .end local p5    # "deleteFlags":I
    .end local p6    # "removedBySystem":Z
    throw v0
    :try_end_57f
    .catchall {:try_start_57b .. :try_end_57f} :catchall_4ef

    .line 366
    .end local v3    # "reEnableStub":Z
    .end local v4    # "stubPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v2    # "removeUser":I
    .restart local v7    # "res":Z
    .restart local v12    # "isInstallerPackage":Z
    .restart local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .restart local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v19    # "freezeUser":I
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "versionCode":J
    .restart local p4    # "userId":I
    .restart local p5    # "deleteFlags":I
    .restart local p6    # "removedBySystem":Z
    :cond_57f
    :goto_57f
    if-eqz v1, :cond_584

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 368
    .end local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_584
    if-eqz v7, :cond_597

    if-eqz v12, :cond_597

    .line 369
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    .line 370
    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPackageInstallerService()Lcom/android/server/pm/PackageInstallerService;

    move-result-object v0

    .line 371
    .local v0, "packageInstallerService":Lcom/android/server/pm/PackageInstallerService;
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/PackageInstallerService;->onInstallerPackageDeleted(II)V

    .line 374
    .end local v0    # "packageInstallerService":Lcom/android/server/pm/PackageInstallerService;
    :cond_597
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    if-eqz v0, :cond_5a2

    .line 375
    if-eqz v7, :cond_5a2

    .line 376
    iget-object v0, v11, Lcom/android/server/pm/DeletePackageHelper;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    invoke-virtual {v0, v10}, Lcom/mediatek/server/powerhal/PowerHalManager;->notifyAppUninstall(Ljava/lang/String;)V

    .line 380
    :cond_5a2
    if-eqz v7, :cond_5a6

    move v8, v6

    goto :goto_5a8

    :cond_5a6
    move/from16 v8, v21

    :goto_5a8
    return v8

    .line 307
    .restart local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :goto_5a9
    if-eqz v1, :cond_5b4

    :try_start_5ab
    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_5ae
    .catchall {:try_start_5ab .. :try_end_5ae} :catchall_5af

    goto :goto_5b4

    :catchall_5af
    move-exception v0

    move-object v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b4
    :goto_5b4
    throw v3

    .line 260
    .end local v1    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v2    # "removeUser":I
    .end local v7    # "res":Z
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .local v6, "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v13, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .local v18, "allUsers":[I
    .restart local v29    # "removeUser":I
    :catchall_5b5
    move-exception v0

    move-object/from16 v20, v6

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move/from16 v2, v29

    move-object/from16 v18, v9

    move-object v1, v0

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v29    # "removeUser":I
    .restart local v2    # "removeUser":I
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    goto/16 :goto_631

    .line 284
    .end local v2    # "removeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v7    # "res":Z
    .restart local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "allUsers":[I
    .restart local v29    # "removeUser":I
    :catchall_5c3
    move-exception v0

    move-object/from16 v20, v6

    move-object/from16 v27, v8

    move-object/from16 v24, v18

    move/from16 v2, v29

    move-object/from16 v18, v9

    .end local v6    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v8    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v29    # "removeUser":I
    .restart local v2    # "removeUser":I
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_5ce
    :try_start_5ce
    monitor-exit v1
    :try_end_5cf
    .catchall {:try_start_5ce .. :try_end_5cf} :catchall_5d7

    :try_start_5cf
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .end local v2    # "removeUser":I
    .end local v12    # "isInstallerPackage":Z
    .end local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "versionCode":J
    .end local p4    # "userId":I
    .end local p5    # "deleteFlags":I
    .end local p6    # "removedBySystem":Z
    throw v0
    :try_end_5d3
    .catchall {:try_start_5cf .. :try_end_5d3} :catchall_5d3

    .line 260
    .end local v7    # "res":Z
    .restart local v2    # "removeUser":I
    .restart local v12    # "isInstallerPackage":Z
    .restart local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .restart local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v19    # "freezeUser":I
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "versionCode":J
    .restart local p4    # "userId":I
    .restart local p5    # "deleteFlags":I
    .restart local p6    # "removedBySystem":Z
    :catchall_5d3
    move-exception v0

    move-object v1, v0

    goto/16 :goto_631

    .line 284
    .restart local v7    # "res":Z
    :catchall_5d7
    move-exception v0

    goto :goto_5ce

    .line 260
    .end local v2    # "removeUser":I
    .end local v7    # "res":Z
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "allUsers":[I
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v29    # "removeUser":I
    :catchall_5d9
    move-exception v0

    move-object/from16 v24, v18

    move-object/from16 v20, v28

    move/from16 v2, v29

    move-object/from16 v18, v9

    move-object v1, v0

    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v29    # "removeUser":I
    .restart local v2    # "removeUser":I
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    goto :goto_631

    .line 262
    .end local v2    # "removeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v16, "freezer":Lcom/android/server/pm/PackageFreezer;
    .local v18, "allUsers":[I
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v29    # "removeUser":I
    :catchall_5e4
    move-exception v0

    move-object/from16 v24, v18

    move-object/from16 v20, v28

    move/from16 v2, v29

    move-object/from16 v18, v9

    move-object v1, v0

    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v29    # "removeUser":I
    .restart local v2    # "removeUser":I
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    goto :goto_5fa

    .end local v2    # "removeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .local v7, "removeUser":I
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .local v18, "allUsers":[I
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    :catchall_5ef
    move-exception v0

    move v2, v7

    move-object/from16 v24, v18

    move-object/from16 v20, v28

    const/16 v21, -0x1

    move-object/from16 v18, v9

    move-object v1, v0

    .end local v7    # "removeUser":I
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v2    # "removeUser":I
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    :goto_5fa
    if-eqz v16, :cond_608

    :try_start_5fc
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_5ff
    .catchall {:try_start_5fc .. :try_end_5ff} :catchall_600

    goto :goto_608

    :catchall_600
    move-exception v0

    move-object v3, v0

    :try_start_602
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_608

    .line 267
    .end local v16    # "freezer":Lcom/android/server/pm/PackageFreezer;
    :catchall_606
    move-exception v0

    goto :goto_61f

    .line 262
    .restart local v16    # "freezer":Lcom/android/server/pm/PackageFreezer;
    :cond_608
    :goto_608
    nop

    .end local v2    # "removeUser":I
    .end local v12    # "isInstallerPackage":Z
    .end local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "versionCode":J
    .end local p4    # "userId":I
    .end local p5    # "deleteFlags":I
    .end local p6    # "removedBySystem":Z
    throw v1
    :try_end_60a
    .catchall {:try_start_602 .. :try_end_60a} :catchall_606

    .line 267
    .end local v16    # "freezer":Lcom/android/server/pm/PackageFreezer;
    .restart local v7    # "removeUser":I
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v12    # "isInstallerPackage":Z
    .restart local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .local v18, "allUsers":[I
    .restart local v19    # "freezeUser":I
    .restart local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "versionCode":J
    .restart local p4    # "userId":I
    .restart local p5    # "deleteFlags":I
    .restart local p6    # "removedBySystem":Z
    :catchall_60a
    move-exception v0

    move v2, v7

    move-object/from16 v24, v18

    move-object/from16 v20, v28

    const/16 v21, -0x1

    move-object/from16 v18, v9

    .end local v7    # "removeUser":I
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v28    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v2    # "removeUser":I
    .local v18, "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v24    # "allUsers":[I
    goto :goto_61f

    .end local v2    # "removeUser":I
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .local v4, "allUsers":[I
    .local v5, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v7    # "removeUser":I
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    :catchall_615
    move-exception v0

    move-object/from16 v24, v4

    move-object/from16 v27, v5

    move v2, v7

    move-object/from16 v18, v9

    const/16 v21, -0x1

    .end local v4    # "allUsers":[I
    .end local v5    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v7    # "removeUser":I
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v2    # "removeUser":I
    .restart local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_61f
    :try_start_61f
    iget-boolean v1, v11, Lcom/android/server/pm/DeletePackageHelper;->mHbtUninstallResult:Z

    if-eqz v1, :cond_626

    .line 268
    invoke-static/range {v21 .. v21}, Lcom/mediatek/server/pm/hbtpackage/HBTPackage;->updateHbtStatus(I)V

    .line 270
    :cond_626
    nop

    .end local v2    # "removeUser":I
    .end local v12    # "isInstallerPackage":Z
    .end local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "versionCode":J
    .end local p4    # "userId":I
    .end local p5    # "deleteFlags":I
    .end local p6    # "removedBySystem":Z
    throw v0
    :try_end_628
    .catchall {:try_start_61f .. :try_end_628} :catchall_5d3

    .line 260
    .restart local v4    # "allUsers":[I
    .restart local v5    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v7    # "removeUser":I
    .restart local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v12    # "isInstallerPackage":Z
    .restart local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v15    # "info":Lcom/android/server/pm/PackageRemovedInfo;
    .restart local v19    # "freezeUser":I
    .restart local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .restart local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .restart local p0    # "this":Lcom/android/server/pm/DeletePackageHelper;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "versionCode":J
    .restart local p4    # "userId":I
    .restart local p5    # "deleteFlags":I
    .restart local p6    # "removedBySystem":Z
    :catchall_628
    move-exception v0

    move-object/from16 v24, v4

    move-object/from16 v27, v5

    move v2, v7

    move-object/from16 v18, v9

    move-object v1, v0

    .end local v4    # "allUsers":[I
    .end local v5    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v7    # "removeUser":I
    .end local v9    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v2    # "removeUser":I
    .restart local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .restart local v24    # "allUsers":[I
    .restart local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_631
    if-eqz v13, :cond_63c

    :try_start_633
    invoke-virtual {v13}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_636
    .catchall {:try_start_633 .. :try_end_636} :catchall_637

    goto :goto_63c

    :catchall_637
    move-exception v0

    move-object v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_63c
    :goto_63c
    throw v1

    .line 258
    .end local v2    # "removeUser":I
    .end local v12    # "isInstallerPackage":Z
    .end local v13    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local v18    # "priorUserStates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/pm/DeletePackageHelper$TempUserState;>;"
    .end local v19    # "freezeUser":I
    .end local v20    # "uninstalledPs":Lcom/android/server/pm/PackageSetting;
    .end local v22    # "disabledSystemPs":Lcom/android/server/pm/PackageSetting;
    .end local v24    # "allUsers":[I
    .end local v27    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v7    # "removeUser":I
    :catchall_63d
    move-exception v0

    :goto_63e
    move v2, v7

    .end local v7    # "removeUser":I
    .restart local v2    # "removeUser":I
    :goto_63f
    goto :goto_648

    .end local v2    # "removeUser":I
    .restart local v7    # "removeUser":I
    :catchall_640
    move-exception v0

    move-object/from16 v11, p0

    goto :goto_63e

    :catchall_644
    move-exception v0

    move v2, v7

    move-object v11, v9

    goto :goto_63f

    .end local v7    # "removeUser":I
    .restart local v2    # "removeUser":I
    :goto_648
    :try_start_648
    monitor-exit v1
    :try_end_649
    .catchall {:try_start_648 .. :try_end_649} :catchall_64d

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_64d
    move-exception v0

    goto :goto_648
.end method

.method public executeDeletePackage(Lcom/android/server/pm/DeletePackageAction;Ljava/lang/String;Z[IZ)V
    .registers 9
    .param p1, "action"    # Lcom/android/server/pm/DeletePackageAction;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "deleteCodeAndResources"    # Z
    .param p4, "allUserHandles"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "writeSettings"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/SystemDeleteException;
        }
    .end annotation

    .line 480
    iget-object v0, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v0

    .line 481
    .local v0, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_8
    invoke-direct/range {p0 .. p5}, Lcom/android/server/pm/DeletePackageHelper;->executeDeletePackageLIF(Lcom/android/server/pm/DeletePackageAction;Ljava/lang/String;Z[IZ)V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_11

    .line 483
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 484
    .end local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_10
    return-void

    .line 480
    .restart local v0    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_11
    move-exception v1

    if-eqz v0, :cond_1c

    :try_start_14
    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_1c

    :catchall_18
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1c
    :goto_1c
    throw v1
.end method

.method public removeUnusedPackagesLPw(Lcom/android/server/pm/UserManagerService;I)V
    .registers 11
    .param p1, "userManager"    # Lcom/android/server/pm/UserManagerService;
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPm.mLock"
        }
    .end annotation

    .line 1016
    invoke-virtual {p1}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v0

    .line 1017
    .local v0, "users":[I
    iget-object v1, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/utils/WatchedArrayMap;->size()I

    move-result v1

    .line 1018
    .local v1, "numPackages":I
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_11
    if-ge v2, v1, :cond_84

    .line 1019
    iget-object v3, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/server/utils/WatchedArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/PackageSetting;

    .line 1020
    .local v3, "ps":Lcom/android/server/pm/PackageSetting;
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    if-nez v4, :cond_28

    .line 1021
    goto :goto_81

    .line 1023
    :cond_28
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 1025
    .local v4, "packageName":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/android/server/pm/SettingBase;->getFlags()I

    move-result v5

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_81

    .line 1026
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v5

    invoke-interface {v5}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_81

    .line 1027
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v5

    invoke-interface {v5}, Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;->getSdkLibraryName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_55

    .line 1028
    goto :goto_81

    .line 1033
    :cond_55
    iget-object v5, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5, v4}, Lcom/android/server/pm/PackageManagerService;->shouldKeepUninstalledPackageLPr(Ljava/lang/String;)Z

    move-result v5

    .line 1034
    .local v5, "keep":Z
    if-eqz v5, :cond_5e

    goto :goto_73

    .line 1039
    :cond_5e
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_5f
    array-length v7, v0

    if-ge v6, v7, :cond_73

    .line 1040
    aget v7, v0, v6

    if-eq v7, p2, :cond_70

    aget v7, v0, v6

    invoke-virtual {v3, v7}, Lcom/android/server/pm/PackageSetting;->getInstalled(I)Z

    move-result v7

    if-eqz v7, :cond_70

    .line 1041
    const/4 v5, 0x1

    .line 1046
    goto :goto_73

    .line 1039
    :cond_70
    add-int/lit8 v6, v6, 0x1

    goto :goto_5f

    .line 1050
    .end local v6    # "i":I
    :cond_73
    :goto_73
    if-nez v5, :cond_81

    .line 1055
    iget-object v6, p0, Lcom/android/server/pm/DeletePackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0, v4, p2}, Lcom/android/server/pm/DeletePackageHelper$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/pm/DeletePackageHelper;Ljava/lang/String;I)V

    invoke-virtual {v6, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1018
    .end local v3    # "ps":Lcom/android/server/pm/PackageSetting;
    .end local v4    # "packageName":Ljava/lang/String;
    .end local v5    # "keep":Z
    :cond_81
    :goto_81
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_84
    nop

    .line 1060
    .end local v2    # "index":I
    return-void
.end method
