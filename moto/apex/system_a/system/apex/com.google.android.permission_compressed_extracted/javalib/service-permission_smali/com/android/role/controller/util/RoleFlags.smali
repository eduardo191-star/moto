.class public abstract Lcom/android/role/controller/util/RoleFlags;
.super Ljava/lang/Object;
.source "RoleFlags.java"


# direct methods
.method public static canManageDefaultNotesRolePackage()Z
    .registers 1

    .line 45
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->manageDefaultNotesRolePackageEnabled()Z

    move-result v0

    return v0
.end method

.method public static isProfileGroupExclusivityAvailable()Z
    .registers 1

    .line 35
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    return v0
.end method
