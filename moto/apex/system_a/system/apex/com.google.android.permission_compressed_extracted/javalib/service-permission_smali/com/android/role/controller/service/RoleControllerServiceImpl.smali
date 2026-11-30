.class public Lcom/android/role/controller/service/RoleControllerServiceImpl;
.super Landroid/app/role/RoleControllerService;
.source "RoleControllerServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/role/controller/service/RoleControllerServiceImpl$SetActiveUserForRoleMethod;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static volatile sSetActiveUserForRoleMethod:Lcom/android/role/controller/service/RoleControllerServiceImpl$SetActiveUserForRoleMethod;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mUser:Landroid/os/UserHandle;

.field private mUserRoleManager:Landroid/app/role/RoleManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 50
    const-class v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 3

    .line 71
    invoke-direct {p0}, Landroid/app/role/RoleControllerService;-><init>()V

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->init(Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method private addFallbackRoleHolderMaybe(Lcom/android/role/controller/model/Role;)Z
    .registers 9

    .line 440
    invoke-virtual {p1}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object v0

    .line 441
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v1, v0}, Landroid/app/role/RoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 442
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_12

    return v2

    .line 446
    :cond_12
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v3, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v1, v3}, Lcom/android/role/controller/model/Role;->getFallbackHolderAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1d

    return v2

    .line 451
    :cond_1d
    iget-object v2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v3, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v1, v2, v3}, Lcom/android/role/controller/model/Role;->isPackageQualifiedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v2

    const-string v3, ", user: "

    const-string v4, ", role: "

    if-nez v2, :cond_52

    .line 452
    sget-object p1, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Fallback role holder package doesn\'t qualify for the role, package: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 454
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 452
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 458
    :cond_52
    sget-object v2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Adding package as fallback role holder, package: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 459
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 458
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    invoke-virtual {p1}, Lcom/android/role/controller/model/Role;->shouldOverrideUserWhenGranting()Z

    move-result v0

    .line 464
    invoke-direct {p0, p1, v1, v0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->addRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private addRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z
    .registers 10

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    .line 374
    invoke-direct/range {v0 .. v5}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->addRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;ZZZ)Z

    move-result p0

    return p0
.end method

.method private addRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;ZZZ)Z
    .registers 12

    .line 380
    iget-object v4, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v5, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/role/controller/model/Role;->grantAsUser(Ljava/lang/String;ZZLandroid/os/UserHandle;Landroid/content/Context;)V

    .line 382
    invoke-virtual {v0}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object p1

    if-nez p5, :cond_17

    .line 384
    iget-object p2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {p2, p1, v1}, Landroid/app/role/RoleManager;->addRoleHolderFromController(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p5

    :cond_17
    if-nez p5, :cond_42

    .line 387
    sget-object p2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Failed to add role holder in RoleManager, package: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", role: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", user: "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 388
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 387
    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    return p5
.end method

.method private static checkFlags(II)Z
    .registers 5

    and-int v0, p0, p1

    if-eq v0, p0, :cond_29

    .line 520
    sget-object v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "flags is invalid, flags: 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", allowed flags: 0x"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 520
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_29
    const/4 p0, 0x1

    return p0
.end method

.method private clearRoleHoldersInternal(Lcom/android/role/controller/model/Role;Z)Z
    .registers 10

    .line 418
    invoke-virtual {p1}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object v0

    .line 419
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v1, v0}, Landroid/app/role/RoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 422
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    move v5, v4

    :goto_11
    if-ge v5, v2, :cond_23

    .line 424
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 425
    invoke-direct {p0, p1, v6, p2}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->removeRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_20

    move v3, v4

    :cond_20
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    :cond_23
    if-nez v3, :cond_46

    .line 432
    sget-object p1, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Failed to clear role holders, role: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", user: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 433
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 432
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_46
    return v3
.end method

