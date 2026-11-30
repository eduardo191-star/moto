.class Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;
.super Ljava/lang/Object;
.source "SdkSandboxStorageManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxStorageManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PackageInfoHolder"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field final mPackageNameToUid:Landroid/util/ArrayMap;

.field final mPackageNameToVolumeUuid:Landroid/util/ArrayMap;

.field final mPackagesWithSdks:Landroid/util/ArrayMap;

.field final mUninstalledPackages:Ljava/util/Set;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 10

    .line 682
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 677
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackagesWithSdks:Landroid/util/ArrayMap;

    .line 678
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackageNameToUid:Landroid/util/ArrayMap;

    .line 679
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackageNameToVolumeUuid:Landroid/util/ArrayMap;

    .line 680
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mUninstalledPackages:Ljava/util/Set;

    .line 683
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mContext:Landroid/content/Context;

    .line 685
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/16 p2, 0x400

    .line 686
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p2

    .line 688
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move v2, v0

    .line 690
    :goto_3a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_85

    .line 691
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 692
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 693
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->storageUuid:Ljava/util/UUID;

    .line 694
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->-$$Nest$smconvertToVolumeUuid(Ljava/util/UUID;)Ljava/lang/String;

    move-result-object v4

    .line 695
    iget-object v5, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackageNameToVolumeUuid:Landroid/util/ArrayMap;

    iget-object v6, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 696
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackageNameToUid:Landroid/util/ArrayMap;

    iget-object v5, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v6, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 698
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 699
    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;->-$$Nest$smgetSdksUsed(Landroid/content/pm/ApplicationInfo;)Ljava/util/List;

    move-result-object v4

    .line 700
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_76

    goto :goto_82

    .line 703
    :cond_76
    iget-object v5, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackagesWithSdks:Landroid/util/ArrayMap;

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6, v4}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5, v3, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_82
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_85
    const/16 p2, 0x2000

    .line 709
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p1

    .line 710
    :goto_8b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ge v0, p2, :cond_a7

    .line 711
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/PackageInfo;

    iget-object p2, p2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 712
    invoke-virtual {v1, p2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a4

    .line 713
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mUninstalledPackages:Ljava/util/Set;

    invoke-interface {v2, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_a4
    add-int/lit8 v0, v0, 0x1

    goto :goto_8b

    :cond_a7
    return-void
.end method


# virtual methods
.method public getInstalledPackagesUsingSdks()Ljava/util/Set;
    .registers 1

    .line 727
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackagesWithSdks:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getSdksUsed(Ljava/lang/String;)Ljava/util/Set;
    .registers 2

    .line 731
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackagesWithSdks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public getUid(Ljava/lang/String;)I
    .registers 3

    .line 723
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackageNameToUid:Landroid/util/ArrayMap;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getVolumeUuid(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 739
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackageNameToVolumeUuid:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public isUninstalled(Ljava/lang/String;)Z
    .registers 2

    .line 719
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mUninstalledPackages:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public usesSdk(Ljava/lang/String;)Z
    .registers 2

    .line 735
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$PackageInfoHolder;->mPackagesWithSdks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
