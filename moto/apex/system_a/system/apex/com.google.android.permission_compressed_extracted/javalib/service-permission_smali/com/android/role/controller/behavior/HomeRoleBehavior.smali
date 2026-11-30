.class public Lcom/android/role/controller/behavior/HomeRoleBehavior;
.super Ljava/lang/Object;
.source "HomeRoleBehavior.java"

# interfaces
.implements Lcom/android/role/controller/model/RoleBehavior;


# static fields
.field private static final AUTOMOTIVE_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final WEAR_APP_OP_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final WEAR_PERMISSIONS_T:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final WEAR_PERMISSIONS_V:Ljava/util/List;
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
    .registers 3

    .line 54
    const-string v0, "android.permission.WRITE_CALL_LOG"

    const-string v1, "android.permission.READ_CONTACTS"

    const-string v2, "android.permission.READ_CALL_LOG"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/behavior/HomeRoleBehavior;->AUTOMOTIVE_PERMISSIONS:Ljava/util/List;

    .line 60
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    const-string v1, "android.permission.SYSTEM_APPLICATION_OVERLAY"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_PERMISSIONS_T:Ljava/util/List;

    .line 65
    const-string v0, "android.permission.ALWAYS_UPDATE_WALLPAPER"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_PERMISSIONS_V:Ljava/util/List;

    .line 68
    const-string v0, "android.permission.SYSTEM_ALERT_WINDOW"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_APP_OP_PERMISSIONS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isSettingsApplicationAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 120
    invoke-static {p2, p1}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 122
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0xd0000

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p1

    if-eqz p1, :cond_29

    .line 126
    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz p1, :cond_29

    iget-boolean p2, p1, Landroid/content/pm/ActivityInfo;->exported:Z

    if-nez p2, :cond_20

    goto :goto_29

    .line 130
    :cond_20
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_29
    :goto_29
    const/4 p0, 0x0

    return p0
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
    .registers 10

    .line 84
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 85
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 86
    invoke-virtual {p1}, Lcom/android/role/controller/model/Role;->getRequirements()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/role/controller/model/RequiredActivity;

    .line 87
    invoke-virtual {p1}, Lcom/android/role/controller/model/RequiredComponent;->getIntentFilterData()Lcom/android/role/controller/model/IntentFilterData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/role/controller/model/IntentFilterData;->createIntent()Landroid/content/Intent;

    move-result-object p1

    const/high16 v1, 0xd0000

    .line 88
    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    .line 94
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x0

    const/high16 v2, -0x80000000

    move-object v3, v1

    :goto_29
    if-ge v0, p1, :cond_4c

    .line 96
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 101
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {v5, p2, p3}, Lcom/android/role/controller/behavior/HomeRoleBehavior;->isSettingsApplicationAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_3c

    goto :goto_49

    .line 105
    :cond_3c
    iget v5, v4, Landroid/content/pm/ResolveInfo;->priority:I

    if-le v5, v2, :cond_46

    .line 106
    iget-object v2, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    move v2, v5

    goto :goto_49

    :cond_46
    if-ne v5, v2, :cond_49

    move-object v3, v1

    :cond_49
    :goto_49
    add-int/lit8 v0, v0, 0x1

    goto :goto_29

    :cond_4c
    return-object v3
.end method

.method public bridge synthetic getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 22

    .line 147
    invoke-virtual/range {p4 .. p4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 148
    sget-object v2, Lcom/android/role/controller/behavior/HomeRoleBehavior;->AUTOMOTIVE_PERMISSIONS:Ljava/util/List;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object/from16 v1, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    invoke-static/range {v1 .. v9}, Lcom/android/role/controller/model/Permissions;->grantAsUser(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    .line 152
    :cond_1c
    invoke-virtual/range {p4 .. p4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.watch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_73

    .line 153
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 154
    sget-object v9, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_PERMISSIONS_T:Ljava/util/List;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object/from16 v8, p2

    move-object/from16 v15, p3

    move-object/from16 v16, p4

    invoke-static/range {v8 .. v16}, Lcom/android/role/controller/model/Permissions;->grantAsUser(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    .line 156
    sget-object v0, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_APP_OP_PERMISSIONS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_44
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    move-object/from16 v8, p2

    move-object/from16 v15, p3

    move-object/from16 v9, p4

    .line 157
    invoke-static {v8, v1, v2, v15, v9}, Lcom/android/role/controller/model/AppOpPermissions;->grantAsUser(Ljava/lang/String;Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Z

    goto :goto_44

    :cond_5b
    move-object/from16 v8, p2

    move-object/from16 v15, p3

    move-object/from16 v9, p4

    .line 160
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_73

    .line 161
    sget-object v9, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_PERMISSIONS_V:Ljava/util/List;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object/from16 v16, p4

    invoke-static/range {v8 .. v16}, Lcom/android/role/controller/model/Permissions;->grantAsUser(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    :cond_73
    return-void
.end method

.method public isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 200
    invoke-static {p2, p3, p4}, Lcom/android/role/controller/behavior/HomeRoleBehavior;->isSettingsApplicationAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isAvailableAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 74
    invoke-static {p2, p3}, Lcom/android/role/controller/util/UserUtils;->isProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public bridge synthetic isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 4

    .line 193
    const-string p0, "config_showDefaultHome"

    const/4 p1, 0x0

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

.method public onHolderSelectedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 138
    new-instance p0, Landroid/content/Intent;

    const-string p1, "android.intent.action.MAIN"

    invoke-direct {p0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p1, "android.intent.category.HOME"

    .line 139
    invoke-virtual {p0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const/high16 p1, 0x10000000

    .line 140
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p0

    .line 141
    invoke-virtual {p4, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public bridge synthetic onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 17

    .line 170
    invoke-virtual/range {p4 .. p4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string p1, "android.hardware.type.automotive"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 171
    sget-object v1, Lcom/android/role/controller/behavior/HomeRoleBehavior;->AUTOMOTIVE_PERMISSIONS:Ljava/util/List;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x1

    move-object v0, p2

    move-object v5, p3

    move-object/from16 v6, p4

    invoke-static/range {v0 .. v6}, Lcom/android/role/controller/model/Permissions;->revokeAsUser(Ljava/lang/String;Ljava/util/List;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    .line 175
    :cond_18
    invoke-virtual/range {p4 .. p4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string p1, "android.hardware.type.watch"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_60

    .line 176
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_4e

    .line 177
    sget-object v6, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_PERMISSIONS_T:Ljava/util/List;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x1

    move-object v5, p2

    move-object v10, p3

    move-object/from16 v11, p4

    invoke-static/range {v5 .. v11}, Lcom/android/role/controller/model/Permissions;->revokeAsUser(Ljava/lang/String;Ljava/util/List;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    .line 179
    sget-object p0, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_APP_OP_PERMISSIONS:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    move-object/from16 v11, p4

    .line 180
    invoke-static {p2, p1, p3, v11}, Lcom/android/role/controller/model/AppOpPermissions;->revokeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    goto :goto_3c

    :cond_4e
    move-object/from16 v11, p4

    .line 183
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p0

    if-eqz p0, :cond_60

    .line 184
    sget-object v6, Lcom/android/role/controller/behavior/HomeRoleBehavior;->WEAR_PERMISSIONS_V:Ljava/util/List;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x1

    move-object v5, p2

    move-object v10, p3

    invoke-static/range {v5 .. v11}, Lcom/android/role/controller/model/Permissions;->revokeAsUser(Ljava/lang/String;Ljava/util/List;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    :cond_60
    return-void
.end method

.method public bridge synthetic shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-super {p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
