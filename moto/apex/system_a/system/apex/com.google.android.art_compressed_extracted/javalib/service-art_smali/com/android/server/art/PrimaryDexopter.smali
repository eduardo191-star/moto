.class public Lcom/android/server/art/PrimaryDexopter;
.super Lcom/android/server/art/Dexopter;
.source "PrimaryDexopter.java"


# instance fields
.field private final mSharedGid:I

.field private final mSnapshot:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V
    .registers 10

    move-object v0, p1

    .line 63
    new-instance p1, Lcom/android/server/art/Dexopter$Injector;

    invoke-direct {p1, v0, p2, p3}, Lcom/android/server/art/Dexopter$Injector;-><init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;)V

    move-object p2, p4

    move-object p3, p5

    move-object p4, p6

    move-object p5, p7

    move-object p6, p8

    invoke-direct/range {p0 .. p6}, Lcom/android/server/art/PrimaryDexopter;-><init>(Lcom/android/server/art/Dexopter$Injector;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/Dexopter$Injector;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V
    .registers 13

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    .line 71
    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/Dexopter;-><init>(Lcom/android/server/art/Dexopter$Injector;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V

    .line 72
    iput-object p2, v0, Lcom/android/server/art/PrimaryDexopter;->mSnapshot:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    .line 73
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p0

    if-gez p0, :cond_16

    const/16 p0, 0x3e8

    .line 74
    iput p0, v0, Lcom/android/server/art/PrimaryDexopter;->mSharedGid:I

    goto :goto_20

    .line 76
    :cond_16
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->getSharedAppGid(I)I

    move-result p0

    iput p0, v0, Lcom/android/server/art/PrimaryDexopter;->mSharedGid:I

    .line 78
    :goto_20
    iget p0, v0, Lcom/android/server/art/PrimaryDexopter;->mSharedGid:I

    if-ltz p0, :cond_25

    return-void

    .line 79
    :cond_25
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 81
    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 80
    const-string p2, "Unable to get shared gid for package \'%s\' (app ID: %d)"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private isSharedLibrary()Z
    .registers 2

    .line 231
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/pm/PackageStateModulesUtils;->isLoadableInOtherProcesses(Lcom/android/server/pm/pkg/PackageState;Z)Z

    move-result p0

    return p0
.end method

.method private maybeCreateSdc(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;Ljava/lang/String;Z)V
    .registers 5

    const/4 v0, 0x1

    .line 206
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/PrimaryDexopter;->getPermissionSettings(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    move-result-object v0

    .line 209
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    .line 208
    invoke-static {p1, p2, p3, v0}, Lcom/android/server/art/AidlUtils;->buildOutputSecureDexMetadataCompanion(Ljava/lang/String;Ljava/lang/String;ZLcom/android/server/art/OutputArtifacts$PermissionSettings;)Lcom/android/server/art/OutputSecureDexMetadataCompanion;

    move-result-object p1

    .line 212
    :try_start_d
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->maybeCreateSdc(Lcom/android/server/art/OutputSecureDexMetadataCompanion;)V
    :try_end_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_d .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p0

    .line 214
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Failed to create sdc for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->sdcPath:Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    invoke-static {p1}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method protected buildDmPath(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Lcom/android/server/art/DexMetadataPath;
    .registers 2

    .line 189
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->buildDexMetadataPath(Ljava/lang/String;)Lcom/android/server/art/DexMetadataPath;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic buildDmPath(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/DexMetadataPath;
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->buildDmPath(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Lcom/android/server/art/DexMetadataPath;

    move-result-object p0

    return-object p0
.end method

.method protected buildOutputProfile(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;Z)Lcom/android/server/art/OutputProfile;
    .registers 9

    .line 176
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    iget v3, p0, Lcom/android/server/art/PrimaryDexopter;->mSharedGid:I

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 177
    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result v5

    const/16 v2, 0x3e8

    move-object v1, p1

    move v4, p2

    .line 176
    invoke-static/range {v0 .. v5}, Lcom/android/server/art/PrimaryDexUtils;->buildOutputProfile(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;IIZZ)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic buildOutputProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputProfile;
    .registers 3

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/PrimaryDexopter;->buildOutputProfile(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;Z)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    return-object p0
.end method

.method protected buildRefProfilePathAsInput(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Lcom/android/server/art/ProfilePath;
    .registers 2

    .line 169
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-static {p0, p1}, Lcom/android/server/art/PrimaryDexUtils;->buildRefProfilePathAsInput(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic buildRefProfilePathAsInput(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/ProfilePath;
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->buildRefProfilePathAsInput(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method protected getAllAbis(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Ljava/util/List;
    .registers 4

    .line 160
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 161
    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/PrimaryDexopter;->mSnapshot:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    .line 160
    invoke-static {v0, v1, p0, p1}, Lcom/android/server/art/Utils;->getUsedPrimaryDexAbis(Lcom/android/server/art/DexUseManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getAllAbis(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->getAllAbis(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getCurProfiles(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Ljava/util/List;
    .registers 3

    .line 183
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-static {v0, p0, p1}, Lcom/android/server/art/PrimaryDexUtils;->getCurProfiles(Landroid/os/UserManager;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getCurProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->getCurProfiles(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getDexInfoList()Ljava/util/List;
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkg:Lcom/android/server/pm/pkg/AndroidPackage;

    invoke-static {v0, p0}, Lcom/android/server/art/PrimaryDexUtils;->getDetailedDexInfo(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getExternalProfiles(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Ljava/util/List;
    .registers 2

    .line 135
    invoke-static {p1}, Lcom/android/server/art/PrimaryDexUtils;->getExternalProfiles(Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getExternalProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->getExternalProfiles(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getPermissionSettings(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;
    .registers 5

    const/4 p1, 0x0

    const/4 v0, 0x1

    const/16 v1, 0x3e8

    .line 146
    invoke-static {v1, v1, p1, v0}, Lcom/android/server/art/AidlUtils;->buildFsPermission(IIZZ)Lcom/android/server/art/FsPermission;

    move-result-object p1

    .line 149
    iget p0, p0, Lcom/android/server/art/PrimaryDexopter;->mSharedGid:I

    invoke-static {v1, p0, p2}, Lcom/android/server/art/AidlUtils;->buildFsPermission(IIZ)Lcom/android/server/art/FsPermission;

    move-result-object p0

    const/4 p2, 0x0

    .line 153
    invoke-static {p1, p0, p2}, Lcom/android/server/art/AidlUtils;->buildPermissionSettings(Lcom/android/server/art/FsPermission;Lcom/android/server/art/FsPermission;Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;)Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getPermissionSettings(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;
    .registers 3

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/PrimaryDexopter;->getPermissionSettings(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    move-result-object p0

    return-object p0
.end method

.method protected isDexFileFound(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z
    .registers 5

    const/4 v0, 0x0

    .line 124
    :try_start_1
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/android/server/art/IArtd;->getDexFileVisibility(Ljava/lang/String;)I

    move-result p0
    :try_end_f
    .catch Landroid/os/ServiceSpecificException; {:try_start_1 .. :try_end_f} :catch_14
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_f} :catch_14

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v0

    :catch_14
    move-exception p0

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to get visibility of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method protected bridge synthetic isDexFileFound(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->isDexFileFound(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z

    move-result p0

    return p0
.end method

.method protected isDexFilePublic(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic isDexFilePublic(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->isDexFilePublic(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z

    move-result p0

    return p0
.end method

.method protected isDexoptable(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z
    .registers 3

    .line 98
    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->hasCode()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 101
    :cond_8
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_21

    .line 102
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getSplitName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->splitName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_21
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic isDexoptable(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->isDexoptable(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z

    move-result p0

    return p0
.end method

.method protected isInDalvikCache()Z
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/art/Utils;->isInDalvikCache(Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/art/IArtd;)Z

    move-result p0

    return p0
.end method

.method protected needsToBeShared(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z
    .registers 3

    .line 109
    invoke-direct {p0}, Lcom/android/server/art/PrimaryDexopter;->isSharedLibrary()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    .line 110
    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    .line 111
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    .line 110
    invoke-virtual {v0, p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->isPrimaryDexUsedByOtherApps(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic needsToBeShared(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->needsToBeShared(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Z

    move-result p0

    return p0
.end method

.method protected onDexoptStart(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)V
    .registers 5

    .line 194
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-static {}, Lcom/android/server/art/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 195
    invoke-virtual {p0}, Lcom/android/server/art/PrimaryDexopter;->isInDalvikCache()Z

    move-result v0

    .line 196
    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->getAllAbis(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/Utils$Abi;

    .line 197
    invoke-virtual {v2}, Lcom/android/server/art/Utils$Abi;->isa()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v2, v0}, Lcom/android/server/art/PrimaryDexopter;->maybeCreateSdc(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;Ljava/lang/String;Z)V

    goto :goto_1a

    :cond_2e
    return-void
.end method

.method protected bridge synthetic onDexoptStart(Lcom/android/server/art/model/DetailedDexInfo;)V
    .registers 2

    .line 53
    check-cast p1, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/PrimaryDexopter;->onDexoptStart(Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;)V

    return-void
.end method

.method protected onDexoptTargetResult(Lcom/android/server/art/Dexopter$DexoptTarget;I)V
    .registers 4

    const/16 v0, 0x14

    if-ne p2, v0, :cond_2b

    .line 223
    iget-object p2, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p2}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result p2

    if-nez p2, :cond_2b

    .line 224
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object p0

    .line 226
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object p2

    check-cast p2, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    invoke-virtual {p2}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isInDalvikCache()Z

    move-result p1

    .line 225
    invoke-static {p2, v0, p1}, Lcom/android/server/art/AidlUtils;->buildSecureDexMetadataWithCompanionPaths(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    move-result-object p1

    .line 224
    invoke-interface {p0, p1}, Lcom/android/server/art/IArtd;->deleteSdmSdcFiles(Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;)J

    :cond_2b
    return-void
.end method
