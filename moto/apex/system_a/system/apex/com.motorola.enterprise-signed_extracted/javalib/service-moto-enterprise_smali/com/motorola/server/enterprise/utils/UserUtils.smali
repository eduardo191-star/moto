.class public abstract Lcom/motorola/server/enterprise/utils/UserUtils;
.super Ljava/lang/Object;
.source "UserUtils.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "UserUtils"

.field static mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/utils/UserUtils;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private static addUIDsToList(Ljava/util/List;Landroid/content/pm/PackageManager;Ljava/util/List;)V
    .registers 6

    .line 169
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 171
    :try_start_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addUIDsToList: adding "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 172
    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_30
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_10 .. :try_end_30} :catch_31

    goto :goto_4

    .line 174
    :catch_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Package not found: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    goto :goto_4

    :cond_46
    return-void
.end method

.method private static enablePackages(Landroid/content/pm/PackageManager;Ljava/util/List;)V
    .registers 5

    .line 341
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 343
    :try_start_12
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_15} :catch_16

    goto :goto_4

    :catch_16
    move-exception v0

    .line 345
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    goto :goto_4

    :cond_30
    return-void
.end method

.method public static enablePackagesForAllUsers(Landroid/content/Context;Ljava/util/List;)V
    .registers 7

    .line 302
    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getHandlesForAllUsers(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 305
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 306
    invoke-static {p0, v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    if-nez v2, :cond_1f

    return-void

    .line 311
    :cond_1f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "enablePackages "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " for user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    .line 312
    invoke-static {v2, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->enablePackages(Landroid/content/pm/PackageManager;Ljava/util/List;)V

    goto :goto_8

    :cond_43
    return-void
.end method

.method public static enablePackagesForManagedUser(Landroid/content/Context;Ljava/util/List;)V
    .registers 4

    .line 324
    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    .line 330
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_e

    return-void

    .line 336
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enablePackagesForManagedUser app list to enable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    .line 337
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->enablePackages(Landroid/content/pm/PackageManager;Ljava/util/List;)V

    return-void
.end method

.method public static getDeviceOwnerUid(Landroid/content/Context;)I
    .registers 5

    .line 269
    invoke-static {}, Lcom/motorola/server/enterprise/utils/UserUtils;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, -0x3

    return p0

    .line 273
    :cond_8
    sget-object v0, Lcom/motorola/server/enterprise/utils/UserUtils;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_12

    const/4 p0, -0x2

    return p0

    .line 278
    :cond_12
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 281
    :try_start_18
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v1, 0x0

    .line 282
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0

    .line 283
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "Device Owner package is %s (uid: %d)"

    .line 284
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 283
    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_34} :catch_35

    return p0

    :catch_35
    move-exception p0

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to get Device Owner App - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    :cond_4a
    const/4 p0, -0x1

    return p0
.end method

.method public static getHandlesForAllUsers(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 89
    invoke-static {p0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;
    .registers 2

    .line 44
    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 46
    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getManagedProfileOwnerUid(Landroid/content/Context;)I
    .registers 2

    .line 196
    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileUserId(Landroid/content/Context;)I

    move-result v0

    if-gez v0, :cond_8

    const/4 p0, -0x5

    goto :goto_c

    .line 199
    :cond_8
    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getProfileOwnerUid(Landroid/content/Context;I)I

    move-result p0

    :goto_c
    return p0
.end method

.method public static getManagedProfileUserId(Landroid/content/Context;)I
    .registers 1

    .line 78
    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, -0x1

    goto :goto_c

    .line 79
    :cond_8
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    :goto_c
    return p0
.end method

.method public static getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;
    .registers 1

    .line 57
    invoke-static {p0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/os/UserManager;)Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method public static getManagedUserHandle(Landroid/os/UserManager;)Landroid/os/UserHandle;
    .registers 3

    .line 61
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    .line 62
    invoke-virtual {p0, v0}, Landroid/os/UserManager;->getProfiles(I)Ljava/util/List;

    move-result-object p0

    .line 64
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/UserInfo;

    .line 65
    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 66
    invoke-virtual {v0}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_24

    :cond_23
    const/4 p0, 0x0

    :goto_24
    return-object p0
.end method

.method public static getProfileOwnerUid(Landroid/content/Context;I)I
    .registers 6

    .line 219
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 221
    invoke-static {}, Lcom/motorola/server/enterprise/utils/UserUtils;->hasMotoDevicePolicyAdapterService()Z

    move-result v1

    if-nez v1, :cond_c

    const/4 p0, -0x3

    return p0

    :cond_c
    if-nez v0, :cond_10

    const/4 p0, -0x4

    return p0

    .line 229
    :cond_10
    sget-object v1, Lcom/motorola/server/enterprise/utils/UserUtils;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_1a

    const/4 p0, -0x2

    return p0

    .line 234
    :cond_1a
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5a

    .line 237
    :try_start_20
    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    .line 238
    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0

    .line 239
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "Profile Owner package for user %d is %s (uid: %d)"

    .line 241
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v1, v3}, [Ljava/lang/Object;

    move-result-object p1

    .line 239
    invoke-static {v0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_44} :catch_45

    return p0

    :catch_45
    move-exception p0

    .line 244
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unable to get Profile Owner App: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    :cond_5a
    const/4 p0, -0x1

    return p0
.end method

.method public static getUIDListForAllUsers(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 115
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 116
    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getHandlesForAllUsers(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 123
    :cond_d
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 124
    invoke-static {p0, v2}, Lcom/motorola/server/enterprise/utils/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    if-nez v3, :cond_28

    goto :goto_11

    .line 130
    :cond_28
    invoke-static {p1, v3, v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->addUIDsToList(Ljava/util/List;Landroid/content/pm/PackageManager;Ljava/util/List;)V

    .line 131
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "List after adding uids for user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    goto :goto_11

    :cond_4c
    return-object v0
.end method

.method public static getUIDListForManagedProfile(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_11

    const/4 p0, 0x0

    return-object p0

    .line 154
    :cond_11
    invoke-static {p1, p0, v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->addUIDsToList(Ljava/util/List;Landroid/content/pm/PackageManager;Ljava/util/List;)V

    .line 155
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "List after adding uids for managed profile:\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->logIfDebuggable(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;
    .registers 3

    const/4 v0, 0x0

    .line 101
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private static hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 252
    sget-object v0, Lcom/motorola/server/enterprise/utils/UserUtils;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    return v0
.end method

.method private static logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 351
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 352
    sget-object v0, Lcom/motorola/server/enterprise/utils/UserUtils;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method
