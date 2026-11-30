.class public Lcom/android/role/controller/behavior/BrowserRoleBehavior;
.super Ljava/lang/Object;
.source "BrowserRoleBehavior.java"

# interfaces
.implements Lcom/android/role/controller/model/RoleBehavior;


# static fields
.field private static final BROWSER_INTENT:Landroid/content/Intent;

.field private static final SYSTEM_BROWSER_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 52
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.VIEW"

    .line 53
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.category.BROWSABLE"

    .line 54
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x0

    .line 55
    const-string v3, "http"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->BROWSER_INTENT:Landroid/content/Intent;

    .line 57
    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->SYSTEM_BROWSER_PERMISSIONS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getQualifyingPackagesAsUserInternal(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 108
    invoke-static {p4, p3}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 109
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 110
    sget-object p3, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->BROWSER_INTENT:Landroid/content/Intent;

    if-eqz p1, :cond_15

    .line 112
    new-instance p4, Landroid/content/Intent;

    invoke-direct {p4, p3}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 113
    invoke-virtual {p4, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    :cond_15
    if-eqz p2, :cond_1a

    const/high16 p1, 0x1f0000

    goto :goto_1c

    :cond_1a
    const/high16 p1, 0xf0000

    .line 121
    :goto_1c
    invoke-virtual {p0, p3, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    .line 122
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 123
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    const/4 p3, 0x0

    :goto_2a
    if-ge p3, p2, :cond_45

    .line 125
    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/content/pm/ResolveInfo;

    .line 127
    iget-object v0, p4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v1, v0, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v1, :cond_42

    iget-boolean p4, p4, Landroid/content/pm/ResolveInfo;->handleAllWebDataURI:Z

    if-nez p4, :cond_3d

    goto :goto_42

    .line 130
    :cond_3d
    iget-object p4, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_42
    :goto_42
    add-int/lit8 p3, p3, 0x1

    goto :goto_2a

    .line 132
    :cond_45
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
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

.method public getFallbackHolderAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 66
    invoke-direct {p0, v0, v1, p2, p3}, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->getQualifyingPackagesAsUserInternal(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 68
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_14

    .line 69
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 72
    :cond_14
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 73
    invoke-direct {p0, v0, v4, p2, p3}, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->getQualifyingPackagesAsUserInternal(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 75
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v4, :cond_2b

    .line 76
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 79
    :cond_2b
    invoke-virtual {p1, p2, p3}, Lcom/android/role/controller/model/Role;->getDefaultHoldersAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 80
    invoke-static {p0}, Lcom/android/role/controller/util/CollectionUtils;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_36
    return-object v0
.end method

.method public getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 5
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

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 93
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->getQualifyingPackagesAsUserInternal(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 14

    .line 140
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_19

    .line 141
    invoke-static {p2, p3, p4}, Lcom/android/role/controller/util/PackageUtils;->isSystemPackageAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_19

    .line 142
    sget-object v1, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->SYSTEM_BROWSER_PERMISSIONS:Ljava/util/List;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v0, p2

    move-object v7, p3

    move-object v8, p4

    invoke-static/range {v0 .. v8}, Lcom/android/role/controller/model/Permissions;->grantAsUser(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    :cond_19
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

.method public isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 5

    const/4 p1, 0x0

    .line 100
    invoke-direct {p0, p2, p1, p3, p4}, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->getQualifyingPackagesAsUserInternal(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 102
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 4

    .line 162
    const-string p0, "config_showBrowserRole"

    const/4 p1, 0x1

    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/VisibilityMixin;->isVisible(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

.method public revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 12

    .line 151
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_17

    .line 152
    invoke-static {p2, p3, p4}, Lcom/android/role/controller/util/PackageUtils;->isSystemPackageAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_17

    .line 153
    sget-object v1, Lcom/android/role/controller/behavior/BrowserRoleBehavior;->SYSTEM_BROWSER_PERMISSIONS:Ljava/util/List;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x1

    move-object v0, p2

    move-object v5, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/android/role/controller/model/Permissions;->revokeAsUser(Ljava/lang/String;Ljava/util/List;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    :cond_17
    return-void
.end method

.method public bridge synthetic shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-super {p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
