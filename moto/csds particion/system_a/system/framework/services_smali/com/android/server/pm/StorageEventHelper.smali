.class public final Lcom/android/server/pm/StorageEventHelper;
.super Landroid/os/storage/StorageEventListener;
.source "StorageEventHelper.java"


# instance fields
.field private final mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

.field private final mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

.field final mLoadedVolumes:Landroid/util/ArraySet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLoadedVolumes"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mPm:Lcom/android/server/pm/PackageManagerService;

.field private final mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;


# direct methods
.method public static synthetic $r8$lambda$OKPqQvReXscBtU8R4ZUOKIra7y8(Lcom/android/server/pm/StorageEventHelper;Landroid/os/storage/VolumeInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/StorageEventHelper;->lambda$unloadPrivatePackages$1(Landroid/os/storage/VolumeInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oGQTujXkyf6hAr1JQHoYLq02Ge0(Lcom/android/server/pm/StorageEventHelper;Landroid/os/storage/VolumeInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pm/StorageEventHelper;->lambda$loadPrivatePackages$0(Landroid/os/storage/VolumeInfo;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/DeletePackageHelper;Lcom/android/server/pm/RemovePackageHelper;)V
    .registers 6
    .param p1, "pm"    # Lcom/android/server/pm/PackageManagerService;
    .param p2, "deletePackageHelper"    # Lcom/android/server/pm/DeletePackageHelper;
    .param p3, "removePackageHelper"    # Lcom/android/server/pm/RemovePackageHelper;

    .line 73
    invoke-direct {p0}, Landroid/os/storage/StorageEventListener;-><init>()V

    .line 68
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    .line 74
    iput-object p1, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 75
    new-instance v0, Lcom/android/server/pm/BroadcastHelper;

    iget-object v1, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-direct {v0, v1}, Lcom/android/server/pm/BroadcastHelper;-><init>(Lcom/android/server/pm/PackageManagerServiceInjector;)V

    iput-object v0, p0, Lcom/android/server/pm/StorageEventHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    .line 76
    iput-object p2, p0, Lcom/android/server/pm/StorageEventHelper;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    .line 77
    iput-object p3, p0, Lcom/android/server/pm/StorageEventHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    .line 78
    return-void
.end method

.method private collectAbsoluteCodePaths(Lcom/android/server/pm/Computer;)Ljava/util/List;
    .registers 8
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/Computer;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 348
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 349
    .local v0, "codePaths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    nop

    .line 350
    invoke-interface {p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v1

    .line 351
    .local v1, "packageStates":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v2

    .line 352
    .local v2, "packageCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_f
    if-ge v3, v2, :cond_25

    .line 353
    invoke-virtual {v1, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 354
    .local v4, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageState;->getPath()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 352
    .end local v4    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_25
    nop

    .line 356
    .end local v3    # "i":I
    return-object v0
.end method

.method private synthetic lambda$loadPrivatePackages$0(Landroid/os/storage/VolumeInfo;)V
    .registers 2
    .param p1, "vol"    # Landroid/os/storage/VolumeInfo;

    .line 133
    invoke-direct {p0, p1}, Lcom/android/server/pm/StorageEventHelper;->loadPrivatePackagesInner(Landroid/os/storage/VolumeInfo;)V

    return-void
.end method

.method private synthetic lambda$unloadPrivatePackages$1(Landroid/os/storage/VolumeInfo;)V
    .registers 2
    .param p1, "vol"    # Landroid/os/storage/VolumeInfo;

    .line 238
    invoke-direct {p0, p1}, Lcom/android/server/pm/StorageEventHelper;->unloadPrivatePackagesInner(Landroid/os/storage/VolumeInfo;)V

    return-void
.end method

.method private loadPrivatePackages(Landroid/os/storage/VolumeInfo;)V
    .registers 4
    .param p1, "vol"    # Landroid/os/storage/VolumeInfo;

    .line 133
    iget-object v0, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/StorageEventHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/pm/StorageEventHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/StorageEventHelper;Landroid/os/storage/VolumeInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 134
    return-void
.end method

.method private loadPrivatePackagesInner(Landroid/os/storage/VolumeInfo;)V
    .registers 22
    .param p1, "vol"    # Landroid/os/storage/VolumeInfo;

    .line 137
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v3, v2, Landroid/os/storage/VolumeInfo;->fsUuid:Ljava/lang/String;

    .line 138
    .local v3, "volumeUuid":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 139
    const-string v0, "PackageManager"

    const-string v4, "Loading internal storage is probably a mistake; ignoring"

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    return-void

    .line 143
    :cond_14
    new-instance v0, Lcom/android/server/pm/AppDataHelper;

    iget-object v4, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v0, v4}, Lcom/android/server/pm/AppDataHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    move-object v4, v0

    .line 144
    .local v4, "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v0

    .line 145
    .local v5, "freezers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/PackageFreezer;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v6, v0

    .line 146
    .local v6, "loaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->getDefParseFlags()I

    move-result v0

    or-int/lit8 v7, v0, 0x8

    .line 150
    .local v7, "parseFlags":I
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v8

    .line 151
    :try_start_38
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v3}, Lcom/android/server/pm/Settings;->findOrCreateVersion(Ljava/lang/String;)Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v0

    move-object v9, v0

    .line 152
    .local v9, "ver":Lcom/android/server/pm/Settings$VersionInfo;
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v3}, Lcom/android/server/pm/Settings;->getVolumePackagesLPr(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    move-object v10, v0

    .line 153
    .local v10, "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    monitor-exit v8
    :try_end_4b
    .catchall {:try_start_38 .. :try_end_4b} :catchall_24b

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 155
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_52
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_df

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 156
    .local v11, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    iget-object v12, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v13

    const-string/jumbo v15, "loadPrivatePackagesInner"

    const/16 v16, 0xd

    const/16 v17, 0x0

    const/4 v14, -0x1

    invoke-virtual/range {v12 .. v17}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/pm/InstallRequest;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v12

    .line 162
    .local v12, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_7c
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    .line 163
    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageState;->getPath()Ljava/io/File;

    move-result-object v13

    .line 162
    const/16 v14, 0x200

    invoke-virtual {v0, v13, v7, v14}, Lcom/android/server/pm/PackageManagerService;->initPackageTracedLI(Ljava/io/File;II)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    .line 164
    .local v0, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8b
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_7c .. :try_end_8b} :catch_8f
    .catchall {:try_start_7c .. :try_end_8b} :catchall_8c

    .line 168
    goto :goto_b7

    .line 159
    .end local v0    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :catchall_8c
    move-exception v0

    move-object v8, v0

    goto :goto_d3

    .line 166
    :catch_8f
    move-exception v0

    nop

    .line 167
    .local v0, "e":Lcom/android/server/pm/PackageManagerException;
    :try_start_91
    const-string v13, "PackageManager"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Failed to scan "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageState;->getPath()Ljava/io/File;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v15, ": "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    .end local v0    # "e":Lcom/android/server/pm/PackageManagerException;
    :goto_b7
    sget-object v0, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    iget-object v13, v9, Lcom/android/server/pm/Settings$VersionInfo;->fingerprint:Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cd

    .line 171
    nop

    .line 172
    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v0

    .line 171
    const/4 v13, -0x1

    const v14, 0x20027

    invoke-virtual {v4, v0, v13, v14}, Lcom/android/server/pm/AppDataHelper;->clearAppDataLIF(Lcom/android/server/pm/pkg/AndroidPackage;II)V
    :try_end_cd
    .catchall {:try_start_91 .. :try_end_cd} :catchall_8c

    .line 176
    :cond_cd
    if-eqz v12, :cond_d2

    invoke-virtual {v12}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 177
    .end local v11    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v12    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_d2
    goto :goto_52

    .line 159
    .restart local v11    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v12    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :goto_d3
    if-eqz v12, :cond_de

    :try_start_d5
    invoke-virtual {v12}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_d8
    .catchall {:try_start_d5 .. :try_end_d8} :catchall_d9

    goto :goto_de

    :catchall_d9
    move-exception v0

    move-object v13, v0

    invoke-virtual {v8, v13}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_de
    :goto_de
    throw v8

    .line 180
    .end local v11    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v12    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_df
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v8, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, v8}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/os/storage/StorageManager;

    .line 181
    .local v11, "sm":Landroid/os/storage/StorageManager;
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getUserManagerInternal()Lcom/android/server/pm/UserManagerInternal;

    move-result-object v12

    .line 182
    .local v12, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v8, Landroid/os/storage/StorageManagerInternal;

    invoke-virtual {v0, v8}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/os/storage/StorageManagerInternal;

    .line 184
    .local v13, "smInternal":Landroid/os/storage/StorageManagerInternal;
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    const/4 v8, 0x0

    invoke-virtual {v0, v8}, Lcom/android/server/pm/UserManagerService;->getUsers(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_10e
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a3

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/content/pm/UserInfo;

    .line 186
    .local v8, "user":Landroid/content/pm/UserInfo;
    iget v0, v8, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v0}, Landroid/os/storage/StorageManager;->isCeStorageUnlocked(I)Z

    move-result v0

    nop

    if-eqz v0, :cond_12f

    iget v0, v8, Landroid/content/pm/UserInfo;->id:I

    .line 187
    invoke-virtual {v13, v0}, Landroid/os/storage/StorageManagerInternal;->isCeStoragePrepared(I)Z

    move-result v0

    if-eqz v0, :cond_12f

    .line 188
    const/4 v0, 0x3

    move v15, v0

    .local v0, "flags":I
    goto :goto_139

    .line 189
    .end local v0    # "flags":I
    :cond_12f
    iget v0, v8, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v12, v0}, Lcom/android/server/pm/UserManagerInternal;->isUserRunning(I)Z

    move-result v0

    if-eqz v0, :cond_19a

    .line 190
    const/4 v0, 0x1

    move v15, v0

    .line 196
    .local v15, "flags":I
    :goto_139
    :try_start_139
    iget v0, v8, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v11, v3, v0, v15}, Landroid/os/storage/StorageManager;->prepareUserStorage(Ljava/lang/String;II)V

    .line 197
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v0
    :try_end_146
    .catch Ljava/lang/RuntimeException; {:try_start_139 .. :try_end_146} :catch_175

    move-object/from16 v18, v0

    .line 198
    .local v18, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_148
    iget v0, v8, Landroid/content/pm/UserInfo;->id:I

    const/4 v2, 0x1

    invoke-virtual {v4, v3, v0, v15, v2}, Lcom/android/server/pm/AppDataHelper;->reconcileAppsDataLI(Ljava/lang/String;IIZ)V
    :try_end_14e
    .catchall {:try_start_148 .. :try_end_14e} :catchall_15d

    .line 200
    if-eqz v18, :cond_158

    :try_start_150
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_153
    .catch Ljava/lang/RuntimeException; {:try_start_150 .. :try_end_153} :catch_154

    goto :goto_158

    .line 201
    .end local v18    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catch_154
    move-exception v0

    move-object/from16 v19, v4

    goto :goto_178

    .line 207
    :cond_158
    :goto_158
    move-object/from16 v19, v4

    move/from16 v18, v7

    goto :goto_191

    .line 197
    .restart local v18    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_15d
    move-exception v0

    move-object v2, v0

    if-eqz v18, :cond_171

    :try_start_161
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_164
    .catchall {:try_start_161 .. :try_end_164} :catchall_167

    move-object/from16 v19, v4

    goto :goto_173

    :catchall_167
    move-exception v0

    move-object/from16 v19, v4

    move-object v4, v0

    .end local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .local v19, "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    :try_start_16b
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_173

    .line 201
    .end local v18    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catch_16f
    move-exception v0

    goto :goto_178

    .line 197
    .end local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v18    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_171
    move-object/from16 v19, v4

    .end local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    :goto_173
    nop

    .end local v3    # "volumeUuid":Ljava/lang/String;
    .end local v5    # "freezers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/PackageFreezer;>;"
    .end local v6    # "loaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    .end local v7    # "parseFlags":I
    .end local v8    # "user":Landroid/content/pm/UserInfo;
    .end local v9    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .end local v10    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v11    # "sm":Landroid/os/storage/StorageManager;
    .end local v12    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v13    # "smInternal":Landroid/os/storage/StorageManagerInternal;
    .end local v15    # "flags":I
    .end local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .end local p0    # "this":Lcom/android/server/pm/StorageEventHelper;
    .end local p1    # "vol":Landroid/os/storage/VolumeInfo;
    throw v2
    :try_end_175
    .catch Ljava/lang/RuntimeException; {:try_start_16b .. :try_end_175} :catch_16f

    .line 201
    .end local v18    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local v3    # "volumeUuid":Ljava/lang/String;
    .restart local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v5    # "freezers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/PackageFreezer;>;"
    .restart local v6    # "loaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    .restart local v7    # "parseFlags":I
    .restart local v8    # "user":Landroid/content/pm/UserInfo;
    .restart local v9    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .restart local v10    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v11    # "sm":Landroid/os/storage/StorageManager;
    .restart local v12    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .restart local v13    # "smInternal":Landroid/os/storage/StorageManagerInternal;
    .restart local v15    # "flags":I
    .restart local p0    # "this":Lcom/android/server/pm/StorageEventHelper;
    .restart local p1    # "vol":Landroid/os/storage/VolumeInfo;
    :catch_175
    move-exception v0

    move-object/from16 v19, v4

    .end local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    :goto_178
    nop

    .line 206
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v2, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v7

    .end local v7    # "parseFlags":I
    .local v18, "parseFlags":I
    const-string v7, "Failed to prepare storage: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v8    # "user":Landroid/content/pm/UserInfo;
    .end local v15    # "flags":I
    :goto_191
    move-object/from16 v2, p1

    move/from16 v7, v18

    move-object/from16 v4, v19

    const/4 v8, 0x0

    goto/16 :goto_10e

    .line 189
    .end local v18    # "parseFlags":I
    .end local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v7    # "parseFlags":I
    .restart local v8    # "user":Landroid/content/pm/UserInfo;
    :cond_19a
    move-object/from16 v19, v4

    move/from16 v18, v7

    .end local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .end local v7    # "parseFlags":I
    .restart local v18    # "parseFlags":I
    .restart local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    move-object/from16 v2, p1

    const/4 v8, 0x0

    goto/16 :goto_10e

    .line 210
    .end local v8    # "user":Landroid/content/pm/UserInfo;
    .end local v18    # "parseFlags":I
    .end local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v7    # "parseFlags":I
    :cond_1a3
    move-object/from16 v19, v4

    move/from16 v18, v7

    .end local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .end local v7    # "parseFlags":I
    .restart local v18    # "parseFlags":I
    .restart local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v2

    .line 211
    :try_start_1af
    sget-object v0, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    iget-object v4, v9, Lcom/android/server/pm/Settings$VersionInfo;->fingerprint:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x1

    xor-int/2addr v0, v4

    .line 212
    .local v0, "isUpgrade":Z
    if-eqz v0, :cond_1e7

    .line 213
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Partitions fingerprint changed from "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v9, Lcom/android/server/pm/Settings$VersionInfo;->fingerprint:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " to "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "; regranting permissions for "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x4

    invoke-static {v7, v4}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    goto :goto_1e7

    .line 223
    .end local v0    # "isUpgrade":Z
    :catchall_1e5
    move-exception v0

    goto :goto_246

    .line 217
    .restart local v0    # "isUpgrade":Z
    :cond_1e7
    :goto_1e7
    iget-object v4, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v4, v3, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onStorageVolumeMounted(Ljava/lang/String;Z)V

    .line 220
    invoke-virtual {v9}, Lcom/android/server/pm/Settings$VersionInfo;->forceCurrent()V

    .line 222
    iget-object v4, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v4}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    .line 223
    .end local v0    # "isUpgrade":Z
    monitor-exit v2
    :try_end_1f7
    .catchall {:try_start_1af .. :try_end_1f7} :catchall_1e5

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 225
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1fe
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/PackageFreezer;

    .line 226
    .local v2, "freezer":Lcom/android/server/pm/PackageFreezer;
    invoke-virtual {v2}, Lcom/android/server/pm/PackageFreezer;->close()V

    .line 227
    .end local v2    # "freezer":Lcom/android/server/pm/PackageFreezer;
    goto :goto_1fe

    .line 229
    :cond_20e
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_228

    const-string v0, "PackageManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Loaded packages "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_228
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    iget-object v2, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v7, 0x1

    invoke-virtual {v0, v2, v7, v4, v6}, Lcom/android/server/pm/BroadcastHelper;->sendResourcesChangedBroadcastAndNotify(Lcom/android/server/pm/Computer;ZZLjava/util/ArrayList;)V

    .line 232
    iget-object v4, v1, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    monitor-enter v4

    .line 233
    :try_start_238
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    invoke-virtual/range {p1 .. p1}, Landroid/os/storage/VolumeInfo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 234
    monitor-exit v4

    .line 235
    return-void

    .line 234
    :catchall_243
    move-exception v0

    monitor-exit v4
    :try_end_245
    .catchall {:try_start_238 .. :try_end_245} :catchall_243

    throw v0

    .line 223
    :goto_246
    :try_start_246
    monitor-exit v2
    :try_end_247
    .catchall {:try_start_246 .. :try_end_247} :catchall_1e5

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    .line 153
    .end local v9    # "ver":Lcom/android/server/pm/Settings$VersionInfo;
    .end local v10    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v11    # "sm":Landroid/os/storage/StorageManager;
    .end local v12    # "umInternal":Lcom/android/server/pm/UserManagerInternal;
    .end local v13    # "smInternal":Landroid/os/storage/StorageManagerInternal;
    .end local v18    # "parseFlags":I
    .end local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .restart local v7    # "parseFlags":I
    :catchall_24b
    move-exception v0

    move-object/from16 v19, v4

    move/from16 v18, v7

    .end local v4    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    .end local v7    # "parseFlags":I
    .restart local v18    # "parseFlags":I
    .restart local v19    # "appDataHelper":Lcom/android/server/pm/AppDataHelper;
    :goto_250
    :try_start_250
    monitor-exit v8
    :try_end_251
    .catchall {:try_start_250 .. :try_end_251} :catchall_255

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v0

    :catchall_255
    move-exception v0

    goto :goto_250