.method private static hasFlag(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-ne p0, p1, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private init(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 3

    .line 83
    iput-object p1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 84
    iput-object p2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    .line 85
    invoke-static {p2, p1}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p1

    .line 86
    const-class p2, Landroid/app/role/RoleManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/role/RoleManager;

    iput-object p1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    return-void
.end method

.method private removeRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z
    .registers 14

    .line 396
    iget-object v0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {p2, v0, v1}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 398
    const-string v1, ", user: "

    if-nez v0, :cond_2b

    .line 399
    sget-object v2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Cannot get ApplicationInfo for package: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 400
    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 399
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    if-eqz v0, :cond_39

    .line 404
    iget-object v8, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v9, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    const/4 v7, 0x0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    invoke-virtual/range {v4 .. v9}, Lcom/android/role/controller/model/Role;->revokeAsUser(Ljava/lang/String;ZZLandroid/os/UserHandle;Landroid/content/Context;)V

    goto :goto_3b

    :cond_39
    move-object v4, p1

    move-object v5, p2

    .line 407
    :goto_3b
    invoke-virtual {v4}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object p1

    .line 408
    iget-object p2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {p2, p1, v5}, Landroid/app/role/RoleManager;->removeRoleHolderFromController(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_6e

    .line 410
    sget-object p3, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to remove role holder in RoleManager, package: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", role: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 411
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 410
    invoke-static {p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    return p2
.end method


# virtual methods
.method public onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 15

    const/4 v0, 0x1

    .line 242
    invoke-static {p3, v0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->checkFlags(II)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_9

    return v2

    .line 246
    :cond_9
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/android/role/controller/model/Role;

    .line 247
    const-string v1, ", user: "

    if-nez v4, :cond_3a

    .line 248
    sget-object p2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unknown role: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 251
    :cond_3a
    iget-object v3, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v5, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3, v5}, Lcom/android/role/controller/model/Role;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_64

    .line 252
    sget-object p2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Role is unavailable: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 256
    :cond_64
    iget-object v3, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v5, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4, p2, v3, v5}, Lcom/android/role/controller/model/Role;->isPackageQualifiedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v3

    const-string v5, ", role: "

    if-nez v3, :cond_96

    .line 257
    sget-object p3, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Package does not qualify for the role, package: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 258
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 257
    invoke-static {p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 263
    :cond_96
    invoke-virtual {v4}, Lcom/android/role/controller/model/Role;->isExclusive()Z

    move-result v3

    if-eqz v3, :cond_f9

    .line 264
    invoke-virtual {v4}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result v3

    const/4 v6, 0x2

    if-ne v3, v6, :cond_ae

    .line 265
    sget-object v3, Lcom/android/role/controller/service/RoleControllerServiceImpl;->sSetActiveUserForRoleMethod:Lcom/android/role/controller/service/RoleControllerServiceImpl$SetActiveUserForRoleMethod;

    iget-object v6, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v6}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v6

    invoke-interface {v3, p1, v6, p3}, Lcom/android/role/controller/service/RoleControllerServiceImpl$SetActiveUserForRoleMethod;->setActiveUserForRole(Ljava/lang/String;II)V

    .line 269
    :cond_ae
    iget-object v3, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v3, p1}, Landroid/app/role/RoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 270
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    move v7, v2

    move v8, v7

    :goto_ba
    if-ge v7, v6, :cond_fa

    .line 272
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 274
    invoke-static {v9, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ef

    .line 275
    sget-object v8, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Package is already a role holder, package: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 276
    invoke-virtual {v10}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 275
    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v8, v0

    goto :goto_f6

    .line 281
    :cond_ef
    invoke-direct {p0, v4, v9, v2}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->removeRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_f6

    return v2

    :cond_f6
    :goto_f6
    add-int/lit8 v7, v7, 0x1

    goto :goto_ba

    :cond_f9
    move v8, v2

    .line 289
    :cond_fa
    invoke-static {p3, v0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->hasFlag(II)Z

    move-result v6

    .line 291
    invoke-virtual {v4}, Lcom/android/role/controller/model/Role;->shouldOverrideUserWhenGranting()Z

    move-result v7

    move-object v3, p0

    move-object v5, p2

    .line 290
    invoke-direct/range {v3 .. v8}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->addRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;ZZZ)Z

    move-result p0

    if-nez p0, :cond_10b

    return v2

    .line 296
    :cond_10b
    iget-object p0, v3, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object p1, v3, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v5, p0, p1}, Lcom/android/role/controller/model/Role;->onHolderAddedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    .line 297
    iget-object p0, v3, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object p1, v3, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4, p0, p1}, Lcom/android/role/controller/model/Role;->onHolderChangedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V

    return v0
.end method

.method public onClearRoleHolders(Ljava/lang/String;I)Z
    .registers 9

    const/4 v0, 0x1

    .line 340
    invoke-static {p2, v0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->checkFlags(II)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_9

    return v2

    .line 344
    :cond_9
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/role/controller/model/Role;

    .line 345
    const-string v3, ", user: "

    if-nez v1, :cond_39

    .line 346
    sget-object p2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown role: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 349
    :cond_39
    iget-object v4, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v5, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v4, v5}, Lcom/android/role/controller/model/Role;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_63

    .line 350
    sget-object p2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Role is unavailable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 354
    :cond_63
    invoke-static {p2, v0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->hasFlag(II)Z

    move-result p1

    .line 355
    invoke-direct {p0, v1, p1}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->clearRoleHoldersInternal(Lcom/android/role/controller/model/Role;Z)Z

    move-result p1

    if-nez p1, :cond_6e

    return v2

    .line 361
    :cond_6e
    invoke-direct {p0, v1}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->addFallbackRoleHolderMaybe(Lcom/android/role/controller/model/Role;)Z

    move-result p1

    if-nez p1, :cond_75

    return v2

    .line 366
    :cond_75
    iget-object p1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1, p0}, Lcom/android/role/controller/model/Role;->onHolderChangedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V

    return v0
.end method

.method public onCreate()V
    .registers 2

    .line 77
    invoke-super {p0}, Landroid/app/role/RoleControllerService;->onCreate()V

    .line 79
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-direct {p0, v0, p0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->init(Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public onGetLegacyFallbackDisabledRoles()Ljava/util/List;
    .registers 2

    .line 514
    iget-object v0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/android/role/controller/util/LegacyRoleFallbackEnabledUtils;->getFallbackDisabledRoles(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public onGrantDefaultRoles()Z
    .registers 19

    move-object/from16 v0, p0

    .line 97
    iget-object v1, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object v1

    .line 98
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 99
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 100
    new-instance v7, Landroid/util/ArraySet;

    invoke-direct {v7}, Landroid/util/ArraySet;-><init>()V

    .line 101
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v3

    const/4 v8, 0x0

    move v4, v8

    :goto_1d
    if-ge v4, v3, :cond_48

    .line 103
    invoke-virtual {v1, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/role/controller/model/Role;

    .line 105
    iget-object v9, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v10, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v9, v10}, Lcom/android/role/controller/model/Role;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_30

    goto :goto_45

    .line 108
    :cond_30
    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    invoke-virtual {v5}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object v5

    .line 110
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object v9, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v9, v5}, Landroid/app/role/RoleManager;->isRoleAvailable(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_45

    .line 112
    invoke-virtual {v7, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_45
    :goto_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 119
    :cond_48
    iget-object v3, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v3, v2}, Landroid/app/role/RoleManager;->setRoleNamesFromController(Ljava/util/List;)V

    .line 121
    invoke-virtual {v7}, Landroid/util/ArraySet;->size()I

    move-result v2

    move v3, v8

    :goto_52
    if-ge v3, v2, :cond_6a

    .line 123
    invoke-virtual {v7, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 125
    invoke-virtual {v1, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/role/controller/model/Role;

    .line 126
    iget-object v5, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v9, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v5, v9}, Lcom/android/role/controller/model/Role;->onRoleAddedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_52

    .line 130
    :cond_6a
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    move v10, v8

    :goto_6f
    if-ge v10, v9, :cond_24b

    .line 132
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/role/controller/model/Role;

    .line 134
    invoke-virtual {v1}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object v12

    .line 136
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v2

    if-eqz v2, :cond_cc

    .line 137
    invoke-virtual {v1}, Lcom/android/role/controller/model/Role;->getExclusivity()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_cc

    .line 138
    iget-object v2, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v2, v12}, Landroid/app/role/RoleManager;->getActiveUserForRole(Ljava/lang/String;)Landroid/os/UserHandle;

    move-result-object v2

    if-nez v2, :cond_cc

    .line 139
    iget-object v2, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v3, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/android/role/controller/util/UserUtils;->getProfileParentOrSelf(Landroid/os/UserHandle;Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v2

    .line 140
    iget-object v3, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-static {v3, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cc

    .line 141
    sget-object v2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "No active user for role: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", setting active user to user: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 142
    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 141
    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    sget-object v2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->sSetActiveUserForRoleMethod:Lcom/android/role/controller/service/RoleControllerServiceImpl$SetActiveUserForRoleMethod;

    iget-object v3, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 144
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    .line 143
    invoke-interface {v2, v12, v3, v8}, Lcom/android/role/controller/service/RoleControllerServiceImpl$SetActiveUserForRoleMethod;->setActiveUserForRole(Ljava/lang/String;II)V

    .line 151
    :cond_cc
    iget-object v2, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v2, v12}, Landroid/app/role/RoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    .line 152
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    move v15, v8

    .line 154
    :goto_d7
    const-string v2, ", role: "

    const-string v3, ", user: "

    if-ge v15, v14, :cond_128

    .line 156
    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 158
    iget-object v5, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v11, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v4, v5, v11}, Lcom/android/role/controller/model/Role;->isPackageQualifiedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_fb

    .line 159
    invoke-virtual {v1}, Lcom/android/role/controller/model/Role;->shouldOnlyGrantWhenAdded()Z

    move-result v2

    if-nez v2, :cond_124

    move-object v2, v4

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v3, 0x0

    .line 163
    invoke-direct/range {v0 .. v5}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->addRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;ZZZ)Z

    goto :goto_124

    .line 166
    :cond_fb
    sget-object v5, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v8, "Removing package that no longer qualifies for the role, package: "

    invoke-direct {v11, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 168
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 166
    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    .line 169
    invoke-direct {v0, v1, v4, v2}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->removeRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z

    :cond_124
    :goto_124
    add-int/lit8 v15, v15, 0x1

    const/4 v8, 0x0

    goto :goto_d7

    .line 175
    :cond_128
    iget-object v4, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v4, v12}, Landroid/app/role/RoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 176
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 177
    iget-object v8, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v8}, Lcom/android/role/controller/model/Role;->isStatic(Landroid/content/Context;)Z

    move-result v8

    if-eqz v5, :cond_13c

    if-eqz v8, :cond_1de

    .line 180
    :cond_13c
    invoke-virtual {v7, v12}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_147

    if-eqz v8, :cond_145

    goto :goto_147

    :cond_145
    const/4 v5, 0x0

    goto :goto_14f

    .line 181
    :cond_147
    :goto_147
    iget-object v5, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v8, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v5, v8}, Lcom/android/role/controller/model/Role;->getDefaultHoldersAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    :goto_14f
    if-eqz v5, :cond_157

    .line 183
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_163

    .line 184
    :cond_157
    iget-object v5, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v8, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    .line 185
    invoke-virtual {v1, v5, v8}, Lcom/android/role/controller/model/Role;->getFallbackHolderAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 184
    invoke-static {v5}, Lcom/android/role/controller/util/CollectionUtils;->singletonOrEmpty(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 188
    :cond_163
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    const/4 v11, 0x0

    :goto_168
    if-ge v11, v8, :cond_1de

    .line 191
    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 193
    invoke-interface {v4, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_179

    move-object/from16 v17, v4

    goto :goto_1d9

    .line 198
    :cond_179
    iget-object v14, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v15, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v13, v14, v15}, Lcom/android/role/controller/model/Role;->isPackageQualifiedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v14

    if-nez v14, :cond_1ab

    .line 199
    sget-object v14, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v17, v4

    const-string v4, "Default/fallback role holder package doesn\'t qualify for the role, package: "

    invoke-direct {v15, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 201
    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 199
    invoke-static {v14, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d9

    :cond_1ab
    move-object/from16 v17, v4

    .line 204
    sget-object v4, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Adding package as default/fallback role holder, package: "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 206
    invoke-virtual {v15}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 204
    invoke-static {v4, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    invoke-virtual {v1}, Lcom/android/role/controller/model/Role;->shouldOverrideUserWhenGranting()Z

    move-result v4

    invoke-direct {v0, v1, v13, v4}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->addRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z

    :goto_1d9
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v4, v17

    goto :goto_168

    .line 216
    :cond_1de
    iget-object v4, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUserRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {v4, v12}, Landroid/app/role/RoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 217
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .line 218
    invoke-virtual {v1}, Lcom/android/role/controller/model/Role;->isExclusive()Z

    move-result v8

    if-eqz v8, :cond_245

    const/4 v8, 0x1

    if-le v5, v8, :cond_245

    .line 219
    sget-object v8, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "Multiple packages holding an exclusive role, role: "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 220
    invoke-virtual {v13}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 219
    invoke-static {v8, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v11, 0x1

    :goto_211
    if-ge v11, v5, :cond_245

    .line 225
    invoke-interface {v4, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 227
    sget-object v13, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Removing extraneous package for an exclusive role, package: "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    .line 229
    invoke-virtual {v15}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 227
    invoke-static {v13, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v13, 0x0

    .line 230
    invoke-direct {v0, v1, v8, v13}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->removeRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_211

    :cond_245
    const/4 v13, 0x0

    add-int/lit8 v10, v10, 0x1

    move v8, v13

    goto/16 :goto_6f

    :cond_24b
    const/16 v16, 0x1

    return v16
.end method

.method public onIsApplicationQualifiedForRole(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onIsApplicationVisibleForRole(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 479
    iget-object v0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/role/controller/model/Role;

    const/4 v0, 0x0

    if-nez p1, :cond_10

    return v0

    .line 483
    :cond_10
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v1, v2}, Lcom/android/role/controller/model/Role;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1b

    return v0

    .line 486
    :cond_1b
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, p2, v1, v2}, Lcom/android/role/controller/model/Role;->isPackageQualifiedAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_26

    return v0

    .line 489
    :cond_26
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {p2, v1, v2}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    if-eqz p2, :cond_3d

    .line 491
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, p2, v1, p0}, Lcom/android/role/controller/model/Role;->isApplicationVisibleAsUser(Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_3b

    goto :goto_3d

    :cond_3b
    const/4 p0, 0x1

    return p0

    :cond_3d
    :goto_3d
    return v0
.end method

.method public onIsRoleVisible(Ljava/lang/String;)Z
    .registers 5

    .line 500
    iget-object v0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/role/controller/model/Role;

    const/4 v0, 0x0

    if-nez p1, :cond_10

    return v0

    .line 504
    :cond_10
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v2, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v1, v2}, Lcom/android/role/controller/model/Role;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1b

    return v0

    .line 508
    :cond_1b
    iget-object v0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0, p0}, Lcom/android/role/controller/model/Role;->isVisibleAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public onRemoveRoleHolder(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 10

    const/4 v0, 0x1

    .line 306
    invoke-static {p3, v0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->checkFlags(II)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_9

    return v2

    .line 310
    :cond_9
    iget-object v1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/role/controller/model/Roles;->get(Landroid/content/Context;)Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/role/controller/model/Role;

    .line 311
    const-string v3, ", user: "

    if-nez v1, :cond_39

    .line 312
    sget-object p2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unknown role: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 315
    :cond_39
    iget-object v4, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object v5, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v4, v5}, Lcom/android/role/controller/model/Role;->isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_63

    .line 316
    sget-object p2, Lcom/android/role/controller/service/RoleControllerServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Role is unavailable: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 320
    :cond_63
    invoke-static {p3, v0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->hasFlag(II)Z

    move-result p1

    .line 321
    invoke-direct {p0, v1, p2, p1}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->removeRoleHolderInternal(Lcom/android/role/controller/model/Role;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_6e

    return v2

    .line 327
    :cond_6e
    invoke-direct {p0, v1}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->addFallbackRoleHolderMaybe(Lcom/android/role/controller/model/Role;)Z

    move-result p1

    if-nez p1, :cond_75

    return v2

    .line 332
    :cond_75
    iget-object p1, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mUser:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/android/role/controller/service/RoleControllerServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1, p0}, Lcom/android/role/controller/model/Role;->onHolderChangedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V

    return v0
.end method
