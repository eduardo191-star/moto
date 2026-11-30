.class public Lcom/android/server/sdksandbox/SdkSandboxStorageManager;
.super Ljava/lang/Object;
.source "SdkSandboxStorageManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;,
        Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;,
        Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;,
        Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mLock:Ljava/lang/Object;

.field private final mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

.field private final mRootDir:Ljava/lang/String;

.field private final mSdkSandboxManagerLocal:Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

.field private final mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

.field private final mStorageManager:Landroid/os/storage/StorageManager;

.field private final mUserReconciliationCallbackMap:Landroid/util/ArrayMap;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;)Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreconcileSdkDataPackageDirs(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataPackageDirs(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetSdksUsed(Landroid/content/pm/ApplicationInfo;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdksUsed(Landroid/content/pm/ApplicationInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;Lcom/android/server/pm/PackageManagerLocal;)V
    .registers 11

    .line 86
    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;-><init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;Lcom/android/server/pm/PackageManagerLocal;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;Lcom/android/server/pm/PackageManagerLocal;Ljava/lang/String;)V
    .registers 7

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mUserReconciliationCallbackMap:Landroid/util/ArrayMap;

    .line 71
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    .line 101
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mContext:Landroid/content/Context;

    .line 102
    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mSdkSandboxManagerLocal:Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    .line 103
    iput-object p3, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 104
    iput-object p4, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    .line 105
    const-class p2, Landroid/os/storage/StorageManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/storage/StorageManager;

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    .line 106
    iput-object p5, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mRootDir:Ljava/lang/String;

    return-void
.end method

.method private destroySdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 19

    .line 471
    const-string v9, " error: "

    const-string v10, " packageName: "

    const-string v11, "Failed to destroy sdk data on user unlock for userId: "

    invoke-virtual/range {p0 .. p4}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v12

    .line 472
    new-array v0, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v12, v0}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto/16 :goto_9c

    .line 476
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Destroying sdk data package directory "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v13, "SdkSandboxManager"

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p4, :cond_36

    const/4 v0, 0x2

    :goto_34
    move v8, v0

    goto :goto_38

    :cond_36
    const/4 v0, 0x1

    goto :goto_34

    .line 484
    :goto_38
    :try_start_38
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    .line 485
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const-string v7, "default"
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_3e} :catch_4c

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v1, p1

    move/from16 v4, p2

    move-object/from16 v2, p3

    .line 484
    :try_start_45
    invoke-interface/range {v0 .. v8}, Lcom/android/server/pm/PackageManagerLocal;->reconcileSdkData(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IIILjava/lang/String;I)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_48} :catch_49

    goto :goto_74

    :catch_49
    move-exception v0

    :goto_4a
    move-object p0, v0

    goto :goto_52

    :catch_4c
    move-exception v0

    move/from16 v4, p2

    move-object/from16 v2, p3

    goto :goto_4a

    .line 488
    :goto_52
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 488
    invoke-static {v13, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    :goto_74
    :try_start_74
    invoke-static {v12}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_77} :catch_78

    goto :goto_9c

    :catch_78
    move-exception v0

    move-object p0, v0

    .line 496
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 503
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 496
    invoke-static {v13, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9c
    return-void
.end method

.method private getDataDirectory(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 508
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 509
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mRootDir:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/data"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 511
    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mRootDir:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/mnt/expand/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getPackageManager(I)Landroid/content/pm/PackageManager;
    .registers 3

    .line 464
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    return-object p0
.end method

.method private getSdkDataPackageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;
    .registers 6

    .line 265
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v0

    .line 266
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 269
    :try_start_8
    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getUserId(I)I

    move-result v1

    invoke-direct {p0, v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getVolumeUuidForPackage(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_28

    .line 276
    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getUserId(I)I

    move-result v2

    const/4 v3, 0x1

    .line 275
    invoke-virtual {p0, v1, v2, p1, v3}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    .line 279
    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getUserId(I)I

    move-result v0

    const/4 v3, 0x0

    .line 278
    invoke-virtual {p0, v1, v0, p1, v3}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    .line 280
    new-instance p1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    invoke-direct {p1, v2, p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :catch_28
    move-exception p0

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to find package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " error: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SdkSandboxManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private getSdkDataRootDirectory(Ljava/lang/String;IZ)Ljava/lang/String;
    .registers 5

    .line 517
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getDataDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_11

    const-string p0, "/misc_ce/"

    goto :goto_13

    :cond_11
    const-string p0, "/misc_de/"

    :goto_13
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "/sdksandbox"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSdksUsed(ILjava/lang/String;)Ljava/util/List;
    .registers 3

    .line 369
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getPackageManager(I)Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 p1, 0x400

    .line 371
    :try_start_6
    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 373
    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdksUsed(Landroid/content/pm/ApplicationInfo;)Ljava/util/List;

    move-result-object p0
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6 .. :try_end_e} :catch_f

    return-object p0

    .line 375
    :catch_f
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method private static getSdksUsed(Landroid/content/pm/ApplicationInfo;)Ljava/util/List;
    .registers 6

    .line 380
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 381
    invoke-virtual {p0}, Landroid/content/pm/ApplicationInfo;->getSharedLibraryInfos()Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    .line 382
    :goto_a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 383
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/SharedLibraryInfo;

    .line 384
    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getType()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1e

    goto :goto_25

    .line 387
    :cond_1e
    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_28
    return-object v0
.end method

.method private getUserId(I)I
    .registers 2

    .line 284
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p0

    .line 285
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    return p0
.end method

.method private getVolumeUuidForPackage(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 803
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getPackageManager(I)Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 p1, 0x0

    .line 804
    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 805
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->storageUuid:Ljava/util/UUID;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->-$$Nest$smconvertToVolumeUuid(Ljava/util/UUID;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private reconcileSdkDataPackageDirs(I)V
    .registers 5

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Reconciling sdk data package directories for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SdkSandboxManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;-><init>(Landroid/content/Context;I)V

    const/4 v2, 0x1

    .line 402
    invoke-direct {p0, p1, v2, v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataPackageDirs(IZLcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;)V

    const/4 v2, 0x0

    .line 403
    invoke-direct {p0, p1, v2, v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataPackageDirs(IZLcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;)V

    .line 404
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Reconciliation of sdk data package directories complete for "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private reconcileSdkDataPackageDirs(IZLcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;)V
    .registers 15

    .line 411
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getMountedVolumes()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 412
    :goto_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_53

    .line 413
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 414
    invoke-direct {p0, v3, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataRootDirectory(Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v4

    .line 415
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_22

    goto :goto_50

    :cond_22
    move v5, v1

    .line 420
    :goto_23
    array-length v6, v4

    if-ge v5, v6, :cond_50

    .line 421
    aget-object v6, v4, v5

    .line 424
    invoke-virtual {p3, v6}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->getUid(Ljava/lang/String;)I

    move-result v7

    .line 425
    iget-object v8, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mSdkSandboxManagerLocal:Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    .line 426
    invoke-interface {v8, v6, v7}, Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;->isInstrumentationRunning(Ljava/lang/String;I)Z

    move-result v7

    .line 428
    invoke-virtual {p3, v6}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->getVolumeUuid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    .line 429
    invoke-virtual {p3, v6}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->isUninstalled(Ljava/lang/String;)Z

    move-result v9

    .line 430
    invoke-virtual {p3, v6}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->usesSdk(Ljava/lang/String;)Z

    move-result v10

    if-nez v7, :cond_4d

    if-nez v9, :cond_4d

    if-eqz v8, :cond_4a

    if-nez v10, :cond_4d

    .line 432
    :cond_4a
    invoke-direct {p0, v3, p1, v6, p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->destroySdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)V

    :cond_4d
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    :cond_50
    :goto_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 438
    :cond_53
    invoke-virtual {p3}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->getInstalledPackagesUsingSdks()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 439
    :goto_5b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ba

    .line 440
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 441
    invoke-virtual {p3, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->getVolumeUuid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 443
    invoke-virtual {p0, v3, p1, v2, p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    .line 445
    new-instance v4, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-direct {v4, v3}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    .line 446
    invoke-virtual {p3, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->getSdksUsed(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    .line 447
    invoke-virtual {v4, v5}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->isValid(Ljava/util/Set;)Z

    move-result v4

    if-eqz v4, :cond_7f

    goto :goto_5b

    .line 451
    :cond_7f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Reconciling missing package directory for: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SdkSandboxManager"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    invoke-virtual {p3, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->getUid(Ljava/lang/String;)I

    move-result v4

    const/4 v6, -0x1

    if-ne v4, v6, :cond_b1

    .line 454
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to get uid for reconcilation of "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5b

    .line 458
    :cond_b1
    new-instance v3, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {v3, v4, v2}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    .line 459
    invoke-direct {p0, v3, v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataSubDirs(Lcom/android/server/sdksandbox/CallingInfo;Z)V

    goto :goto_5b

    :cond_ba
    return-void
.end method

.method private reconcileSdkDataSubDirs(Lcom/android/server/sdksandbox/CallingInfo;Z)V
    .registers 15

    .line 290
    const-string v1, " error: "

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v0

    .line 291
    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getUserId(I)I

    move-result v6

    .line 292
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 293
    invoke-direct {p0, v6, v4}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdksUsed(ILjava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 294
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-string v11, "SdkSandboxManager"

    if-eqz v3, :cond_53

    if-eqz p2, :cond_3e

    .line 296
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Running instrumentation for the sdk-sandbox process belonging to client app "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " (uid = "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "). However client app doesn\'t depend on any SDKs. Only creating \"shared\" sdk sandbox data sub directory"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v11, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_53

    .line 303
    :cond_3e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "No SDKs used. Skipping SDK data reconcilation for "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 309
    :cond_53
    :goto_53
    :try_start_53
    invoke-direct {p0, v6, v4}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getVolumeUuidForPackage(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_57} :catch_106

    const/4 p2, 0x0

    .line 315
    invoke-virtual {p0, v3, v6, v4, p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    .line 316
    new-instance v7, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-direct {v7, v5}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    move-object v5, v7

    .line 318
    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v7

    .line 319
    iget-object v8, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mContext:Landroid/content/Context;

    const-class v9, Landroid/os/UserManager;

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/os/UserManager;

    .line 323
    new-instance v9, Landroid/util/ArraySet;

    invoke-direct {v9, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 324
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 325
    invoke-virtual {v8, v0}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(Landroid/os/UserHandle;)Z

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_96

    .line 327
    invoke-virtual {p0, v3, v6, v4, v8}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    .line 328
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-direct {v0, p2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    .line 331
    invoke-virtual {v0, v9}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->isValid(Ljava/util/Set;)Z

    move-result p2

    xor-int/2addr p2, v8

    .line 332
    invoke-virtual {v5, v9}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->isValid(Ljava/util/Set;)Z

    move-result v0

    xor-int/2addr v0, v8

    const/4 v8, 0x3

    :goto_94
    move v10, v8

    goto :goto_9c

    .line 335
    :cond_96
    invoke-virtual {v5, v9}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->isValid(Ljava/util/Set;)Z

    move-result v0

    xor-int/2addr v0, v8

    goto :goto_94

    :goto_9c
    if-nez p2, :cond_b6

    if-eqz v0, :cond_a1

    goto :goto_b6

    .line 360
    :cond_a1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Skipping SDK data reconcilation for "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 341
    :cond_b6
    :goto_b6
    invoke-virtual {v5, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->generateSubDirNames(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 344
    :try_start_ba
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mPackageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const-string v9, "default"

    const/4 v8, -0x1

    invoke-interface/range {v2 .. v10}, Lcom/android/server/pm/PackageManagerLocal;->reconcileSdkData(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IIILjava/lang/String;I)V

    .line 353
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "SDK data reconciled for "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d6
    .catch Ljava/lang/Exception; {:try_start_ba .. :try_end_d6} :catch_d7

    goto :goto_105

    :catch_d7
    move-exception v0

    move-object p0, v0

    .line 356
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Failed to reconcileSdkData for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " subDirNames: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", "

    .line 357
    invoke-static {p2, v5}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 356
    invoke-static {v11, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_105
    return-void

    :catch_106
    move-exception v0

    move-object p0, v0

    .line 311
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Failed to find package "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v11, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public getInternalStorageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/List;
    .registers 9

    .line 237
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    move-result-object p1

    if-nez p1, :cond_c

    .line 240
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 243
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 245
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 246
    :try_start_14
    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getCeDataDir()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    .line 247
    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getDeDataDir()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    .line 249
    const-string p1, "shared"

    const-string v3, "sandbox"

    filled-new-array {p1, v3}, [Ljava/lang/String;

    move-result-object p1

    .line 250
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v3, 0x0

    :goto_33
    const/4 v4, 0x2

    if-ge v3, v4, :cond_58

    .line 254
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getInternalSubDir(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    .line 256
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v6, v5}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getInternalSubDir(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    .line 257
    new-instance v6, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    invoke-direct {v6, v4, v5}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :catchall_56
    move-exception p1

    goto :goto_5a

    .line 259
    :cond_58
    monitor-exit p0

    return-object v0

    .line 260
    :goto_5a
    monitor-exit p0
    :try_end_5b
    .catchall {:try_start_14 .. :try_end_5b} :catchall_56

    throw p1
.end method

.method getMountedVolumes()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 786
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 787
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 789
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mRootDir:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/mnt/expand"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_28

    goto :goto_34

    :cond_28
    const/4 v1, 0x0

    .line 794
    :goto_29
    array-length v2, p0

    if-ge v1, v2, :cond_34

    .line 795
    aget-object v2, p0, v1

    .line 796
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_34
    :goto_34
    return-object v0
.end method

.method public getSdkDataPackageDirectory(Ljava/lang/String;ILjava/lang/String;Z)Ljava/lang/String;
    .registers 6

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1, p2, p4}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataRootDirectory(Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSdkStorageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;Ljava/lang/String;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;
    .registers 5

    .line 175
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    move-result-object p1

    if-nez p1, :cond_d

    .line 178
    new-instance p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 181
    :cond_d
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 182
    :try_start_10
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getCeDataDir()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    .line 183
    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getDeDataDir()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 184
    invoke-virtual {v0, p2, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getSdkSubDir(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 185
    invoke-virtual {v1, p2, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getSdkSubDir(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 186
    new-instance p2, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    invoke-direct {p2, v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit p0

    return-object p2

    :catchall_32
    move-exception p1

    .line 187
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_10 .. :try_end_34} :catchall_32

    throw p1
.end method

.method public getSdkStorageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/util/List;
    .registers 10

    .line 191
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->getSdkDataPackageDirInfo(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    move-result-object p1

    if-nez p1, :cond_c

    .line 194
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 197
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 199
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 200
    :try_start_14
    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getCeDataDir()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    .line 201
    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->getDeDataDir()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;-><init>(Ljava/lang/String;)V

    .line 207
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getSdkNames()Ljava/util/ArrayList;

    move-result-object p1

    .line 208
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_2f
    if-ge v4, v3, :cond_53

    .line 212
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v6, 0x1

    invoke-virtual {v1, v5, v6}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getSdkSubDir(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    .line 214
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v7, v6}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$SubDirectories;->getSdkSubDir(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    .line 215
    new-instance v7, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    invoke-direct {v7, v5, v6}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    :catchall_51
    move-exception p1

    goto :goto_55

    .line 217
    :cond_53
    monitor-exit p0

    return-object v0

    .line 218
    :goto_55
    monitor-exit p0
    :try_end_56
    .catchall {:try_start_14 .. :try_end_56} :catchall_51

    throw p1
.end method

.method public notifyInstrumentationStarted(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 4

    .line 110
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 111
    :try_start_4
    invoke-direct {p0, p1, v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataSubDirs(Lcom/android/server/sdksandbox/CallingInfo;Z)V

    .line 112
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public onPackageAddedOrUpdated(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 5

    .line 122
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Preparing SDK data on package added or update for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 124
    :try_start_1a
    invoke-direct {p0, p1, v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataSubDirs(Lcom/android/server/sdksandbox/CallingInfo;Z)V

    .line 125
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_1f

    throw p0
.end method

.method public onUserUnlocking(I)V
    .registers 6

    .line 135
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 136
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataPackageDirs(I)V

    .line 137
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_3e

    .line 139
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->reconcileOnVolumeMount()Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 143
    :cond_10
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$1;-><init>(Lcom/android/server/sdksandbox/SdkSandboxStorageManager;I)V

    .line 157
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mUserReconciliationCallbackMap:Landroid/util/ArrayMap;

    monitor-enter v1

    .line 158
    :try_start_18
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mUserReconciliationCallbackMap:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 159
    monitor-exit v1

    return-void

    :catchall_26
    move-exception p0

    goto :goto_3c

    .line 161
    :cond_28
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mUserReconciliationCallbackMap:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_18 .. :try_end_32} :catchall_26

    .line 163
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mStorageManager:Landroid/os/storage/StorageManager;

    .line 164
    invoke-static {}, Lcom/android/sdksandbox/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    .line 163
    invoke-virtual {p0, p1, v0}, Landroid/os/storage/StorageManager;->registerStorageVolumeCallback(Ljava/util/concurrent/Executor;Landroid/os/storage/StorageManager$StorageVolumeCallback;)V

    return-void

    .line 162
    :goto_3c
    :try_start_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_26

    throw p0

    :catchall_3e
    move-exception p0

    .line 137
    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw p0
.end method

.method public prepareSdkDataOnLoad(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 5

    .line 168
    const-string v0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Preparing SDK data on load for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 170
    :try_start_1a
    invoke-direct {p0, p1, v1}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->reconcileSdkDataSubDirs(Lcom/android/server/sdksandbox/CallingInfo;Z)V

    .line 171
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_1f

    throw p0
.end method