.end method

.method private unloadPrivatePackages(Landroid/os/storage/VolumeInfo;)V
    .registers 4
    .param p1, "vol"    # Landroid/os/storage/VolumeInfo;

    .line 238
    iget-object v0, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/pm/StorageEventHelper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/pm/StorageEventHelper$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/StorageEventHelper;Landroid/os/storage/VolumeInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 239
    return-void
.end method

.method private unloadPrivatePackagesInner(Landroid/os/storage/VolumeInfo;)V
    .registers 23
    .param p1, "vol"    # Landroid/os/storage/VolumeInfo;

    .line 242
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v3, v2, Landroid/os/storage/VolumeInfo;->fsUuid:Ljava/lang/String;

    .line 243
    .local v3, "volumeUuid":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 244
    const-string v0, "PackageManager"

    const-string v4, "Unloading internal storage is probably a mistake; ignoring"

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    return-void

    .line 248
    :cond_14
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v12

    .line 249
    .local v12, "userIds":[I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v0

    .line 250
    .local v13, "unloaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerTracedLock;->acquireLock()Lcom/android/server/pm/PackageManagerTracedLock;

    move-result-object v14

    .line 251
    .local v14, "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :try_start_2a
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v15, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v15
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_133

    .line 252
    :try_start_32
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    .line 253
    invoke-virtual {v0, v3}, Lcom/android/server/pm/Settings;->getVolumePackagesLPr(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v16, v0

    .line 254
    .local v16, "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/pkg/PackageStateInternal;

    move-object/from16 v17, v4

    .line 255
    .local v17, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    if-nez v4, :cond_55

    goto :goto_40

    .line 257
    :cond_55
    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v4

    move-object v11, v4

    .line 258
    .local v11, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    const/16 v18, 0x1

    .line 260
    .local v18, "deleteFlags":I
    iget-object v4, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v8, "unloadPrivatePackagesInner"

    const/16 v9, 0xd

    const/4 v6, -0x1

    const/4 v7, 0x1

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/pm/PackageManagerService;->freezePackageForDelete(Ljava/lang/String;IILjava/lang/String;I)Lcom/android/server/pm/PackageFreezer;

    move-result-object v4
    :try_end_6d
    .catchall {:try_start_32 .. :try_end_6d} :catchall_b0

    move-object/from16 v19, v4

    .line 263
    .local v19, "freezer":Lcom/android/server/pm/PackageFreezer;
    :try_start_6f
    iget-object v4, v1, Lcom/android/server/pm/StorageEventHelper;->mDeletePackageHelper:Lcom/android/server/pm/DeletePackageHelper;

    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Lcom/android/server/pm/PackageRemovedInfo;

    invoke-direct {v10}, Lcom/android/server/pm/PackageRemovedInfo;-><init>()V
    :try_end_7a
    .catchall {:try_start_6f .. :try_end_7a} :catchall_c1

    const/16 v20, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object v8, v12

    move-object v2, v11

    .end local v11    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .local v2, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    move/from16 v11, v20

    :try_start_83
    invoke-virtual/range {v4 .. v11}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageLIF(Ljava/lang/String;Landroid/os/UserHandle;Z[IILcom/android/server/pm/PackageRemovedInfo;Z)Z

    move-result v4

    if-eqz v4, :cond_90

    .line 265
    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_aa

    .line 260
    :catchall_8d
    move-exception v0

    move-object v4, v0

    goto :goto_c4

    .line 267
    :cond_90
    const-string v4, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to unload "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/PackageState;->getPath()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_aa
    .catchall {:try_start_83 .. :try_end_aa} :catchall_8d

    .line 269
    :goto_aa
    if-eqz v19, :cond_b3

    :try_start_ac
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/pm/PackageFreezer;->close()V

    goto :goto_b3

    .line 278
    .end local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v16    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v17    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v18    # "deleteFlags":I
    .end local v19    # "freezer":Lcom/android/server/pm/PackageFreezer;
    :catchall_b0
    move-exception v0

    goto/16 :goto_136

    .line 274
    .restart local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v16    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v17    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v18    # "deleteFlags":I
    :cond_b3
    :goto_b3
    invoke-static {}, Lcom/android/internal/policy/AttributeCache;->instance()Lcom/android/internal/policy/AttributeCache;

    move-result-object v4

    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/internal/policy/AttributeCache;->removePackage(Ljava/lang/String;)V
    :try_end_be
    .catchall {:try_start_ac .. :try_end_be} :catchall_b0

    .line 275
    .end local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v17    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v18    # "deleteFlags":I
    move-object/from16 v2, p1

    goto :goto_40

    .line 260
    .restart local v11    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v17    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v18    # "deleteFlags":I
    .restart local v19    # "freezer":Lcom/android/server/pm/PackageFreezer;
    :catchall_c1
    move-exception v0

    move-object v2, v11

    move-object v4, v0

    .end local v11    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_c4
    if-eqz v19, :cond_cf

    :try_start_c6
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_ca

    goto :goto_cf

    :catchall_ca
    move-exception v0

    move-object v5, v0

    :try_start_cc
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_cf
    :goto_cf
    nop

    .end local v3    # "volumeUuid":Ljava/lang/String;
    .end local v12    # "userIds":[I
    .end local v13    # "unloaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    .end local v14    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local p0    # "this":Lcom/android/server/pm/StorageEventHelper;
    .end local p1    # "vol":Landroid/os/storage/VolumeInfo;
    throw v4

    .line 277
    .end local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v17    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v18    # "deleteFlags":I
    .end local v19    # "freezer":Lcom/android/server/pm/PackageFreezer;
    .restart local v3    # "volumeUuid":Ljava/lang/String;
    .restart local v12    # "userIds":[I
    .restart local v13    # "unloaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    .restart local v14    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local p0    # "this":Lcom/android/server/pm/StorageEventHelper;
    .restart local p1    # "vol":Landroid/os/storage/VolumeInfo;
    :cond_d1
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    .line 278
    .end local v16    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    monitor-exit v15
    :try_end_d7
    .catchall {:try_start_cc .. :try_end_d7} :catchall_b0

    :try_start_d7
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_133

    .line 279
    if-eqz v14, :cond_df

    invoke-virtual {v14}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V

    .line 281
    .end local v14    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :cond_df
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_f9

    const-string v0, "PackageManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unloaded packages "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    :cond_f9
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    iget-object v2, v1, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v4, v13}, Lcom/android/server/pm/BroadcastHelper;->sendResourcesChangedBroadcastAndNotify(Lcom/android/server/pm/Computer;ZZLjava/util/ArrayList;)V

    .line 284
    iget-object v2, v1, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    monitor-enter v2

    .line 285
    :try_start_108
    iget-object v0, v1, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    invoke-virtual/range {p1 .. p1}, Landroid/os/storage/VolumeInfo;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 286
    monitor-exit v2
    :try_end_112
    .catchall {:try_start_108 .. :try_end_112} :catchall_130

    .line 290
    invoke-static {}, Landroid/app/ResourcesManager;->getInstance()Landroid/app/ResourcesManager;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Landroid/os/storage/VolumeInfo;->getPath()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ResourcesManager;->invalidatePath(Ljava/lang/String;)V

    .line 292
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_122
    const/4 v2, 0x3

    if-ge v0, v2, :cond_12e

    .line 293
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 294
    invoke-static {}, Ljava/lang/System;->runFinalization()V

    .line 292
    add-int/lit8 v0, v0, 0x1

    goto :goto_122

    :cond_12e
    nop

    .line 296
    .end local v0    # "i":I
    return-void

    .line 286
    :catchall_130
    move-exception v0

    :try_start_131
    monitor-exit v2
    :try_end_132
    .catchall {:try_start_131 .. :try_end_132} :catchall_130

    throw v0

    .line 250
    .restart local v14    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    :catchall_133
    move-exception v0

    move-object v2, v0

    goto :goto_13b

    .line 278
    :goto_136
    :try_start_136
    monitor-exit v15
    :try_end_137
    .catchall {:try_start_136 .. :try_end_137} :catchall_b0

    :try_start_137
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .end local v3    # "volumeUuid":Ljava/lang/String;
    .end local v12    # "userIds":[I
    .end local v13    # "unloaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    .end local v14    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .end local p0    # "this":Lcom/android/server/pm/StorageEventHelper;
    .end local p1    # "vol":Landroid/os/storage/VolumeInfo;
    throw v0
    :try_end_13b
    .catchall {:try_start_137 .. :try_end_13b} :catchall_133

    .line 250
    .restart local v3    # "volumeUuid":Ljava/lang/String;
    .restart local v12    # "userIds":[I
    .restart local v13    # "unloaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/pm/pkg/AndroidPackage;>;"
    .restart local v14    # "installLock":Lcom/android/server/pm/PackageManagerTracedLock;
    .restart local p0    # "this":Lcom/android/server/pm/StorageEventHelper;
    .restart local p1    # "vol":Landroid/os/storage/VolumeInfo;
    :goto_13b
    if-eqz v14, :cond_146

    :try_start_13d
    invoke-virtual {v14}, Lcom/android/server/pm/PackageManagerTracedLock;->close()V
    :try_end_140
    .catchall {:try_start_13d .. :try_end_140} :catchall_141

    goto :goto_146

    :catchall_141
    move-exception v0

    move-object v4, v0

    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_146
    :goto_146
    throw v2
.end method


# virtual methods
.method public dumpLoadedVolumes(Ljava/io/PrintWriter;Lcom/android/server/pm/DumpState;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "dumpState"    # Lcom/android/server/pm/DumpState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 360
    invoke-virtual {p2}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 361
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 363
    :cond_9
    new-instance v0, Lcom/android/internal/util/IndentingPrintWriter;

    const-string v1, "  "

    const/16 v2, 0x78

    invoke-direct {v0, p1, v1, v2}, Lcom/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;I)V

    .line 364
    .local v0, "ipw":Lcom/android/internal/util/IndentingPrintWriter;
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->println()V

    .line 365
    const-string v1, "Loaded volumes:"

    invoke-virtual {v0, v1}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 366
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 367
    iget-object v1, p0, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    monitor-enter v1

    .line 368
    :try_start_20
    iget-object v2, p0, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v2

    if-nez v2, :cond_30

    .line 369
    const-string v2, "(none)"

    invoke-virtual {v0, v2}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto :goto_47

    .line 375
    :catchall_2e
    move-exception v2

    goto :goto_4c

    .line 371
    :cond_30
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_31
    iget-object v3, p0, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->size()I

    move-result v3

    if-ge v2, v3, :cond_47

    .line 372
    iget-object v3, p0, Lcom/android/server/pm/StorageEventHelper;->mLoadedVolumes:Landroid/util/ArraySet;

    invoke-virtual {v3, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 371
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    .line 375
    .end local v2    # "i":I
    :cond_47
    :goto_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_20 .. :try_end_48} :catchall_2e

    .line 376
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 377
    return-void

    .line 375
    :goto_4c
    :try_start_4c
    monitor-exit v1
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_2e

    throw v2
.end method

.method public onVolumeForgotten(Ljava/lang/String;)V
    .registers 11
    .param p1, "fsUuid"    # Ljava/lang/String;

    .line 105
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 106
    const-string v0, "PackageManager"

    const-string v1, "Forgetting internal storage is probably a mistake; ignoring"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    return-void

    .line 111
    :cond_e
    iget-object v0, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->boostPriorityForPackageManagerTracedLockedSection()V

    monitor-enter v0

    .line 112
    :try_start_16
    iget-object v1, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    .line 113
    invoke-virtual {v1, p1}, Lcom/android/server/pm/Settings;->getVolumePackagesLPr(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 114
    .local v1, "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_76

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 115
    .local v3, "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    const-string v4, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Destroying "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " because volume was forgotten"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v4, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    new-instance v5, Landroid/content/pm/VersionedPackage;

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, -0x1

    invoke-direct {v5, v6, v7}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    new-instance v6, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;-><init>(Landroid/content/pm/IPackageDeleteObserver;)V

    .line 119
    invoke-virtual {v6}, Landroid/content/pm/PackageManager$LegacyPackageDeleteObserver;->getBinder()Landroid/content/pm/IPackageDeleteObserver2;

    move-result-object v6

    .line 117
    const/4 v7, 0x0

    const/4 v8, 0x2

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/android/server/pm/PackageManagerService;->deletePackageVersioned(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;II)V

    .line 124
    invoke-static {}, Lcom/android/internal/policy/AttributeCache;->instance()Lcom/android/internal/policy/AttributeCache;

    move-result-object v4

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/internal/policy/AttributeCache;->removePackage(Ljava/lang/String;)V

    .line 125
    .end local v3    # "ps":Lcom/android/server/pm/pkg/PackageStateInternal;
    goto :goto_22

    .line 129
    .end local v1    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :catchall_74
    move-exception v1

    goto :goto_87

    .line 127
    .restart local v1    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :cond_76
    iget-object v2, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2, p1}, Lcom/android/server/pm/Settings;->onVolumeForgotten(Ljava/lang/String;)V

    .line 128
    iget-object v2, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    .line 129
    .end local v1    # "packages":Ljava/util/List;, "Ljava/util/List<+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    monitor-exit v0
    :try_end_83
    .catchall {:try_start_16 .. :try_end_83} :catchall_74

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    .line 130
    return-void

    .line 129
    :goto_87
    :try_start_87
    monitor-exit v0
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_74

    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->resetPriorityAfterPackageManagerTracedLockedSection()V

    throw v1
.end method

.method public onVolumeStateChanged(Landroid/os/storage/VolumeInfo;II)V
    .registers 6
    .param p1, "vol"    # Landroid/os/storage/VolumeInfo;
    .param p2, "oldState"    # I
    .param p3, "newState"    # I

    .line 82
    iget v0, p1, Landroid/os/storage/VolumeInfo;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_31

    .line 83
    iget v0, p1, Landroid/os/storage/VolumeInfo;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_29

    .line 84
    invoke-virtual {p1}, Landroid/os/storage/VolumeInfo;->getFsUuid()Ljava/lang/String;

    move-result-object v0

    .line 88
    .local v0, "volumeUuid":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v1, v0}, Lcom/android/server/pm/UserManagerService;->reconcileUsers(Ljava/lang/String;)V

    .line 89
    iget-object v1, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/android/server/pm/StorageEventHelper;->reconcileApps(Lcom/android/server/pm/Computer;Ljava/lang/String;)V

    .line 93
    iget-object v1, p0, Lcom/android/server/pm/StorageEventHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mInstallerService:Lcom/android/server/pm/PackageInstallerService;

    invoke-virtual {v1, v0}, Lcom/android/server/pm/PackageInstallerService;->onPrivateVolumeMounted(Ljava/lang/String;)V

    .line 95
    invoke-direct {p0, p1}, Lcom/android/server/pm/StorageEventHelper;->loadPrivatePackages(Landroid/os/storage/VolumeInfo;)V

    .line 97
    .end local v0    # "volumeUuid":Ljava/lang/String;
    :cond_28
    goto :goto_31

    :cond_29
    iget v0, p1, Landroid/os/storage/VolumeInfo;->state:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_28

    .line 98
    invoke-direct {p0, p1}, Lcom/android/server/pm/StorageEventHelper;->unloadPrivatePackages(Landroid/os/storage/VolumeInfo;)V

    .line 101
    :cond_31
    :goto_31
    return-void
.end method

.method public reconcileApps(Lcom/android/server/pm/Computer;Ljava/lang/String;)V
    .registers 17
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "volumeUuid"    # Ljava/lang/String;

    .line 304
    invoke-direct {p0, p1}, Lcom/android/server/pm/StorageEventHelper;->collectAbsoluteCodePaths(Lcom/android/server/pm/Computer;)Ljava/util/List;

    move-result-object v0

    .line 305
    .local v0, "absoluteCodePaths":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 307
    .local v1, "filesToDelete":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    nop

    .line 308
    invoke-static/range {p2 .. p2}, Landroid/os/Environment;->getDataAppDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 307
    invoke-static {v2}, Landroid/os/FileUtils;->listFilesOrEmpty(Ljava/io/File;)[Ljava/io/File;

    move-result-object v2

    .line 309
    .local v2, "files":[Ljava/io/File;
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_11
    if-ge v5, v3, :cond_5f

    aget-object v6, v2, v5

    .line 310
    .local v6, "file":Ljava/io/File;
    invoke-static {v6}, Landroid/content/pm/parsing/ApkLiteParseUtils;->isApkFile(Ljava/io/File;)Z

    move-result v7

    if-nez v7, :cond_21

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2d

    .line 311
    :cond_21
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/pm/PackageInstallerService;->isStageName(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2d

    const/4 v7, 0x1

    goto :goto_2e

    :cond_2d
    move v7, v4

    .line 312
    .local v7, "isPackage":Z
    :goto_2e
    if-nez v7, :cond_31

    .line 314
    goto :goto_5c

    .line 317
    :cond_31
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    .line 319
    .local v8, "absolutePath":Ljava/lang/String;
    const/4 v9, 0x0

    .line 320
    .local v9, "pathValid":Z
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v10

    .line 321
    .local v10, "absoluteCodePathCount":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_3b
    if-ge v11, v10, :cond_4f

    .line 322
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 323
    .local v12, "absoluteCodePath":Ljava/lang/String;
    invoke-virtual {v12, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4b

    .line 324
    const/4 v9, 0x1

    .line 325
    goto :goto_4f

    .line 323
    :cond_4b
    nop

    .line 321
    .end local v12    # "absoluteCodePath":Ljava/lang/String;
    add-int/lit8 v11, v11, 0x1

    goto :goto_3b

    .line 329
    .end local v11    # "i":I
    :cond_4f
    :goto_4f
    if-nez v9, :cond_5c

    .line 330
    if-nez v1, :cond_59

    .line 331
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v11

    .line 333
    :cond_59
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    .end local v6    # "file":Ljava/io/File;
    .end local v7    # "isPackage":Z
    .end local v8    # "absolutePath":Ljava/lang/String;
    .end local v9    # "pathValid":Z
    .end local v10    # "absoluteCodePathCount":I
    :cond_5c
    :goto_5c
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 337
    :cond_5f
    if-eqz v1, :cond_8e

    .line 338
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    .line 339
    .local v3, "fileToDeleteCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_66
    if-ge v4, v3, :cond_8c

    .line 340
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 341
    .local v5, "fileToDelete":Ljava/io/File;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Destroying orphaned at "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x5

    invoke-static {v7, v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    .line 342
    move-object v6, p0

    iget-object v7, v6, Lcom/android/server/pm/StorageEventHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-virtual {v7, v5}, Lcom/android/server/pm/RemovePackageHelper;->removeCodePath(Ljava/io/File;)V

    .line 339
    .end local v5    # "fileToDelete":Ljava/io/File;
    add-int/lit8 v4, v4, 0x1

    goto :goto_66

    :cond_8c
    move-object v6, p0

    goto :goto_8f

    .line 337
    .end local v3    # "fileToDeleteCount":I
    .end local v4    # "i":I
    :cond_8e
    move-object v6, p0

    .line 345
    :goto_8f
    return-void
.end method
