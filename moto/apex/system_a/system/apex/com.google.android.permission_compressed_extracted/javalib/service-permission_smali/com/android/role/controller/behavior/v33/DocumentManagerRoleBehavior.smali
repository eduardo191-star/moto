.class public Lcom/android/role/controller/behavior/v33/DocumentManagerRoleBehavior;
.super Ljava/lang/Object;
.source "DocumentManagerRoleBehavior.java"

# interfaces
.implements Lcom/android/role/controller/model/RoleBehavior;


# static fields
.field private static final TAG:Ljava/lang/String; = "DocumentManagerRoleBehavior"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultHoldersAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/role/controller/model/Role;",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 41
    invoke-virtual {p1, p2, p3}, Lcom/android/role/controller/model/Role;->getQualifyingPackagesAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 42
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_c

    return-object p0

    .line 45
    :cond_c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "There should be exactly one documenter; found "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ": matches="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 45
    const-string p1, "DocumentManagerRoleBehavior"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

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

.method public bridge synthetic isAvailableAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->isAvailableAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z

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
