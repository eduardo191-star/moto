.class public Lcom/android/server/art/SecondaryDexopter;
.super Lcom/android/server/art/Dexopter;
.source "SecondaryDexopter.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V
    .registers 9

    move-object v0, p1

    .line 47
    new-instance p1, Lcom/android/server/art/Dexopter$Injector;

    invoke-direct {p1, v0, p2, p3}, Lcom/android/server/art/Dexopter$Injector;-><init>(Landroid/content/Context;Lcom/android/server/art/model/Config;Ljava/util/concurrent/Executor;)V

    move-object p2, p4

    move-object p3, p5

    move-object p4, p6

    move-object p5, p7

    invoke-direct/range {p0 .. p5}, Lcom/android/server/art/SecondaryDexopter;-><init>(Lcom/android/server/art/Dexopter$Injector;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/Dexopter$Injector;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V
    .registers 6

    .line 55
    invoke-direct/range {p0 .. p5}, Lcom/android/server/art/Dexopter;-><init>(Lcom/android/server/art/Dexopter$Injector;Lcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/art/model/DexoptParams;Landroid/os/CancellationSignal;)V

    .line 56
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p0

    if-ltz p0, :cond_a

    return-void

    .line 57
    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Package \'"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\' has invalid app ID"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getUid(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)I
    .registers 2

    .line 156
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->userHandle()Landroid/os/UserHandle;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/os/UserHandle;->getUid(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method protected buildDmPath(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Lcom/android/server/art/DexMetadataPath;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected bridge synthetic buildDmPath(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/DexMetadataPath;
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->buildDmPath(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Lcom/android/server/art/DexMetadataPath;

    move-result-object p0

    return-object p0
.end method

.method protected buildOutputProfile(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;Z)Lcom/android/server/art/OutputProfile;
    .registers 4

    .line 137
    invoke-direct {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->getUid(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)I

    move-result v0

    .line 139
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/Dexopter$Injector;->isPreReboot()Z

    move-result p0

    .line 138
    invoke-static {p1, v0, v0, p2, p0}, Lcom/android/server/art/AidlUtils;->buildOutputProfileForSecondary(Ljava/lang/String;IIZZ)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic buildOutputProfile(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputProfile;
    .registers 3

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/SecondaryDexopter;->buildOutputProfile(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;Z)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    return-object p0
.end method

.method protected buildRefProfilePathAsInput(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Lcom/android/server/art/ProfilePath;
    .registers 2

    .line 130
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->buildProfilePathForSecondaryRefAsInput(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic buildRefProfilePathAsInput(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/ProfilePath;
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->buildRefProfilePathAsInput(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method protected getAllAbis(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Ljava/util/List;
    .registers 2

    .line 124
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->abiNames()Ljava/util/Set;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-static {p1, p0}, Lcom/android/server/art/Utils;->getAllAbisForNames(Ljava/util/Set;Lcom/android/server/pm/pkg/PackageState;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getAllAbis(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->getAllAbis(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getCurProfiles(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Ljava/util/List;
    .registers 2

    .line 146
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->buildProfilePathForSecondaryCur(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getCurProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->getCurProfiles(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getDexInfoList()Ljava/util/List;
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/android/server/art/Dexopter;->mInjector:Lcom/android/server/art/Dexopter$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/Dexopter$Injector;->getDexUseManager()Lcom/android/server/art/DexUseManagerLocal;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1, v1}, Lcom/android/server/art/DexUseManagerLocal;->getCheckedSecondaryDexInfo(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getExternalProfiles(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Ljava/util/List;
    .registers 2

    .line 101
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method protected bridge synthetic getExternalProfiles(Lcom/android/server/art/model/DetailedDexInfo;)Ljava/util/List;
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->getExternalProfiles(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected getPermissionSettings(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;
    .registers 5

    .line 108
    invoke-direct {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->getUid(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 113
    invoke-static {p1, p1, v0, v1}, Lcom/android/server/art/AidlUtils;->buildFsPermission(IIZZ)Lcom/android/server/art/FsPermission;

    move-result-object v0

    .line 116
    invoke-static {p1, p1, p2}, Lcom/android/server/art/AidlUtils;->buildFsPermission(IIZ)Lcom/android/server/art/FsPermission;

    move-result-object p2

    .line 117
    iget-object p0, p0, Lcom/android/server/art/Dexopter;->mPkgState:Lcom/android/server/pm/pkg/PackageState;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getSeInfo()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/server/art/AidlUtils;->buildSeContext(Ljava/lang/String;I)Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    move-result-object p0

    .line 118
    invoke-static {v0, p2, p0}, Lcom/android/server/art/AidlUtils;->buildPermissionSettings(Lcom/android/server/art/FsPermission;Lcom/android/server/art/FsPermission;Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;)Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getPermissionSettings(Lcom/android/server/art/model/DetailedDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;
    .registers 3

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/SecondaryDexopter;->getPermissionSettings(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;Z)Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    move-result-object p0

    return-object p0
.end method

.method protected isDexFileFound(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic isDexFileFound(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->isDexFileFound(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z

    move-result p0

    return p0
.end method

.method protected isDexFilePublic(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z
    .registers 2

    .line 88
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;->fileVisibility()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_8

    return p1

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method protected bridge synthetic isDexFilePublic(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->isDexFilePublic(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z

    move-result p0

    return p0
.end method

.method protected isDexoptable(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic isDexoptable(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->isDexoptable(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z

    move-result p0

    return p0
.end method

.method protected isInDalvikCache()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected needsToBeShared(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z
    .registers 2

    .line 83
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->isUsedByOtherApps()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic needsToBeShared(Lcom/android/server/art/model/DetailedDexInfo;)Z
    .registers 2

    .line 42
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    invoke-virtual {p0, p1}, Lcom/android/server/art/SecondaryDexopter;->needsToBeShared(Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;)Z

    move-result p0

    return p0
.end method
