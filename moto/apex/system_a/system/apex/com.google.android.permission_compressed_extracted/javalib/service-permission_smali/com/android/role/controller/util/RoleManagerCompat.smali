.class public abstract Lcom/android/role/controller/util/RoleManagerCompat;
.super Ljava/lang/Object;
.source "RoleManagerCompat.java"


# direct methods
.method public static isBypassingRoleQualification(Landroid/app/role/RoleManager;)Z
    .registers 2

    .line 42
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 43
    invoke-virtual {p0}, Landroid/app/role/RoleManager;->isBypassingRoleQualification()Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public static isRoleFallbackEnabledAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 56
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->systemServerRoleControllerEnabled()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 57
    invoke-static {p2, p1}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p1

    .line 58
    const-class p2, Landroid/app/role/RoleManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/role/RoleManager;

    .line 59
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/role/RoleManager;->isRoleFallbackEnabled(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 61
    :cond_21
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/android/role/controller/util/LegacyRoleFallbackEnabledUtils;->isRoleFallbackEnabledAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static setRoleFallbackEnabledAsUser(Lcom/android/role/controller/model/Role;ZLandroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 71
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->systemServerRoleControllerEnabled()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 72
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p2

    .line 73
    const-class p3, Landroid/app/role/RoleManager;

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/role/RoleManager;

    .line 74
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0, p1}, Landroid/app/role/RoleManager;->setRoleFallbackEnabled(Ljava/lang/String;Z)V

    return-void

    .line 76
    :cond_20
    invoke-virtual {p0}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/util/LegacyRoleFallbackEnabledUtils;->setRoleFallbackEnabledAsUser(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method
