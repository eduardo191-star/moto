.class public Lcom/android/role/controller/behavior/v33/SystemWearHealthServiceRoleBehavior;
.super Ljava/lang/Object;
.source "SystemWearHealthServiceRoleBehavior.java"

# interfaces
.implements Lcom/android/role/controller/model/RoleBehavior;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getDefaultHoldersAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->getDefaultHoldersAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getExclusivity()Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-super {p0}, Lcom/android/role/controller/model/RoleBehavior;->getExclusivity()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getFallbackHolderAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->getFallbackHolderAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public isAvailableAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 34
    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string p1, "android.hardware.type.watch"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic onHolderChangedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->onHolderChangedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic onHolderSelectedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->onHolderSelectedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-super {p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
