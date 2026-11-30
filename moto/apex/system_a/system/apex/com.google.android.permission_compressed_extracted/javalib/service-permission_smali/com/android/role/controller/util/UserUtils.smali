.class public abstract Lcom/android/role/controller/util/UserUtils;
.super Ljava/lang/Object;
.source "UserUtils.java"


# direct methods
.method public static getProfileParent(Landroid/os/UserHandle;Landroid/content/Context;)Landroid/os/UserHandle;
    .registers 3

    .line 133
    invoke-static {p1, p0}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p1

    .line 134
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 135
    invoke-virtual {p1, p0}, Landroid/os/UserManager;->getProfileParent(Landroid/os/UserHandle;)Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method public static getProfileParentOrSelf(Landroid/os/UserHandle;Landroid/content/Context;)Landroid/os/UserHandle;
    .registers 2

    .line 125
    invoke-static {p0, p1}, Lcom/android/role/controller/util/UserUtils;->getProfileParent(Landroid/os/UserHandle;Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object p1

    if-eqz p1, :cond_7

    return-object p1

    :cond_7
    return-object p0
.end method

.method public static getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;
    .registers 3

    .line 111
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p0

    :cond_b
    const/4 v0, 0x0

    .line 114
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static isCloneProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 76
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 79
    :cond_8
    invoke-static {p1, p0}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 80
    const-class p1, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 81
    invoke-virtual {p0}, Landroid/os/UserManager;->isCloneProfile()Z

    move-result p0

    return p0
.end method

.method public static isManagedProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 3

    .line 63
    invoke-static {p1, p0}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p1

    .line 64
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    .line 65
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/os/UserManager;->isManagedProfile(I)Z

    move-result p0

    return p0
.end method

.method public static isPrivateProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 3

    .line 93
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 96
    :cond_8
    invoke-static {p1, p0}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 97
    const-class p1, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 98
    invoke-virtual {p0}, Landroid/os/UserManager;->isPrivateProfile()Z

    move-result p0

    return p0
.end method

.method public static isProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 3

    .line 46
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 47
    invoke-static {p1, p0}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 48
    const-class p1, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 49
    invoke-virtual {p0}, Landroid/os/UserManager;->isProfile()Z

    move-result p0

    return p0

    .line 51
    :cond_17
    invoke-static {p0, p1}, Lcom/android/role/controller/util/UserUtils;->isManagedProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-static {p0, p1}, Lcom/android/role/controller/util/UserUtils;->isCloneProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_24

    goto :goto_26

    :cond_24
    const/4 p0, 0x0

    return p0

    :cond_26
    :goto_26
    const/4 p0, 0x1

    return p0
.end method
