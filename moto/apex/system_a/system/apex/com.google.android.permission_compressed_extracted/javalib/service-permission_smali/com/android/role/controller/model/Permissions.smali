.class public abstract Lcom/android/role/controller/model/Permissions;
.super Ljava/lang/Object;
.source "Permissions.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "Permissions"

.field private static sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

.field private static final sForegroundBackgroundPermissionMappingsLock:Ljava/lang/Object;

.field private static sForegroundToBackgroundPermission:Landroid/util/ArrayMap;

.field private static final sIsRestrictedPermission:Landroid/util/ArrayMap;

.field private static final sIsRuntimePermission:Landroid/util/ArrayMap;

.field private static final sPermissionInfoLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/Permissions;->sPermissionInfoLock:Ljava/lang/Object;

    .line 55
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/Permissions;->sIsRuntimePermission:Landroid/util/ArrayMap;

    .line 56
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/Permissions;->sIsRestrictedPermission:Landroid/util/ArrayMap;

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/Permissions;->sForegroundBackgroundPermissionMappingsLock:Ljava/lang/Object;

    return-void
.end method

.method private static createForegroundBackgroundPermissionMappingsLocked(Landroid/content/Context;)V
    .registers 13

    .line 792
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 793
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    sput-object v1, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    .line 795
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v1, 0x0

    .line 796
    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->getAllPermissionGroups(I)Ljava/util/List;

    move-result-object v2

    .line 798
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    move v4, v1

    :goto_1a
    if-ge v4, v3, :cond_70

    .line 801
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PermissionGroupInfo;

    .line 806
    :try_start_22
    iget-object v6, v5, Landroid/content/pm/PermissionGroupInfo;->name:Ljava/lang/String;

    invoke-virtual {p0, v6, v1}, Landroid/content/pm/PackageManager;->queryPermissionsByGroup(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v5
    :try_end_28
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_22 .. :try_end_28} :catch_58

    .line 813
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    move v7, v1

    :goto_2d
    if-ge v7, v6, :cond_6d

    .line 816
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/PermissionInfo;

    .line 818
    iget-object v9, v8, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .line 819
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 821
    iget-object v8, v8, Landroid/content/pm/PermissionInfo;->backgroundPermission:Ljava/lang/String;

    if-eqz v8, :cond_55

    .line 823
    sget-object v10, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {v10, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    if-nez v10, :cond_52

    .line 826
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 827
    sget-object v11, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {v11, v8, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 830
    :cond_52
    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_55
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 809
    :catch_58
    sget-object v6, Lcom/android/role/controller/model/Permissions;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Cannot get permissions for group: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v5, Landroid/content/pm/PermissionGroupInfo;->name:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 837
    :cond_70
    sget-object p0, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->retainAll(Ljava/util/Collection;)Z

    .line 840
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    sput-object p0, Lcom/android/role/controller/model/Permissions;->sForegroundToBackgroundPermission:Landroid/util/ArrayMap;

    .line 842
    sget-object p0, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result p0

    move v0, v1

    :goto_83
    if-ge v0, p0, :cond_ad

    .line 846
    sget-object v2, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 848
    sget-object v3, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 851
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    move v5, v1

    :goto_9a
    if-ge v5, v4, :cond_aa

    .line 855
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 857
    sget-object v7, Lcom/android/role/controller/model/Permissions;->sForegroundToBackgroundPermission:Landroid/util/ArrayMap;

    invoke-virtual {v7, v6, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_9a

    :cond_aa
    add-int/lit8 v0, v0, 0x1

    goto :goto_83

    :cond_ad
    return-void
.end method

.method private static ensureForegroundBackgroundPermissionMappings(Landroid/content/Context;)V
    .registers 3

    .line 782
    sget-object v0, Lcom/android/role/controller/model/Permissions;->sForegroundBackgroundPermissionMappingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 783
    :try_start_3
    sget-object v1, Lcom/android/role/controller/model/Permissions;->sForegroundToBackgroundPermission:Landroid/util/ArrayMap;

    if-nez v1, :cond_11

    sget-object v1, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    if-nez v1, :cond_11

    .line 785
    invoke-static {p0}, Lcom/android/role/controller/model/Permissions;->createForegroundBackgroundPermissionMappingsLocked(Landroid/content/Context;)V

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_13

    .line 787
    :cond_11
    :goto_11
    monitor-exit v0

    return-void

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_f

    throw p0
.end method

.method private static fetchPermissionInfoLocked(Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    .line 737
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/4 v0, 0x0

    .line 740
    :try_start_5
    invoke-virtual {p1, p0, v0}, Landroid/content/pm/PackageManager;->getPermissionInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionInfo;

    move-result-object p1
    :try_end_9
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_9} :catch_a

    goto :goto_1e

    .line 742
    :catch_a
    sget-object p1, Lcom/android/role/controller/model/Permissions;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot get PermissionInfo for permission: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    :goto_1e
    const/4 v1, 0x1

    if-eqz p1, :cond_29

    .line 747
    invoke-virtual {p1}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result v2

    if-ne v2, v1, :cond_29

    move v2, v1

    goto :goto_2a

    :cond_29
    move v2, v0

    :goto_2a
    if-eqz p1, :cond_33

    .line 748
    iget p1, p1, Landroid/content/pm/PermissionInfo;->flags:I

    and-int/lit8 p1, p1, 0xc

    if-eqz p1, :cond_33

    move v0, v1

    .line 751
    :cond_33
    sget-object p1, Lcom/android/role/controller/model/Permissions;->sIsRuntimePermission:Landroid/util/ArrayMap;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, p0, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 752
    sget-object p1, Lcom/android/role/controller/model/Permissions;->sIsRestrictedPermission:Landroid/util/ArrayMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static filterBySdkVersionAsUser(Ljava/util/List;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 8

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_23

    .line 77
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/controller/model/Permission;

    .line 78
    invoke-virtual {v3, p1, p2}, Lcom/android/role/controller/model/Permission;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_20

    .line 81
    :cond_19
    invoke-virtual {v3}, Lcom/android/role/controller/model/Permission;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_23
    return-object v0
.end method

.method static getAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;
    .registers 5

    .line 870
    invoke-static {p0, p2, p3}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    if-nez p2, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 875
    :cond_8
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/AppOpsManager;

    .line 876
    iget p2, p2, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {p3, p1, p2, p0}, Landroid/app/AppOpsManager;->unsafeCheckOpRaw(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private static getBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 764
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->ensureForegroundBackgroundPermissionMappings(Landroid/content/Context;)V

    .line 765
    sget-object p1, Lcom/android/role/controller/model/Permissions;->sForegroundToBackgroundPermission:Landroid/util/ArrayMap;

    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static getDefaultAppOpMode(Ljava/lang/String;)I
    .registers 1

    .line 880
    invoke-static {p0}, Landroid/app/AppOpsManager;->opToDefaultMode(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static getFactoryPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;
    .registers 4

    const/high16 v0, 0x200000

    .line 594
    invoke-static {p0, v0, p1, p2}, Lcom/android/role/controller/model/Permissions;->getPackageInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    return-object p0
.end method

.method private static getForegroundPermissions(Ljava/lang/String;Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 777
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->ensureForegroundBackgroundPermissionMappings(Landroid/content/Context;)V

    .line 778
    sget-object p1, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private static getPackageInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;
    .registers 4

    or-int/lit16 p1, p1, 0x3000

    .line 601
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/util/PackageUtils;->getPackageInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    return-object p0
.end method

.method private static getPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;
    .registers 4

    const/4 v0, 0x0

    .line 588
    invoke-static {p0, v0, p1, p2}, Lcom/android/role/controller/model/Permissions;->getPackageInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    return-object p0
.end method

.method private static getPermissionAppOp(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 864
    invoke-static {p0}, Landroid/app/AppOpsManager;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)I
    .registers 4

    .line 624
    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p3

    .line 625
    invoke-virtual {p3, p1, p0, p2}, Landroid/content/pm/PackageManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    move-result p0

    return p0
.end method

.method public static grantAsUser(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 24

    move-object/from16 v6, p7

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v7, p8

    if-eq v3, v4, :cond_103

    .line 115
    invoke-static {p0, v6, v7}, Lcom/android/role/controller/model/Permissions;->getPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    return v1

    .line 120
    :cond_12
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    invoke-static {v2}, Lcom/android/role/controller/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    return v1

    .line 125
    :cond_1b
    const-class v2, Landroid/permission/PermissionManager;

    invoke-virtual {v7, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/permission/PermissionManager;

    .line 127
    invoke-virtual {v2}, Landroid/permission/PermissionManager;->getSplitPermissions()Ljava/util/List;

    move-result-object v2

    .line 128
    new-instance v5, Landroid/util/ArraySet;

    move-object/from16 v8, p1

    invoke-direct {v5, v8}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 129
    new-instance v8, Landroid/util/ArraySet;

    invoke-direct {v8, v5}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 130
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    move v10, v1

    :goto_38
    if-ge v10, v9, :cond_5e

    .line 132
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/permission/PermissionManager$SplitPermissionInfo;

    .line 134
    iget-object v12, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v12, v12, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-virtual {v11}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getTargetSdk()I

    move-result v13

    if-ge v12, v13, :cond_5b

    .line 135
    invoke-virtual {v11}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getSplitPermission()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5b

    .line 136
    invoke-virtual {v11}, Landroid/permission/PermissionManager$SplitPermissionInfo;->getNewPermissions()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    :cond_5b
    add-int/lit8 v10, v10, 0x1

    goto :goto_38

    .line 140
    :cond_5e
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    invoke-static {v8, v2}, Lcom/android/role/controller/util/CollectionUtils;->retainAll(Landroid/util/ArraySet;[Ljava/lang/Object;)Z

    .line 141
    invoke-virtual {v8}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6a

    return v1

    :cond_6a
    const/4 v9, 0x1

    if-nez p2, :cond_a1

    .line 151
    invoke-static {v0}, Lcom/android/role/controller/model/Permissions;->isUpdatedSystemApp(Landroid/content/pm/PackageInfo;)Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 152
    invoke-static {p0, v6, v7}, Lcom/android/role/controller/model/Permissions;->getFactoryPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_a1

    .line 155
    invoke-virtual {v8}, Landroid/util/ArraySet;->size()I

    move-result v2

    sub-int/2addr v2, v9

    :goto_7e
    if-ltz v2, :cond_9a

    .line 156
    invoke-virtual {v8, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 157
    invoke-static {v5, v7}, Lcom/android/role/controller/model/Permissions;->isRuntimePermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v10

    if-eqz v10, :cond_97

    iget-object v10, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    invoke-static {v10, v5}, Lcom/android/role/controller/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_97

    .line 159
    invoke-virtual {v8, v2}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    :cond_97
    add-int/lit8 v2, v2, -0x1

    goto :goto_7e

    .line 162
    :cond_9a
    invoke-virtual {v8}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a1

    return v1

    .line 170
    :cond_a1
    invoke-virtual {v8}, Landroid/util/ArraySet;->size()I

    move-result v10

    .line 171
    new-array v11, v10, [Ljava/lang/String;

    move v0, v1

    move v2, v0

    move v5, v2

    :goto_aa
    if-ge v0, v10, :cond_c7

    .line 175
    invoke-virtual {v8, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 177
    invoke-static {v12, v7}, Lcom/android/role/controller/model/Permissions;->isForegroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_bd

    .line 178
    aput-object v12, v11, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_c4

    :cond_bd
    add-int/lit8 v13, v10, -0x1

    sub-int/2addr v13, v2

    .line 182
    aput-object v12, v11, v13

    add-int/lit8 v2, v2, 0x1

    :goto_c4
    add-int/lit8 v0, v0, 0x1

    goto :goto_aa

    .line 189
    :cond_c7
    invoke-static {v7, v6}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v0

    .line 190
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 191
    new-instance v12, Landroid/util/ArraySet;

    .line 192
    invoke-virtual {v8, p0, v9}, Landroid/content/pm/PackageManager;->getWhitelistedRestrictedPermissions(Ljava/lang/String;I)Ljava/util/Set;

    move-result-object v0

    invoke-direct {v12, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    move v13, v1

    move v14, v13

    :goto_da
    if-ge v13, v10, :cond_102

    .line 197
    aget-object v1, v11, v13

    .line 199
    invoke-static {v1, v7}, Lcom/android/role/controller/model/Permissions;->isRestrictedPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_ed

    .line 200
    invoke-interface {v12, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ed

    .line 201
    invoke-virtual {v8, p0, v1, v9}, Landroid/content/pm/PackageManager;->addWhitelistedRestrictedPermission(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_ed
    move-object v0, p0

    move/from16 v2, p3

    move/from16 v5, p6

    .line 205
    invoke-static/range {v0 .. v7}, Lcom/android/role/controller/model/Permissions;->grantSingleAsUser(Ljava/lang/String;Ljava/lang/String;ZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    or-int/2addr v14, v1

    add-int/lit8 v13, v13, 0x1

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    goto :goto_da

    :cond_102
    return v14

    .line 111
    :cond_103
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Permission must be either granted by role, or granted by default, but not both"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static grantPermissionAndAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 9

    .line 350
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->grantPermissionWithoutAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    .line 354
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->isBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2a

    .line 355
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->getPermissionAppOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 358
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->isForegroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_18

    goto :goto_23

    .line 365
    :cond_18
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->getBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 366
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->isPermissionAndAppOpGrantedAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_23

    const/4 v2, 0x4

    .line 373
    :cond_23
    :goto_23
    invoke-static {p0, v1, v2, p2, p3}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    or-int/2addr p0, v0

    return p0

    :cond_29
    return v0

    .line 379
    :cond_2a
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->getForegroundPermissions(Ljava/lang/String;Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 380
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    move v3, v2

    :goto_33
    if-ge v3, v1, :cond_4a

    .line 382
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 384
    invoke-static {v4}, Lcom/android/role/controller/model/Permissions;->getPermissionAppOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_42

    goto :goto_47

    .line 388
    :cond_42
    invoke-static {p0, v4, v2, p2, p3}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v4

    or-int/2addr v0, v4

    :goto_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_4a
    return v0
.end method

.method private static grantPermissionWithoutAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 692
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->isPermissionGrantedWithoutCheckingAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 695
    :cond_8
    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p3

    .line 696
    invoke-virtual {p3, p0, p1, p2}, Landroid/content/pm/PackageManager;->grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static grantSingleAsUser(Ljava/lang/String;Ljava/lang/String;ZZZZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 15

    .line 217
    invoke-static {p0, p1, p6, p7}, Lcom/android/role/controller/model/Permissions;->isPermissionAndAppOpGrantedAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    move-object v5, p6

    move-object v6, p7

    .line 219
    invoke-static/range {v1 .. v6}, Lcom/android/role/controller/model/Permissions;->isPermissionFixedAsUser(Ljava/lang/String;Ljava/lang/String;ZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    move-object p1, v1

    move-object p2, v2

    move-object p6, v6

    const/4 p7, 0x0

    if-eqz p0, :cond_17

    if-nez v0, :cond_17

    return p7

    .line 226
    :cond_17
    invoke-static {p2, p6}, Lcom/android/role/controller/model/Permissions;->isBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_39

    .line 227
    invoke-static {p2, p6}, Lcom/android/role/controller/model/Permissions;->getForegroundPermissions(Ljava/lang/String;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 229
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    move v2, p7

    :goto_26
    if-ge v2, v1, :cond_38

    .line 231
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 233
    invoke-static {p1, v3, v5, p6}, Lcom/android/role/controller/model/Permissions;->isPermissionAndAppOpGrantedAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_35

    goto :goto_39

    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_38
    return p7

    .line 247
    :cond_39
    :goto_39
    invoke-static {p1, p2, v5, p6}, Lcom/android/role/controller/model/Permissions;->grantPermissionAndAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    if-nez v0, :cond_44

    if-eqz p3, :cond_44

    const p7, 0x8000

    :cond_44
    if-eqz p4, :cond_48

    or-int/lit8 p7, p7, 0x20

    :cond_48
    if-eqz p5, :cond_4c

    or-int/lit8 p7, p7, 0x10

    :cond_4c
    move p3, p7

    or-int/lit8 p7, p3, 0x40

    if-nez v0, :cond_55

    const p7, 0x10043

    or-int/2addr p7, p3

    :cond_55
    if-eqz p4, :cond_67

    if-nez p5, :cond_67

    .line 272
    invoke-static {p1, p2, v5, p6}, Lcom/android/role/controller/model/Permissions;->getPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)I

    move-result p4

    and-int/lit8 p5, p4, 0x20

    if-eqz p5, :cond_67

    and-int/lit8 p4, p4, 0x10

    if-eqz p4, :cond_67

    or-int/lit8 p7, p7, 0x10

    :cond_67
    move p4, p7

    move-object p5, v5

    .line 283
    invoke-static/range {p1 .. p6}, Lcom/android/role/controller/model/Permissions;->setPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;Landroid/content/Context;)V

    return p0
.end method

.method private static isBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 2

    .line 770
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->ensureForegroundBackgroundPermissionMappings(Landroid/content/Context;)V

    .line 771
    sget-object p1, Lcom/android/role/controller/model/Permissions;->sBackgroundToForegroundPermissions:Landroid/util/ArrayMap;

    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isForegroundPermission(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 2

    .line 757
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->ensureForegroundBackgroundPermissionMappings(Landroid/content/Context;)V

    .line 758
    sget-object p1, Lcom/android/role/controller/model/Permissions;->sForegroundToBackgroundPermission:Landroid/util/ArrayMap;

    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static isPermissionAndAppOpGrantedAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 9

    .line 292
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->isPermissionGrantedWithoutCheckingAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 298
    :cond_8
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->isPermissionReviewRequiredAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f

    return v1

    .line 302
    :cond_f
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->isBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_42

    .line 304
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->getPermissionAppOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1d

    return v2

    .line 308
    :cond_1d
    invoke-static {p0, v0, p2, p3}, Lcom/android/role/controller/model/Permissions;->getAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_24

    return v1

    .line 312
    :cond_24
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->isForegroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_32

    .line 315
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_31

    return v2

    :cond_31
    return v1

    .line 319
    :cond_32
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 p2, 0x4

    if-eq p1, p2, :cond_41

    .line 320
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_40

    goto :goto_41

    :cond_40
    return v1

    :cond_41
    :goto_41
    return v2

    .line 325
    :cond_42
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->getForegroundPermissions(Ljava/lang/String;Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 326
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    move v3, v1

    :goto_4b
    if-ge v3, v0, :cond_6b

    .line 328
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 330
    invoke-static {v4}, Lcom/android/role/controller/model/Permissions;->getPermissionAppOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_5a

    goto :goto_68

    .line 334
    :cond_5a
    invoke-static {p0, v4, p2, p3}, Lcom/android/role/controller/model/Permissions;->getAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v4

    if-nez v4, :cond_61

    goto :goto_68

    .line 339
    :cond_61
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_68

    return v2

    :cond_68
    :goto_68
    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    :cond_6b
    return v1
.end method

.method private static isPermissionFixedAsUser(Ljava/lang/String;Ljava/lang/String;ZZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 6

    .line 631
    invoke-static {p0, p1, p4, p5}, Lcom/android/role/controller/model/Permissions;->getPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)I

    move-result p0

    if-nez p2, :cond_9

    const/16 p1, 0x14

    goto :goto_a

    :cond_9
    const/4 p1, 0x4

    :goto_a
    if-nez p3, :cond_10

    const p2, 0x10003

    or-int/2addr p1, p2

    :cond_10
    and-int/2addr p0, p1

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private static isPermissionGrantedByDefaultAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 646
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->getPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)I

    move-result p0

    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method static isPermissionGrantedByRoleAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 652
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->getPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)I

    move-result p0

    const p1, 0x8000

    and-int/2addr p0, p1

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private static isPermissionGrantedWithoutCheckingAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 684
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p2

    .line 685
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 686
    invoke-virtual {p2, p1, p0}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static isPermissionReviewRequiredAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 658
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->getPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)I

    move-result p0

    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static isRestrictedPermission(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 5

    .line 725
    sget-object v0, Lcom/android/role/controller/model/Permissions;->sPermissionInfoLock:Ljava/lang/Object;

    monitor-enter v0

    .line 726
    :try_start_3
    sget-object v1, Lcom/android/role/controller/model/Permissions;->sIsRestrictedPermission:Landroid/util/ArrayMap;

    invoke-virtual {v1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_15

    .line 728
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_13
    move-exception p0

    goto :goto_24

    .line 730
    :cond_15
    invoke-static {p0, p1}, Lcom/android/role/controller/model/Permissions;->fetchPermissionInfoLocked(Ljava/lang/String;Landroid/content/Context;)V

    .line 731
    invoke-virtual {v1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 732
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_13

    throw p0
.end method

.method private static isRuntimePermission(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 5

    .line 713
    sget-object v0, Lcom/android/role/controller/model/Permissions;->sPermissionInfoLock:Ljava/lang/Object;

    monitor-enter v0

    .line 714
    :try_start_3
    sget-object v1, Lcom/android/role/controller/model/Permissions;->sIsRuntimePermission:Landroid/util/ArrayMap;

    invoke-virtual {v1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_15

    .line 716
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_13
    move-exception p0

    goto :goto_24

    .line 718
    :cond_15
    invoke-static {p0, p1}, Lcom/android/role/controller/model/Permissions;->fetchPermissionInfoLocked(Ljava/lang/String;Landroid/content/Context;)V

    .line 719
    invoke-virtual {v1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 720
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_13

    throw p0
.end method

.method static isRuntimePermissionsSupportedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 3

    .line 614
    invoke-static {p0, p1, p2}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return p1

    .line 619
    :cond_8
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 p2, 0x17

    if-lt p0, p2, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    return p1
.end method

.method private static isUpdatedSystemApp(Landroid/content/pm/PackageInfo;)Z
    .registers 1

    .line 608
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz p0, :cond_c

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static revokeAsUser(Ljava/lang/String;Ljava/util/List;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 20

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    .line 416
    invoke-static {p0, v5, v6}, Lcom/android/role/controller/model/Permissions;->getPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 421
    :cond_c
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    invoke-static {v2}, Lcom/android/role/controller/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    return v1

    .line 425
    :cond_15
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2, p1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 426
    iget-object p1, v0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/android/role/controller/util/CollectionUtils;->retainAll(Landroid/util/ArraySet;[Ljava/lang/Object;)Z

    .line 427
    invoke-virtual {v2}, Landroid/util/ArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_26

    return v1

    .line 433
    :cond_26
    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result p1

    .line 434
    new-array v7, p1, [Ljava/lang/String;

    move v0, v1

    move v3, v0

    move v4, v3

    :goto_2f
    if-ge v0, p1, :cond_4c

    .line 438
    invoke-virtual {v2, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 440
    invoke-static {v8, v6}, Lcom/android/role/controller/model/Permissions;->isBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_42

    .line 441
    aput-object v8, v7, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_49

    :cond_42
    add-int/lit8 v9, p1, -0x1

    sub-int/2addr v9, v3

    .line 445
    aput-object v8, v7, v9

    add-int/lit8 v3, v3, 0x1

    :goto_49
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 450
    :cond_4c
    invoke-static {v6, v5}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v0

    .line 451
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    const/4 v0, 0x7

    .line 453
    invoke-virtual {v8, p0, v0}, Landroid/content/pm/PackageManager;->getWhitelistedRestrictedPermissions(Ljava/lang/String;I)Ljava/util/Set;

    move-result-object v9

    move v10, v1

    move v11, v10

    :goto_5b
    if-ge v10, p1, :cond_7d

    .line 462
    aget-object v1, v7, v10

    move-object v0, p0

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    .line 464
    invoke-static/range {v0 .. v6}, Lcom/android/role/controller/model/Permissions;->revokeSingleAsUser(Ljava/lang/String;Ljava/lang/String;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v12

    or-int/2addr v11, v12

    .line 469
    invoke-static {p0, v1, v5, v6}, Lcom/android/role/controller/model/Permissions;->isPermissionGrantedByDefaultAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_7a

    .line 470
    invoke-interface {v9, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    const/4 v2, 0x1

    .line 471
    invoke-virtual {v8, p0, v1, v2}, Landroid/content/pm/PackageManager;->removeWhitelistedRestrictedPermission(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_7a
    add-int/lit8 v10, v10, 0x1

    goto :goto_5b

    :cond_7d
    return v11
.end method

.method private static revokePermissionAndAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 15

    .line 529
    invoke-static {p0, p2, p3}, Lcom/android/role/controller/model/Permissions;->isRuntimePermissionsSupportedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 533
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->revokePermissionWithoutAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    goto :goto_d

    :cond_c
    move v2, v1

    .line 538
    :goto_d
    invoke-static {p1, p3}, Lcom/android/role/controller/model/Permissions;->isBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v3

    const/4 v4, 0x4

    if-nez v3, :cond_37

    .line 539
    invoke-static {p1}, Lcom/android/role/controller/model/Permissions;->getPermissionAppOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_36

    .line 543
    invoke-static {v1}, Lcom/android/role/controller/model/Permissions;->getDefaultAppOpMode(Ljava/lang/String;)I

    move-result v3

    .line 544
    invoke-static {p0, v1, v3, p2, p3}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    or-int/2addr v2, v1

    if-eqz v1, :cond_36

    if-nez v0, :cond_36

    if-eq v3, v4, :cond_2b

    if-nez v3, :cond_36

    :cond_2b
    const/16 v7, 0x40

    const/16 v8, 0x40

    move-object v5, p0

    move-object v6, p1

    move-object v9, p2

    move-object v10, p3

    .line 554
    invoke-static/range {v5 .. v10}, Lcom/android/role/controller/model/Permissions;->setPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;Landroid/content/Context;)V

    :cond_36
    return v2

    :cond_37
    move-object v5, p0

    move-object v6, p1

    move-object v9, p2

    move-object v10, p3

    .line 563
    invoke-static {v6, v10}, Lcom/android/role/controller/model/Permissions;->getForegroundPermissions(Ljava/lang/String;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 564
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    :goto_43
    if-ge v1, p1, :cond_62

    .line 566
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 568
    invoke-static {v5, p2, v9, v10}, Lcom/android/role/controller/model/Permissions;->isPermissionAndAppOpGrantedAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p3

    if-nez p3, :cond_52

    goto :goto_5f

    .line 573
    :cond_52
    invoke-static {p2}, Lcom/android/role/controller/model/Permissions;->getPermissionAppOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_59

    goto :goto_5f

    .line 577
    :cond_59
    invoke-static {v5, p2, v4, v9, v10}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p2

    or-int/2addr p2, v2

    move v2, p2

    :goto_5f
    add-int/lit8 v1, v1, 0x1

    goto :goto_43

    :cond_62
    return v2
.end method

.method private static revokePermissionWithoutAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 702
    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/Permissions;->isPermissionGrantedWithoutCheckingAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 706
    :cond_8
    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p3

    .line 707
    invoke-virtual {p3, p0, p1, p2}, Landroid/content/pm/PackageManager;->revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static revokeSingleAsUser(Ljava/lang/String;Ljava/lang/String;ZZZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 14

    if-eq p2, p3, :cond_53

    const/4 v6, 0x0

    if-eqz p2, :cond_17

    .line 488
    invoke-static {p0, p1, p5, p6}, Lcom/android/role/controller/model/Permissions;->isPermissionGrantedByRoleAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_c

    return v6

    :cond_c
    const/4 v2, 0x0

    const v3, 0x8000

    move-object v0, p0

    move-object v1, p1

    move-object v4, p5

    move-object v5, p6

    .line 491
    invoke-static/range {v0 .. v5}, Lcom/android/role/controller/model/Permissions;->setPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;Landroid/content/Context;)V

    :cond_17
    if-eqz p3, :cond_2a

    .line 496
    invoke-static {p0, p1, p5, p6}, Lcom/android/role/controller/model/Permissions;->isPermissionGrantedByDefaultAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_20

    return v6

    :cond_20
    const/4 v2, 0x0

    const/16 v3, 0x20

    move-object v0, p0

    move-object v1, p1

    move-object v4, p5

    move-object v5, p6

    .line 500
    invoke-static/range {v0 .. v5}, Lcom/android/role/controller/model/Permissions;->setPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;Landroid/content/Context;)V

    :cond_2a
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p4

    move-object v4, p5

    move-object v5, p6

    .line 506
    invoke-static/range {v0 .. v5}, Lcom/android/role/controller/model/Permissions;->isPermissionFixedAsUser(Ljava/lang/String;Ljava/lang/String;ZZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 508
    invoke-static {p0, p1, p5, p6}, Lcom/android/role/controller/model/Permissions;->isPermissionAndAppOpGrantedAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3d

    return v6

    .line 513
    :cond_3d
    invoke-static {p1, p6}, Lcom/android/role/controller/model/Permissions;->isForegroundPermission(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 514
    invoke-static {p1, p6}, Lcom/android/role/controller/model/Permissions;->getBackgroundPermission(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 515
    invoke-static {p0, v2, p5, p6}, Lcom/android/role/controller/model/Permissions;->isPermissionAndAppOpGrantedAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4e

    return v6

    .line 522
    :cond_4e
    invoke-static {p0, p1, p5, p6}, Lcom/android/role/controller/model/Permissions;->revokePermissionAndAppOpAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    return v0

    .line 483
    :cond_53
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Permission can be revoked only if either granted by role, or granted by default, but not both"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static setAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;IZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 8

    .line 895
    invoke-static {p0, p1, p4, p5}, Lcom/android/role/controller/model/Permissions;->getAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 896
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p2, :cond_e

    return v1

    .line 899
    :cond_e
    invoke-static {p0, p4, p5}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object p4

    if-nez p4, :cond_28

    .line 902
    sget-object p1, Lcom/android/role/controller/model/Permissions;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Cannot get ApplicationInfo for package to set app op mode: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 906
    :cond_28
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p5, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Landroid/app/AppOpsManager;

    .line 910
    iget p4, p4, Landroid/content/pm/ApplicationInfo;->uid:I

    if-eqz p3, :cond_38

    .line 908
    invoke-virtual {p5, p1, p4, p2}, Landroid/app/AppOpsManager;->setUidMode(Ljava/lang/String;II)V

    goto :goto_3b

    .line 910
    :cond_38
    invoke-virtual {p5, p1, p4, p0, p2}, Landroid/app/AppOpsManager;->setMode(Ljava/lang/String;ILjava/lang/String;I)V

    :goto_3b
    const/4 p0, 0x1

    return p0
.end method

.method static setAppOpPackageModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 11

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move-object v5, p4

    .line 890
    invoke-static/range {v0 .. v5}, Lcom/android/role/controller/model/Permissions;->setAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;IZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 11

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move-object v5, p4

    .line 885
    invoke-static/range {v0 .. v5}, Lcom/android/role/controller/model/Permissions;->setAppOpModeAsUser(Ljava/lang/String;Ljava/lang/String;IZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static setPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;Landroid/content/Context;)V
    .registers 7

    .line 665
    invoke-virtual {p5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p5

    move v0, p2

    move-object p2, p0

    move-object p0, p5

    move-object p5, p4

    move p4, v0

    .line 666
    invoke-virtual/range {p0 .. p5}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    return-void
.end method

.method static setPermissionGrantedByRoleAsUser(Ljava/lang/String;Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)V
    .registers 11

    if-eqz p2, :cond_7

    const p2, 0x8000

    :goto_5
    move v2, p2

    goto :goto_9

    :cond_7
    const/4 p2, 0x0

    goto :goto_5

    :goto_9
    const v3, 0x8000

    move-object v0, p0

    move-object v1, p1

    move-object v4, p3

    move-object v5, p4

    .line 672
    invoke-static/range {v0 .. v5}, Lcom/android/role/controller/model/Permissions;->setPermissionFlagsAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method
