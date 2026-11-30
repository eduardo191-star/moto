.class Lcom/android/role/RoleUserState;
.super Ljava/lang/Object;
.source "RoleUserState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/role/RoleUserState$Callback;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RoleUserState"


# instance fields
.field private mActiveUserIds:Landroid/util/ArrayMap;

.field private mBypassingRoleQualification:Z

.field private final mCallback:Lcom/android/role/RoleUserState$Callback;

.field private final mDefaultHoldersForTest:Ljava/util/Map;

.field private mDestroyed:Z

.field private mFallbackEnabledRoles:Landroid/util/ArraySet;

.field private final mLock:Ljava/lang/Object;

.field private mPackagesHash:Ljava/lang/String;

.field private final mPersistence:Lcom/android/role/persistence/RolesPersistence;

.field private final mPlatformHelper:Lcom/android/server/role/RoleServicePlatformHelper;

.field private mRoles:Landroid/util/ArrayMap;

.field private final mRolesVisibleForTest:Ljava/util/Set;

.field private final mUserId:I

.field private mVersion:I

.field private final mWriteHandler:Landroid/os/Handler;

.field private mWriteScheduled:Z


# direct methods
.method public static synthetic $r8$lambda$jPDoR6B7JGYQI6CsAtCH-k823J4(Lcom/android/role/RoleUserState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->writeFile()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(ILcom/android/server/role/RoleServicePlatformHelper;Lcom/android/role/RoleUserState$Callback;Z)V
    .registers 11

    .line 132
    new-instance v5, Landroid/os/Handler;

    .line 133
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->get()Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 132
    invoke-direct/range {v0 .. v5}, Lcom/android/role/RoleUserState;-><init>(ILcom/android/server/role/RoleServicePlatformHelper;Lcom/android/role/RoleUserState$Callback;ZLandroid/os/Handler;)V

    return-void
.end method

.method public constructor <init>(ILcom/android/server/role/RoleServicePlatformHelper;Lcom/android/role/RoleUserState$Callback;ZLandroid/os/Handler;)V
    .registers 8

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {}, Lcom/android/role/persistence/RolesPersistence;->createInstance()Lcom/android/role/persistence/RolesPersistence;

    move-result-object v0

    iput-object v0, p0, Lcom/android/role/RoleUserState;->mPersistence:Lcom/android/role/persistence/RolesPersistence;

    .line 74
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    const/4 v1, -0x1

    .line 77
    iput v1, p0, Lcom/android/role/RoleUserState;->mVersion:I

    .line 90
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    .line 97
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    .line 101
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    .line 105
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/role/RoleUserState;->mDefaultHoldersForTest:Ljava/util/Map;

    .line 109
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/role/RoleUserState;->mRolesVisibleForTest:Ljava/util/Set;

    .line 149
    iput p1, p0, Lcom/android/role/RoleUserState;->mUserId:I

    .line 150
    iput-object p2, p0, Lcom/android/role/RoleUserState;->mPlatformHelper:Lcom/android/server/role/RoleServicePlatformHelper;

    .line 151
    iput-object p3, p0, Lcom/android/role/RoleUserState;->mCallback:Lcom/android/role/RoleUserState$Callback;

    .line 152
    iput-object p5, p0, Lcom/android/role/RoleUserState;->mWriteHandler:Landroid/os/Handler;

    .line 154
    monitor-enter v0

    .line 155
    :try_start_3f
    iput-boolean p4, p0, Lcom/android/role/RoleUserState;->mBypassingRoleQualification:Z

    .line 156
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_46

    .line 158
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->readFile()V

    return-void

    :catchall_46
    move-exception p0

    .line 156
    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw p0
.end method

.method private readFile()V
    .registers 9

    .line 584
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 585
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mPersistence:Lcom/android/role/persistence/RolesPersistence;

    iget v2, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/role/persistence/RolesPersistence;->readForUser(Landroid/os/UserHandle;)Lcom/android/role/persistence/RolesState;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 591
    invoke-virtual {v1}, Lcom/android/role/persistence/RolesState;->getVersion()I

    move-result v2

    iput v2, p0, Lcom/android/role/RoleUserState;->mVersion:I

    .line 592
    invoke-virtual {v1}, Lcom/android/role/persistence/RolesState;->getPackagesHash()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/role/RoleUserState;->mPackagesHash:Ljava/lang/String;

    .line 593
    invoke-virtual {v1}, Lcom/android/role/persistence/RolesState;->getRoles()Ljava/util/Map;

    move-result-object v2

    .line 594
    invoke-virtual {v1}, Lcom/android/role/persistence/RolesState;->getFallbackEnabledRoles()Ljava/util/Set;

    move-result-object v3

    .line 595
    invoke-virtual {v1}, Lcom/android/role/persistence/RolesState;->getActiveUserIds()Ljava/util/Map;

    move-result-object v4

    goto :goto_3a

    :catchall_2a
    move-exception p0

    goto :goto_85

    .line 597
    :cond_2c
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mPlatformHelper:Lcom/android/server/role/RoleServicePlatformHelper;

    iget v3, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-interface {v2, v3}, Lcom/android/server/role/RoleServicePlatformHelper;->getLegacyRoleState(I)Ljava/util/Map;

    move-result-object v2

    .line 598
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 599
    sget-object v4, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 601
    :goto_3a
    iget-object v5, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->clear()V

    .line 602
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_47
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 603
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 604
    new-instance v7, Landroid/util/ArraySet;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-direct {v7, v5}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 605
    iget-object v5, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v5, v6, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_47

    .line 607
    :cond_6a
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->clear()V

    .line 608
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 609
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->clear()V

    .line 611
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-virtual {v2, v4}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    if-nez v1, :cond_83

    .line 614
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 616
    :cond_83
    monitor-exit v0

    return-void

    :goto_85
    monitor-exit v0
    :try_end_86
    .catchall {:try_start_3 .. :try_end_86} :catchall_2a

    throw p0
.end method

.method private scheduleWriteFileLocked()V
    .registers 5

    .line 547
    iget-boolean v0, p0, Lcom/android/role/RoleUserState;->mDestroyed:Z

    if-eqz v0, :cond_5

    goto :goto_18

    .line 551
    :cond_5
    iget-boolean v0, p0, Lcom/android/role/RoleUserState;->mWriteScheduled:Z

    if-nez v0, :cond_18

    .line 552
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mWriteHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/role/RoleUserState$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/role/RoleUserState$$ExternalSyntheticLambda0;-><init>(Lcom/android/role/RoleUserState;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    .line 553
    iput-boolean v0, p0, Lcom/android/role/RoleUserState;->mWriteScheduled:Z

    :cond_18
    :goto_18
    return-void
.end method

.method private snapshotActiveUserIds()Landroid/util/ArrayMap;
    .registers 2

    .line 705
    new-instance v0, Landroid/util/ArrayMap;

    iget-object p0, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-direct {v0, p0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    return-object v0
.end method

.method private snapshotFallbackEnabledRoles()Landroid/util/ArraySet;
    .registers 2

    .line 699
    new-instance v0, Landroid/util/ArraySet;

    iget-object p0, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    return-object v0
.end method

.method private snapshotRolesLocked()Landroid/util/ArrayMap;
    .registers 7

    .line 685
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 686
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-static {v1}, Lcom/android/permission/util/CollectionUtils;->size(Ljava/util/Map;)I

    move-result v1

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_29

    .line 687
    iget-object v3, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 688
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArraySet;

    .line 690
    new-instance v5, Landroid/util/ArraySet;

    invoke-direct {v5, v4}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 691
    invoke-virtual {v0, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_29
    return-object v0
.end method

.method private writeFile()V
    .registers 9

    .line 560
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 561
    :try_start_3
    iget-boolean v0, p0, Lcom/android/role/RoleUserState;->mDestroyed:Z

    if-eqz v0, :cond_c

    .line 562
    monitor-exit v1

    return-void

    :catchall_9
    move-exception v0

    move-object p0, v0

    goto :goto_39

    :cond_c
    const/4 v0, 0x0

    .line 565
    iput-boolean v0, p0, Lcom/android/role/RoleUserState;->mWriteScheduled:Z

    .line 568
    iget-boolean v0, p0, Lcom/android/role/RoleUserState;->mBypassingRoleQualification:Z

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    :goto_14
    move-object v4, v0

    goto :goto_19

    :cond_16
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mPackagesHash:Ljava/lang/String;

    goto :goto_14

    .line 570
    :goto_19
    new-instance v2, Lcom/android/role/persistence/RolesState;

    iget v3, p0, Lcom/android/role/RoleUserState;->mVersion:I

    .line 571
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->snapshotRolesLocked()Landroid/util/ArrayMap;

    move-result-object v5

    .line 572
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->snapshotFallbackEnabledRoles()Landroid/util/ArraySet;

    move-result-object v6

    invoke-direct {p0}, Lcom/android/role/RoleUserState;->snapshotActiveUserIds()Landroid/util/ArrayMap;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/android/role/persistence/RolesState;-><init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V

    .line 578
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_9

    .line 580
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mPersistence:Lcom/android/role/persistence/RolesPersistence;

    iget p0, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-interface {v0, v2, p0}, Lcom/android/role/persistence/RolesPersistence;->writeForUser(Lcom/android/role/persistence/RolesState;Landroid/os/UserHandle;)V

    return-void

    .line 578
    :goto_39
    :try_start_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_9

    throw p0
.end method


# virtual methods
.method public addRoleHolder(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 392
    const-string v0, "Cannot add role holder for unknown role, role: "

    iget-object v1, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 393
    :try_start_5
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArraySet;

    if-nez v2, :cond_37

    .line 395
    sget-object v2, Lcom/android/role/RoleUserState;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", package: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", user: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 397
    monitor-exit v1

    return p0

    :catchall_35
    move-exception p0

    goto :goto_4c

    .line 399
    :cond_37
    invoke-virtual {v2, p2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_40

    .line 401
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 403
    :cond_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_5 .. :try_end_41} :catchall_35

    if-eqz p2, :cond_4a

    .line 406
    iget-object p2, p0, Lcom/android/role/RoleUserState;->mCallback:Lcom/android/role/RoleUserState$Callback;

    iget p0, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-interface {p2, p1, p0}, Lcom/android/role/RoleUserState$Callback;->onRoleHoldersChanged(Ljava/lang/String;I)V

    :cond_4a
    const/4 p0, 0x1

    return p0

    .line 403
    :goto_4c
    :try_start_4c
    monitor-exit v1
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_35

    throw p0
.end method

.method public addRoleName(Ljava/lang/String;)Z
    .registers 6

    .line 331
    const-string v0, "Added new role: "

    iget-object v1, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 332
    :try_start_5
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f

    .line 333
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {v2, p1, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 334
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {v2, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 335
    sget-object v2, Lcom/android/role/RoleUserState;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", user: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    const/4 p0, 0x1

    .line 337
    monitor-exit v1

    return p0

    :catchall_3d
    move-exception p0

    goto :goto_42

    :cond_3f
    const/4 p0, 0x0

    .line 339
    monitor-exit v1

    return p0

    .line 341
    :goto_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_5 .. :try_end_43} :catchall_3d

    throw p0
.end method

.method public destroy()V
    .registers 4

    .line 713
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 714
    :try_start_3
    iget-boolean v1, p0, Lcom/android/role/RoleUserState;->mDestroyed:Z

    if-nez v1, :cond_1f

    .line 717
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mWriteHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 718
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mPersistence:Lcom/android/role/persistence/RolesPersistence;

    iget v2, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/role/persistence/RolesPersistence;->deleteForUser(Landroid/os/UserHandle;)V

    const/4 v1, 0x1

    .line 719
    iput-boolean v1, p0, Lcom/android/role/RoleUserState;->mDestroyed:Z

    .line 720
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    goto :goto_27

    .line 715
    :cond_1f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "This RoleUserState has already been destroyed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 720
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_1d

    throw p0
.end method

.method public dump(Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;Ljava/lang/String;J)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 631
    iget-object v2, v0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 632
    :try_start_7
    iget v3, v0, Lcom/android/role/RoleUserState;->mVersion:I

    .line 633
    iget-object v4, v0, Lcom/android/role/RoleUserState;->mPackagesHash:Ljava/lang/String;

    .line 634
    invoke-direct {v0}, Lcom/android/role/RoleUserState;->snapshotRolesLocked()Landroid/util/ArrayMap;

    move-result-object v5

    .line 635
    invoke-direct {v0}, Lcom/android/role/RoleUserState;->snapshotFallbackEnabledRoles()Landroid/util/ArraySet;

    move-result-object v6

    .line 636
    invoke-direct {v0}, Lcom/android/role/RoleUserState;->snapshotActiveUserIds()Landroid/util/ArrayMap;

    move-result-object v7

    .line 637
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_b3

    .line 639
    invoke-virtual/range {p1 .. p4}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->start(Ljava/lang/String;J)J

    move-result-wide v8

    .line 640
    const-string v2, "user_id"

    const-wide v10, 0x10500000001L

    iget v0, v0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-virtual {v1, v2, v10, v11, v0}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JI)V

    .line 641
    const-string v0, "version"

    const-wide v10, 0x10500000002L

    invoke-virtual {v1, v0, v10, v11, v3}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JI)V

    .line 642
    const-string v0, "packages_hash"

    const-wide v2, 0x10900000003L

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JLjava/lang/String;)V

    .line 644
    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_41
    if-ge v3, v0, :cond_af

    .line 646
    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 647
    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/ArraySet;

    .line 648
    invoke-virtual {v6, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v11

    .line 649
    invoke-virtual {v7, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    .line 651
    const-string v13, "roles"

    const-wide v14, 0x20b00000004L

    invoke-virtual {v1, v13, v14, v15}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->start(Ljava/lang/String;J)J

    move-result-wide v13

    .line 652
    const-string v15, "name"

    move/from16 p2, v3

    const-wide v2, 0x10900000001L

    invoke-virtual {v1, v15, v2, v3, v4}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JLjava/lang/String;)V

    .line 653
    const-string v2, "fallback_enabled"

    const-wide v3, 0x10800000003L

    invoke-virtual {v1, v2, v3, v4, v11}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JZ)V

    if-eqz v12, :cond_8a

    .line 655
    const-string v2, "active_user_id"

    const-wide v3, 0x10500000004L

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-virtual {v1, v2, v3, v4, v11}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JI)V

    .line 657
    :cond_8a
    invoke-virtual {v10}, Landroid/util/ArraySet;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_8f
    if-ge v3, v2, :cond_a9

    .line 659
    invoke-virtual {v10, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 661
    const-string v11, "holders"

    move/from16 p3, v2

    move v12, v3

    const-wide v2, 0x20900000002L

    invoke-virtual {v1, v11, v2, v3, v4}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JLjava/lang/String;)V

    add-int/lit8 v3, v12, 0x1

    move/from16 v2, p3

    goto :goto_8f

    .line 664
    :cond_a9
    invoke-virtual {v1, v13, v14}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->end(J)V

    add-int/lit8 v3, p2, 0x1

    goto :goto_41

    .line 667
    :cond_af
    invoke-virtual {v1, v8, v9}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->end(J)V

    return-void

    :catchall_b3
    move-exception v0

    .line 637
    :try_start_b4
    monitor-exit v2
    :try_end_b5
    .catchall {:try_start_b4 .. :try_end_b5} :catchall_b3

    throw v0
.end method

.method public getActiveRolesForUser(I)Ljava/util/List;
    .registers 7

    .line 473
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 474
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 475
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_30

    .line 477
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, p1, :cond_2d

    .line 479
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 480
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :catchall_2b
    move-exception p0

    goto :goto_32

    :cond_2d
    :goto_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 483
    :cond_30
    monitor-exit v0

    return-object v1

    .line 484
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_2b

    throw p0
.end method

.method public getActiveUserForRole(Ljava/lang/String;)I
    .registers 4

    .line 466
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 467
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    const/16 v1, -0x2710

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_17
    move-exception p0

    .line 468
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method

.method public getDefaultHoldersForTest(Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 514
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 515
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mDefaultHoldersForTest:Ljava/util/Map;

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    .line 516
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public getHeldRoles(Ljava/lang/String;)Ljava/util/List;
    .registers 7

    .line 448
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 449
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 450
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_30

    .line 452
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArraySet;

    invoke-virtual {v4, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 453
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :catchall_2b
    move-exception p0

    goto :goto_32

    :cond_2d
    :goto_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 456
    :cond_30
    monitor-exit v0

    return-object v1

    .line 457
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_2b

    throw p0
.end method

.method public getPackagesHash()Ljava/lang/String;
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 202
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mPackagesHash:Ljava/lang/String;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 203
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getRoleHolders(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 3

    .line 314
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 315
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/ArraySet;

    if-nez p0, :cond_12

    const/4 p0, 0x0

    .line 317
    monitor-exit v0

    return-object p0

    :catchall_10
    move-exception p0

    goto :goto_19

    .line 319
    :cond_12
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1, p0}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    monitor-exit v0

    return-object p1

    .line 320
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_10

    throw p0
.end method

.method public getRolesAndHolders()Landroid/util/ArrayMap;
    .registers 2

    .line 677
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 678
    :try_start_3
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->snapshotRolesLocked()Landroid/util/ArrayMap;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 679
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public isFallbackEnabled(Ljava/lang/String;)Z
    .registers 3

    .line 248
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 250
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public isRoleAvailable(Ljava/lang/String;)Z
    .registers 3

    .line 300
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 301
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 302
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public isRoleVisibleForTest(Ljava/lang/String;)Z
    .registers 3

    .line 527
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 528
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mRolesVisibleForTest:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 529
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public isVersionUpgradeNeeded()Z
    .registers 3

    .line 189
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 190
    :try_start_3
    iget p0, p0, Lcom/android/role/RoleUserState;->mVersion:I

    const/4 v1, 0x1

    if-ge p0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    monitor-exit v0

    return v1

    :catchall_c
    move-exception p0

    .line 191
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public removeRoleHolder(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 423
    const-string v0, "Cannot remove role holder for unknown role, role: "

    iget-object v1, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 424
    :try_start_5
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArraySet;

    if-nez v2, :cond_37

    .line 426
    sget-object v2, Lcom/android/role/RoleUserState;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", package: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", user: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 428
    monitor-exit v1

    return p0

    :catchall_35
    move-exception p0

    goto :goto_4c

    .line 431
    :cond_37
    invoke-virtual {v2, p2}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_40

    .line 433
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 435
    :cond_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_5 .. :try_end_41} :catchall_35

    if-eqz p2, :cond_4a

    .line 438
    iget-object p2, p0, Lcom/android/role/RoleUserState;->mCallback:Lcom/android/role/RoleUserState$Callback;

    iget p0, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-interface {p2, p1, p0}, Lcom/android/role/RoleUserState$Callback;->onRoleHoldersChanged(Ljava/lang/String;I)V

    :cond_4a
    const/4 p0, 0x1

    return p0

    .line 435
    :goto_4c
    :try_start_4c
    monitor-exit v1
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_35

    throw p0
.end method

.method public setActiveUserForRole(Ljava/lang/String;I)Z
    .registers 5

    .line 498
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 499
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_18

    .line 503
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, p2, :cond_18

    const/4 p0, 0x0

    .line 504
    monitor-exit v0

    return p0

    :catchall_16
    move-exception p0

    goto :goto_27

    .line 506
    :cond_18
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mActiveUserIds:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 507
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    const/4 p0, 0x1

    .line 508
    monitor-exit v0

    return p0

    .line 509
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_16

    throw p0
.end method

.method public setBypassingRoleQualification(Z)V
    .registers 4

    .line 238
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 239
    :try_start_3
    iget-boolean v1, p0, Lcom/android/role/RoleUserState;->mBypassingRoleQualification:Z

    if-ne v1, p1, :cond_b

    .line 240
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_12

    .line 242
    :cond_b
    iput-boolean p1, p0, Lcom/android/role/RoleUserState;->mBypassingRoleQualification:Z

    .line 243
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 244
    monitor-exit v0

    return-void

    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_9

    throw p0
.end method

.method public setDefaultHoldersForTest(Ljava/lang/String;Ljava/util/List;)V
    .registers 4

    .line 521
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 522
    :try_start_3
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mDefaultHoldersForTest:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public setFallbackEnabled(Ljava/lang/String;Z)V
    .registers 7

    .line 254
    const-string v0, "Cannot set fallback enabled for unknown role, role: "

    iget-object v1, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 255
    :try_start_5
    iget-object v2, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 256
    sget-object v2, Lcom/android/role/RoleUserState;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", fallbackEnabled: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", user: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    monitor-exit v1

    return-void

    :catchall_32
    move-exception p0

    goto :goto_4e

    .line 260
    :cond_34
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, p2, :cond_3e

    .line 261
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_5 .. :try_end_3d} :catchall_32

    return-void

    .line 266
    :cond_3e
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    if-eqz p2, :cond_46

    .line 264
    :try_start_42
    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_49

    .line 266
    :cond_46
    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 268
    :goto_49
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 269
    monitor-exit v1

    return-void

    :goto_4e
    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_42 .. :try_end_4f} :catchall_32

    throw p0
.end method

.method public setPackagesHash(Ljava/lang/String;)V
    .registers 4

    .line 212
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 213
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mPackagesHash:Ljava/lang/String;

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 214
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_16

    .line 216
    :cond_f
    iput-object p1, p0, Lcom/android/role/RoleUserState;->mPackagesHash:Ljava/lang/String;

    .line 217
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 218
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_d

    throw p0
.end method

.method public setRoleNames(Ljava/util/List;)V
    .registers 11

    .line 350
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 353
    :try_start_3
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ltz v1, :cond_64

    .line 354
    iget-object v5, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v5, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 356
    invoke-interface {p1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_61

    .line 357
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v4, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArraySet;

    .line 358
    invoke-virtual {v4}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_56

    .line 359
    sget-object v6, Lcom/android/role/RoleUserState;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Holders of a removed role should have been cleaned up, role: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", holders: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", user: "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_56

    :catchall_54
    move-exception p0

    goto :goto_7f

    .line 363
    :cond_56
    :goto_56
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v4, v1}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 364
    iget-object v4, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {v4, v5}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move v4, v2

    :cond_61
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    .line 369
    :cond_64
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    :goto_68
    if-ge v3, v1, :cond_78

    .line 371
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/android/role/RoleUserState;->addRoleName(Ljava/lang/String;)Z

    move-result v2

    or-int/2addr v4, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_68

    :cond_78
    if-eqz v4, :cond_7d

    .line 375
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 377
    :cond_7d
    monitor-exit v0

    return-void

    :goto_7f
    monitor-exit v0
    :try_end_80
    .catchall {:try_start_3 .. :try_end_80} :catchall_54

    throw p0
.end method

.method public setRoleVisibleForTest(Ljava/lang/String;Z)V
    .registers 4

    .line 533
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 537
    iget-object p0, p0, Lcom/android/role/RoleUserState;->mRolesVisibleForTest:Ljava/util/Set;

    if-eqz p2, :cond_d

    .line 535
    :try_start_7
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :catchall_b
    move-exception p0

    goto :goto_12

    .line 537
    :cond_d
    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 539
    :goto_10
    monitor-exit v0

    return-void

    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_b

    throw p0
.end method

.method public upgradeVersion(Ljava/util/List;)V
    .registers 8

    .line 276
    iget-object v0, p0, Lcom/android/role/RoleUserState;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 277
    :try_start_3
    iget v1, p0, Lcom/android/role/RoleUserState;->mVersion:I

    const/4 v2, 0x1

    if-ge v1, v2, :cond_51

    .line 278
    iget-object v1, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    iget-object v3, p0, Lcom/android/role/RoleUserState;->mRoles:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 279
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v1, :cond_2a

    .line 281
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 282
    iget-object v5, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {v5, v4}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :catchall_28
    move-exception p0

    goto :goto_53

    .line 284
    :cond_2a
    sget-object p1, Lcom/android/role/RoleUserState;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Migrated fallback enabled roles: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/role/RoleUserState;->mFallbackEnabledRoles:Landroid/util/ArraySet;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", user: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/role/RoleUserState;->mUserId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    iput v2, p0, Lcom/android/role/RoleUserState;->mVersion:I

    .line 287
    invoke-direct {p0}, Lcom/android/role/RoleUserState;->scheduleWriteFileLocked()V

    .line 289
    :cond_51
    monitor-exit v0

    return-void

    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_3 .. :try_end_54} :catchall_28

    throw p0
.end method
