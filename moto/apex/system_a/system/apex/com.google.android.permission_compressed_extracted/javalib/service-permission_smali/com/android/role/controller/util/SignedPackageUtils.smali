.class public abstract Lcom/android/role/controller/util/SignedPackageUtils;
.super Ljava/lang/Object;
.source "SignedPackageUtils.java"


# direct methods
.method public static getPackageNameAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 79
    invoke-static {p0}, Lcom/android/role/controller/util/SignedPackage;->parse(Ljava/lang/String;)Lcom/android/role/controller/util/SignedPackage;

    move-result-object p0

    if-eqz p0, :cond_12

    .line 80
    invoke-virtual {p0, p1, p2}, Lcom/android/role/controller/util/SignedPackage;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_12

    .line 83
    :cond_d
    invoke-virtual {p0}, Lcom/android/role/controller/util/SignedPackage;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getPackageNamesAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 8

    .line 52
    invoke-static {p0}, Lcom/android/role/controller/util/SignedPackage;->parseList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 54
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_26

    .line 56
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/controller/util/SignedPackage;

    .line 57
    invoke-virtual {v3, p1, p2}, Lcom/android/role/controller/util/SignedPackage;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 58
    invoke-virtual {v3}, Lcom/android/role/controller/util/SignedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_26
    return-object v0
.end method

.method public static matchesAny(Landroid/content/pm/ApplicationInfo;Ljava/util/List;Landroid/content/Context;)Z
    .registers 7

    .line 97
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_19

    .line 99
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/controller/util/SignedPackage;

    .line 100
    invoke-virtual {v3, p0, p2}, Lcom/android/role/controller/util/SignedPackage;->matches(Landroid/content/pm/ApplicationInfo;Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_19
    return v1
.end method
