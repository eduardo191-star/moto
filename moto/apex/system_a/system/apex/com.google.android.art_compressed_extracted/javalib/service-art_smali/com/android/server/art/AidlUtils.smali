.class public abstract Lcom/android/server/art/AidlUtils;
.super Ljava/lang/Object;
.source "AidlUtils.java"


# direct methods
.method private static buildArtifactsPath(Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/android/server/art/ArtifactsPath;
    .registers 5

    .line 39
    new-instance v0, Lcom/android/server/art/ArtifactsPath;

    invoke-direct {v0}, Lcom/android/server/art/ArtifactsPath;-><init>()V

    .line 40
    iput-object p0, v0, Lcom/android/server/art/ArtifactsPath;->dexPath:Ljava/lang/String;

    .line 41
    iput-object p1, v0, Lcom/android/server/art/ArtifactsPath;->isa:Ljava/lang/String;

    .line 42
    iput-boolean p2, v0, Lcom/android/server/art/ArtifactsPath;->isInDalvikCache:Z

    .line 43
    iput-boolean p3, v0, Lcom/android/server/art/ArtifactsPath;->isPreReboot:Z

    return-object v0
.end method

.method public static buildArtifactsPathAsInput(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;
    .registers 4

    const/4 v0, 0x0

    .line 52
    invoke-static {p0, p1, p2, v0}, Lcom/android/server/art/AidlUtils;->buildArtifactsPath(Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    return-object p0
.end method

.method public static buildArtifactsPathAsInputPreReboot(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ArtifactsPath;
    .registers 4

    const/4 v0, 0x1

    .line 60
    invoke-static {p0, p1, p2, v0}, Lcom/android/server/art/AidlUtils;->buildArtifactsPath(Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    return-object p0
.end method

.method public static buildDexMetadataPath(Ljava/lang/String;)Lcom/android/server/art/DexMetadataPath;
    .registers 2

    .line 81
    new-instance v0, Lcom/android/server/art/DexMetadataPath;

    invoke-direct {v0}, Lcom/android/server/art/DexMetadataPath;-><init>()V

    .line 82
    iput-object p0, v0, Lcom/android/server/art/DexMetadataPath;->dexPath:Ljava/lang/String;

    return-object v0
.end method

.method public static buildFsPermission(IIZ)Lcom/android/server/art/FsPermission;
    .registers 4

    const/4 v0, 0x0

    .line 76
    invoke-static {p0, p1, p2, v0}, Lcom/android/server/art/AidlUtils;->buildFsPermission(IIZZ)Lcom/android/server/art/FsPermission;

    move-result-object p0

    return-object p0
.end method

.method public static buildFsPermission(IIZZ)Lcom/android/server/art/FsPermission;
    .registers 5

    .line 66
    new-instance v0, Lcom/android/server/art/FsPermission;

    invoke-direct {v0}, Lcom/android/server/art/FsPermission;-><init>()V

    .line 67
    iput p0, v0, Lcom/android/server/art/FsPermission;->uid:I

    .line 68
    iput p1, v0, Lcom/android/server/art/FsPermission;->gid:I

    .line 69
    iput-boolean p2, v0, Lcom/android/server/art/FsPermission;->isOtherReadable:Z

    .line 70
    iput-boolean p3, v0, Lcom/android/server/art/FsPermission;->isOtherExecutable:Z

    return-object v0
.end method

.method public static buildOutputArtifacts(Ljava/lang/String;Ljava/lang/String;ZLcom/android/server/art/OutputArtifacts$PermissionSettings;Z)Lcom/android/server/art/OutputArtifacts;
    .registers 6

    .line 100
    new-instance v0, Lcom/android/server/art/OutputArtifacts;

    invoke-direct {v0}, Lcom/android/server/art/OutputArtifacts;-><init>()V

    .line 102
    invoke-static {p0, p1, p2, p4}, Lcom/android/server/art/AidlUtils;->buildArtifactsPath(Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/art/OutputArtifacts;->artifactsPath:Lcom/android/server/art/ArtifactsPath;

    .line 103
    iput-object p3, v0, Lcom/android/server/art/OutputArtifacts;->permissionSettings:Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    return-object v0
.end method

.method private static buildOutputProfile(Lcom/android/server/art/ProfilePath$WritableProfilePath;IIZ)Lcom/android/server/art/OutputProfile;
    .registers 6

    .line 182
    new-instance v0, Lcom/android/server/art/OutputProfile;

    invoke-direct {v0}, Lcom/android/server/art/OutputProfile;-><init>()V

    .line 183
    new-instance v1, Lcom/android/server/art/ProfilePath$TmpProfilePath;

    invoke-direct {v1}, Lcom/android/server/art/ProfilePath$TmpProfilePath;-><init>()V

    iput-object v1, v0, Lcom/android/server/art/OutputProfile;->profilePath:Lcom/android/server/art/ProfilePath$TmpProfilePath;

    .line 184
    iput-object p0, v1, Lcom/android/server/art/ProfilePath$TmpProfilePath;->finalPath:Lcom/android/server/art/ProfilePath$WritableProfilePath;

    .line 185
    const-string p0, ""

    iput-object p0, v1, Lcom/android/server/art/ProfilePath$TmpProfilePath;->id:Ljava/lang/String;

    .line 186
    iput-object p0, v1, Lcom/android/server/art/ProfilePath$TmpProfilePath;->tmpPath:Ljava/lang/String;

    .line 187
    invoke-static {p1, p2, p3}, Lcom/android/server/art/AidlUtils;->buildFsPermission(IIZ)Lcom/android/server/art/FsPermission;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/art/OutputProfile;->fsPermission:Lcom/android/server/art/FsPermission;

    return-object v0
.end method

.method public static buildOutputProfileForPrimary(Ljava/lang/String;Ljava/lang/String;IIZZ)Lcom/android/server/art/OutputProfile;
    .registers 6

    .line 194
    invoke-static {p0, p1, p5}, Lcom/android/server/art/AidlUtils;->buildPrimaryRefProfilePath(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->forPrimary(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Lcom/android/server/art/ProfilePath$WritableProfilePath;

    move-result-object p0

    invoke-static {p0, p2, p3, p4}, Lcom/android/server/art/AidlUtils;->buildOutputProfile(Lcom/android/server/art/ProfilePath$WritableProfilePath;IIZ)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    return-object p0
.end method

.method public static buildOutputProfileForSecondary(Ljava/lang/String;IIZZ)Lcom/android/server/art/OutputProfile;
    .registers 5

    .line 203
    invoke-static {p0, p4}, Lcom/android/server/art/AidlUtils;->buildSecondaryRefProfilePath(Ljava/lang/String;Z)Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object p0

    .line 202
    invoke-static {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->forSecondary(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Lcom/android/server/art/ProfilePath$WritableProfilePath;

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/android/server/art/AidlUtils;->buildOutputProfile(Lcom/android/server/art/ProfilePath$WritableProfilePath;IIZ)Lcom/android/server/art/OutputProfile;

    move-result-object p0

    return-object p0
.end method

.method public static buildOutputSecureDexMetadataCompanion(Ljava/lang/String;Ljava/lang/String;ZLcom/android/server/art/OutputArtifacts$PermissionSettings;)Lcom/android/server/art/OutputSecureDexMetadataCompanion;
    .registers 5

    .line 239
    new-instance v0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;

    invoke-direct {v0}, Lcom/android/server/art/OutputSecureDexMetadataCompanion;-><init>()V

    .line 240
    invoke-static {p0, p1, p2}, Lcom/android/server/art/AidlUtils;->buildSecureDexMetadataWithCompanionPaths(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->sdcPath:Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    .line 241
    iput-object p3, v0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->permissionSettings:Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    return-object v0
.end method

.method public static buildPermissionSettings(Lcom/android/server/art/FsPermission;Lcom/android/server/art/FsPermission;Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;)Lcom/android/server/art/OutputArtifacts$PermissionSettings;
    .registers 4

    .line 89
    new-instance v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    invoke-direct {v0}, Lcom/android/server/art/OutputArtifacts$PermissionSettings;-><init>()V

    .line 90
    iput-object p0, v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->dirFsPermission:Lcom/android/server/art/FsPermission;

    .line 91
    iput-object p1, v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->fileFsPermission:Lcom/android/server/art/FsPermission;

    .line 92
    iput-object p2, v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->seContext:Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    return-object v0
.end method

.method public static buildPrimaryCurProfilePath(ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;
    .registers 4

    .line 150
    new-instance v0, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;

    invoke-direct {v0}, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;-><init>()V

    .line 151
    iput p0, v0, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;->userId:I

    .line 152
    iput-object p1, v0, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;->packageName:Ljava/lang/String;

    .line 153
    iput-object p2, v0, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;->profileName:Ljava/lang/String;

    return-object v0
.end method

.method private static buildPrimaryRefProfilePath(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;
    .registers 4

    .line 110
    new-instance v0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    invoke-direct {v0}, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;-><init>()V

    .line 111
    iput-object p0, v0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->packageName:Ljava/lang/String;

    .line 112
    iput-object p1, v0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->profileName:Ljava/lang/String;

    .line 113
    iput-boolean p2, v0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->isPreReboot:Z

    return-object v0
.end method

.method public static buildProfilePathForDm(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;
    .registers 1

    .line 144
    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->buildDexMetadataPath(Ljava/lang/String;)Lcom/android/server/art/DexMetadataPath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/ProfilePath;->dexMetadataPath(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public static buildProfilePathForPrebuilt(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;
    .registers 2

    .line 137
    new-instance v0, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    invoke-direct {v0}, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;-><init>()V

    .line 138
    iput-object p0, v0, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;->dexPath:Ljava/lang/String;

    .line 139
    invoke-static {v0}, Lcom/android/server/art/ProfilePath;->prebuiltProfilePath(Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public static buildProfilePathForPrimaryCur(ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 161
    invoke-static {p0, p1, p2}, Lcom/android/server/art/AidlUtils;->buildPrimaryCurProfilePath(ILjava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;

    move-result-object p0

    .line 160
    invoke-static {p0}, Lcom/android/server/art/ProfilePath;->primaryCurProfilePath(Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public static buildProfilePathForPrimaryRefAsInput(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/ProfilePath;
    .registers 3

    const/4 v0, 0x0

    .line 132
    invoke-static {p0, p1, v0}, Lcom/android/server/art/AidlUtils;->buildPrimaryRefProfilePath(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object p0

    .line 131
    invoke-static {p0}, Lcom/android/server/art/ProfilePath;->primaryRefProfilePath(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public static buildProfilePathForSecondaryCur(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;
    .registers 2

    .line 174
    new-instance v0, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    invoke-direct {v0}, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;-><init>()V

    .line 175
    iput-object p0, v0, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;->dexPath:Ljava/lang/String;

    .line 176
    invoke-static {v0}, Lcom/android/server/art/ProfilePath;->secondaryCurProfilePath(Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public static buildProfilePathForSecondaryRefAsInput(Ljava/lang/String;)Lcom/android/server/art/ProfilePath;
    .registers 2

    const/4 v0, 0x0

    .line 169
    invoke-static {p0, v0}, Lcom/android/server/art/AidlUtils;->buildSecondaryRefProfilePath(Ljava/lang/String;Z)Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object p0

    .line 168
    invoke-static {p0}, Lcom/android/server/art/ProfilePath;->secondaryRefProfilePath(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Lcom/android/server/art/ProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public static buildRuntimeArtifactsPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/RuntimeArtifactsPath;
    .registers 4

    .line 218
    new-instance v0, Lcom/android/server/art/RuntimeArtifactsPath;

    invoke-direct {v0}, Lcom/android/server/art/RuntimeArtifactsPath;-><init>()V

    .line 219
    iput-object p0, v0, Lcom/android/server/art/RuntimeArtifactsPath;->packageName:Ljava/lang/String;

    .line 220
    iput-object p1, v0, Lcom/android/server/art/RuntimeArtifactsPath;->dexPath:Ljava/lang/String;

    .line 221
    iput-object p2, v0, Lcom/android/server/art/RuntimeArtifactsPath;->isa:Ljava/lang/String;

    return-object v0
.end method

.method public static buildSeContext(Ljava/lang/String;I)Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;
    .registers 3

    .line 209
    new-instance v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    invoke-direct {v0}, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;-><init>()V

    .line 210
    iput-object p0, v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;->seInfo:Ljava/lang/String;

    .line 211
    iput p1, v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;->uid:I

    return-object v0
.end method

.method private static buildSecondaryRefProfilePath(Ljava/lang/String;Z)Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;
    .registers 3

    .line 120
    new-instance v0, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    invoke-direct {v0}, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;-><init>()V

    .line 121
    iput-object p0, v0, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;->dexPath:Ljava/lang/String;

    .line 122
    iput-boolean p1, v0, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;->isPreReboot:Z

    return-object v0
.end method

.method public static buildSecureDexMetadataWithCompanionPaths(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;
    .registers 4

    .line 228
    new-instance v0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    invoke-direct {v0}, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;-><init>()V

    .line 229
    iput-object p0, v0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->dexPath:Ljava/lang/String;

    .line 230
    iput-object p1, v0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->isa:Ljava/lang/String;

    .line 231
    iput-boolean p2, v0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->isInDalvikCache:Z

    return-object v0
.end method

.method public static toString(Lcom/android/server/art/DexMetadataPath;)Ljava/lang/String;
    .registers 2

    .line 278
    iget-object p0, p0, Lcom/android/server/art/DexMetadataPath;->dexPath:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "DexMetadataPath[dexPath = %s]"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;)Ljava/lang/String;
    .registers 2

    .line 273
    iget-object p0, p0, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;->dexPath:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "PrebuiltProfilePath[dexPath = %s]"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Ljava/lang/String;
    .registers 3

    .line 260
    iget-object v0, p0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->profileName:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->isPreReboot:Z

    .line 262
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 260
    const-string v0, "PrimaryRefProfilePath[packageName = %s, profileName = %s, isPreReboot = %b]"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Ljava/lang/String;
    .registers 2

    .line 267
    iget-object v0, p0, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;->dexPath:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;->isPreReboot:Z

    .line 268
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 267
    const-string v0, "SecondaryRefProfilePath[dexPath = %s, isPreReboot = %b]"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/android/server/art/ProfilePath$WritableProfilePath;)Ljava/lang/String;
    .registers 4

    .line 283
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getTag()I

    move-result v0

    if-eqz v0, :cond_2d

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 287
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getForSecondary()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 289
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown WritableProfilePath tag "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getTag()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 285
    :cond_2d
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getForPrimary()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/android/server/art/ProfilePath;)Ljava/lang/String;
    .registers 4

    .line 296
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v0

    if-eqz v0, :cond_45

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3c

    const/4 v1, 0x3

    if-eq v0, v1, :cond_33

    const/4 v1, 0x6

    if-ne v0, v1, :cond_18

    .line 304
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getDexMetadataPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/DexMetadataPath;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 306
    :cond_18
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only a subset of profile paths are supported to be converted to string, got "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 300
    :cond_33
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getSecondaryRefProfilePath()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 302
    :cond_3c
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrebuiltProfilePath()Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 298
    :cond_45
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrimaryRefProfilePath()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AidlUtils;->toString(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;)Ljava/lang/String;
    .registers 3

    .line 314
    iget-object v0, p0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->dexPath:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->isa:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->isInDalvikCache:Z

    .line 316
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 314
    const-string v0, "SecureDexMetadataWithCompanionPaths[dexPath = %s, isa = %s, isInDalvikCache = %b]"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toWritableProfilePath(Lcom/android/server/art/ProfilePath;)Lcom/android/server/art/ProfilePath$WritableProfilePath;
    .registers 4

    .line 247
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v0

    if-eqz v0, :cond_32

    const/4 v1, 0x3

    if-ne v0, v1, :cond_12

    .line 251
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getSecondaryRefProfilePath()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->forSecondary(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Lcom/android/server/art/ProfilePath$WritableProfilePath;

    move-result-object p0

    return-object p0

    .line 253
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ProfilePath tag "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " does not represent a writable type"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 249
    :cond_32
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrimaryRefProfilePath()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->forPrimary(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Lcom/android/server/art/ProfilePath$WritableProfilePath;

    move-result-object p0

    return-object p0
.end method
