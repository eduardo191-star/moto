.class public interface abstract Lcom/android/server/art/IArtd;
.super Ljava/lang/Object;
.source "IArtd.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/IArtd$_Parcel;,
        Lcom/android/server/art/IArtd$Stub;
    }
.end annotation


# virtual methods
.method public abstract checkPreRebootStagedFilesStatus()Lcom/android/server/art/PreRebootStagedFilesStatus;
.end method

.method public abstract checkPreRebootSystemRequirements(Ljava/lang/String;)Z
.end method

.method public abstract cleanUpPreRebootStagedFiles()V
.end method

.method public abstract cleanup(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)J
.end method

.method public abstract commitPreRebootStagedFiles(Ljava/util/List;Ljava/util/List;)Z
.end method

.method public abstract commitTmpProfile(Lcom/android/server/art/ProfilePath$TmpProfilePath;)V
.end method

.method public abstract copyAndRewriteEmbeddedProfile(Lcom/android/server/art/OutputProfile;Ljava/lang/String;)Lcom/android/server/art/CopyAndRewriteProfileResult;
.end method

.method public abstract copyAndRewriteProfile(Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)Lcom/android/server/art/CopyAndRewriteProfileResult;
.end method

.method public abstract createCancellationSignal()Lcom/android/server/art/IArtdCancellationSignal;
.end method

.method public abstract deleteArtifacts(Lcom/android/server/art/ArtifactsPath;)J
.end method

.method public abstract deletePreRebootStagedMetadata()V
.end method

.method public abstract deleteProfile(Lcom/android/server/art/ProfilePath;)V
.end method

.method public abstract deleteRuntimeArtifacts(Lcom/android/server/art/RuntimeArtifactsPath;)J
.end method

.method public abstract deleteSdmSdcFiles(Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;)J
.end method

.method public abstract dexopt(Lcom/android/server/art/OutputArtifacts;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/VdexPath;Lcom/android/server/art/DexMetadataPath;ILcom/android/server/art/DexoptOptions;Lcom/android/server/art/IArtdCancellationSignal;Landroid/os/ParcelFileDescriptor;)Lcom/android/server/art/ArtdDexoptResult;
.end method

.method public abstract getArtifactsSize(Lcom/android/server/art/ArtifactsPath;)J
.end method

.method public abstract getArtifactsVisibility(Lcom/android/server/art/ArtifactsPath;)I
.end method

.method public abstract getDexFileVisibility(Ljava/lang/String;)I
.end method

.method public abstract getDexoptNeeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/art/GetDexoptNeededResult;
.end method

.method public abstract getDexoptStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/GetDexoptStatusResult;
.end method

.method public abstract getProfileSize(Lcom/android/server/art/ProfilePath;)J
.end method

.method public abstract getProfileVisibility(Lcom/android/server/art/ProfilePath;)I
.end method

.method public abstract getRuntimeArtifactsSize(Lcom/android/server/art/RuntimeArtifactsPath;)J
.end method

.method public abstract getSdmFileSize(Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;)J
.end method

.method public abstract getVdexFileSize(Lcom/android/server/art/VdexPath;)J
.end method

.method public abstract hasAllClcDexFiles(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract initProfileSaveNotification(Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;I)Lcom/android/server/art/IArtdNotification;
.end method

.method public abstract isInDalvikCache(Ljava/lang/String;)Z
.end method

.method public abstract isProfileUsable(Lcom/android/server/art/ProfilePath;Ljava/lang/String;)Z
.end method

.method public abstract maybeCreateSdc(Lcom/android/server/art/OutputSecureDexMetadataCompanion;)V
.end method

.method public abstract mergeProfiles(Ljava/util/List;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/util/List;Lcom/android/server/art/MergeProfileOptions;)Z
.end method

.method public abstract preRebootInit(Lcom/android/server/art/IArtdCancellationSignal;)Z
.end method

.method public abstract validateClassLoaderContext(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract validateDexPath(Ljava/lang/String;)Ljava/lang/String;
.end method
