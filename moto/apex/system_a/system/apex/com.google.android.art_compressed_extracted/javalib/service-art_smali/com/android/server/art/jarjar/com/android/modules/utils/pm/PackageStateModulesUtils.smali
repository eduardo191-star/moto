.class public abstract Lcom/android/server/art/jarjar/com/android/modules/utils/pm/PackageStateModulesUtils;
.super Ljava/lang/Object;
.source "PackageStateModulesUtils.java"


# direct methods
.method public static isDexoptable(Lcom/android/server/pm/pkg/PackageState;)Z
    .registers 4

    .line 39
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_44

    const-string v0, "android"

    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_44

    .line 43
    :cond_14
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    if-nez v0, :cond_1b

    return v1

    .line 48
    :cond_1b
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result p0

    if-gtz p0, :cond_28

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/android/modules/utils/pm/PackageStateModulesUtils;->isSdkLibrary(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result p0

    if-nez p0, :cond_28

    return v1

    .line 52
    :cond_28
    invoke-interface {v0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSplits()Ljava/util/List;

    move-result-object p0

    move v0, v1

    .line 53
    :goto_2d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_44

    .line 54
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->isHasCode()Z

    move-result v2

    if-eqz v2, :cond_41

    const/4 p0, 0x1

    return p0

    :cond_41
    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    :cond_44
    :goto_44
    return v1
.end method

.method public static isLoadableInOtherProcesses(Lcom/android/server/pm/pkg/PackageState;Z)Z
    .registers 5

    .line 74
    invoke-interface {p0}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 79
    :cond_8
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getLibraryNames()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_14

    return v2

    .line 83
    :cond_14
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/android/modules/utils/pm/PackageStateModulesUtils;->isSdkLibrary(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return v2

    .line 87
    :cond_1b
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getStaticSharedLibraryName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_26

    return v2

    :cond_26
    if-nez p1, :cond_2f

    .line 91
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->isResourceOverlay()Z

    move-result p0

    if-eqz p0, :cond_2f

    return v2

    :cond_2f
    return v0
.end method

.method private static isSdkLibrary(Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .registers 1

    .line 96
    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackage;->getSdkLibraryName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
