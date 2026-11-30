.class public final Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final GRANT_TIME_TO_START_ACCESS_DATE_PERIOD:Ljava/time/Period;


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mContext:Landroid/content/Context;

.field public mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mPackageManager:Landroid/content/pm/PackageManager;

.field public mPermissionIntentAppsTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const/16 v0, 0x1e

    .line 2
    .line 3
    invoke-static {v0}, Ljava/time/Period;->ofDays(I)Ljava/time/Period;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->GRANT_TIME_TO_START_ACCESS_DATE_PERIOD:Ljava/time/Period;

    .line 8
    .line 9
    return-void
.end method

.method public static isFromSplitPermission(II)Z
    .registers 5

    .line 1
    const/16 v0, 0x17

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-lt p1, v0, :cond_c

    .line 6
    .line 7
    and-int/lit16 p0, p0, 0x80

    .line 8
    .line 9
    if-eqz p0, :cond_b

    .line 10
    .line 11
    return v2

    .line 12
    :cond_b
    return v1

    .line 13
    :cond_c
    and-int/lit8 p0, p0, 0x40

    .line 14
    .line 15
    if-eqz p0, :cond_11

    .line 16
    .line 17
    return v2

    .line 18
    :cond_11
    return v1
.end method

.method public static toLegacyPermission(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    const-string v0, "android.permission.health.READ_HEART_RATE"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_b

    .line 8
    .line 9
    const-string p0, "android.permission.BODY_SENSORS"

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    const-string v0, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_16

    .line 19
    .line 20
    const-string p0, "android.permission.BODY_SENSORS_BACKGROUND"

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 24
    .line 25
    new-instance v1, Ljava/lang/StringBuilder;

    .line 26
    .line 27
    const-string v2, "toLegacyPermission() encounters unexpected permission "

    .line 28
    .line 29
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string p0, ", should be one of READ_HEART_RATE and READ_HEALTH_DATA_IN_BACKGROUND"

    .line 36
    .line 37
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw v0
.end method


# virtual methods
.method public final enforceManageHealthPermissions(Ljava/lang/String;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-string v0, "android.permission.MANAGE_HEALTH_PERMISSIONS"

    .line 4
    .line 5
    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final enforceValidHealthPermission(Ljava/lang/String;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    invoke-static {p0}, Landroid/health/connect/HealthConnectManager;->getHealthPermissions(Landroid/content/Context;)Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_d

    .line 12
    .line 13
    return-void

    .line 14
    :cond_d
    const-string p0, "invalid health permission "

    .line 15
    .line 16
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final enforceValidHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V
    .registers 6

    .line 1
    const-wide/16 v0, 0x1000

    .line 2
    .line 3
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 8
    .line 9
    invoke-static {p1, p2, v0, v1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    new-instance v0, Landroid/util/ArraySet;

    .line 14
    .line 15
    iget-object p2, p2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 16
    .line 17
    invoke-direct {v0, p2}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    :goto_17
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result p3

    .line 28
    if-eqz p3, :cond_34

    .line 29
    .line 30
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p3

    .line 34
    check-cast p3, Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v0, p3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_2d

    .line 41
    .line 42
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidHealthPermission(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    goto :goto_17

    .line 46
    :cond_2d
    const-string p0, "undeclared permission "

    .line 47
    .line 48
    const-string p2, " for package "

    .line 49
    .line 50
    invoke-static {p0, p3, p2, p1}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    :cond_34
    return-void
.end method

.method public final enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 8
    .line 9
    invoke-static {p1, p2, v0, p0}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;
    .registers 7

    .line 1
    const-string v0, "getGrantedHealthPermissions"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 7
    .line 8
    .line 9
    move-result p2

    .line 10
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 11
    .line 12
    .line 13
    move-result p2

    .line 14
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    :try_start_18
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 26
    .line 27
    const-wide/16 v2, 0x1000

    .line 28
    .line 29
    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-static {p1, p2, v2, p0}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getGrantedHealthPermissions(Landroid/content/Context;Landroid/content/pm/PackageInfo;)Ljava/util/List;

    .line 38
    .line 39
    .line 40
    move-result-object p0
    :try_end_28
    .catchall {:try_start_18 .. :try_end_28} :catchall_2c

    .line 41
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 42
    .line 43
    .line 44
    return-object p0

    .line 45
    :catchall_2c
    move-exception p0

    .line 46
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 47
    .line 48
    .line 49
    throw p0
.end method

.method public final getHealthDataStartDateAccess(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/Optional;
    .registers 5

    .line 1
    const-string v0, "getHealthDataStartDateAccess"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 7
    .line 8
    .line 9
    move-result p2

    .line 10
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 11
    .line 12
    .line 13
    move-result p2

    .line 14
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 19
    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 22
    .line 23
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 24
    .line 25
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    invoke-static {p1, p2, v1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageUid(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    if-eqz v0, :cond_50

    .line 35
    .line 36
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->initAndValidateUserStateIfNeedLocked(Landroid/os/UserHandle;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->getGrantTimeReadLocked(Ljava/lang/Integer;)Ljava/util/Optional;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_31

    .line 48
    .line 49
    goto :goto_3d

    .line 50
    :cond_31
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    const/4 v1, 0x1

    .line 55
    invoke-virtual {p0, p2, p1, v1}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->updateFirstGrantTimesFromPermissionState(Landroid/os/UserHandle;IZ)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->getGrantTimeReadLocked(Ljava/lang/Integer;)Ljava/util/Optional;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    :goto_3d
    new-instance p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda0;

    .line 63
    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1, p0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    new-instance p1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda1;

    .line 72
    .line 73
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p0, p1}, Ljava/util/Optional;->or(Ljava/util/function/Supplier;)Ljava/util/Optional;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    return-object p0

    .line 81
    :cond_50
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 82
    .line 83
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 84
    .line 85
    .line 86
    move-result p2

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    .line 88
    .line 89
    const-string v1, "Package name "

    .line 90
    .line 91
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string p1, " of user "

    .line 98
    .line 99
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    const-string p1, " not found."

    .line 106
    .line 107
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw p0
.end method

.method public final getHealthDataStartDateAccessOrThrow(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/time/Instant;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthDataStartDateAccess(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/Optional;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/util/Optional;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-nez p1, :cond_11

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Ljava/time/Instant;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_11
    const-string p0, "Incorrect health permission state, likely because the calling application\'s manifest does not specify handling android.intent.action.VIEW_PERMISSION_USAGE with android.intent.category.HEALTH_PERMISSIONS"

    .line 19
    .line 20
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    return-object p0
.end method

.method public final getHealthPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I
    .registers 7

    .line 1
    const-string v0, "getHealthPermissionFlags"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p3}, Landroid/os/UserHandle;->getIdentifier()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    :try_start_18
    invoke-static {p2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual {p0, p1, p3, v2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    .line 30
    .line 31
    .line 32
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 33
    .line 34
    invoke-virtual {p0, p2, p1, p3}, Landroid/content/pm/PackageManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 35
    .line 36
    .line 37
    move-result p0
    :try_end_25
    .catchall {:try_start_18 .. :try_end_25} :catchall_29

    .line 38
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 39
    .line 40
    .line 41
    return p0

    .line 42
    :catchall_29
    move-exception p0

    .line 43
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 44
    .line 45
    .line 46
    throw p0
.end method

.method public final getHealthPermissionsFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Ljava/util/Map;
    .registers 9

    .line 1
    const-string v0, "getHealthPermissionsFlags"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 7
    .line 8
    .line 9
    move-result p2

    .line 10
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 11
    .line 12
    .line 13
    move-result p2

    .line 14
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    :try_start_18
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    .line 26
    .line 27
    .line 28
    new-instance v2, Landroid/util/ArrayMap;

    .line 29
    .line 30
    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 31
    .line 32
    .line 33
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object p3

    .line 37
    :goto_24
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-eqz v3, :cond_3e

    .line 42
    .line 43
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    check-cast v3, Ljava/lang/String;

    .line 48
    .line 49
    iget-object v4, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 50
    .line 51
    invoke-virtual {v4, v3, p1, p2}, Landroid/content/pm/PackageManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    invoke-virtual {v2, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3d
    .catchall {:try_start_18 .. :try_end_3d} :catchall_42

    .line 60
    .line 61
    .line 62
    goto :goto_24

    .line 63
    :cond_3e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 64
    .line 65
    .line 66
    return-object v2

    .line 67
    :catchall_42
    move-exception p0

    .line 68
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 69
    .line 70
    .line 71
    throw p0
.end method

.method public final grantHealthPermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 17

    .line 1
    move-object/from16 v7, p3

    .line 2
    .line 3
    const-string v1, "grantHealthPermission"

    .line 4
    .line 5
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidHealthPermission(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v7}, Landroid/os/UserHandle;->getIdentifier()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 20
    .line 21
    .line 22
    move-result-object v6

    .line 23
    invoke-virtual {p0, p1, v6}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 24
    .line 25
    .line 26
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 27
    .line 28
    const/16 v4, 0x24

    .line 29
    .line 30
    const-string v8, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    .line 31
    .line 32
    const-string v9, "android.permission.health.READ_HEART_RATE"

    .line 33
    .line 34
    const/4 v5, 0x1

    .line 35
    if-lt v1, v4, :cond_6c

    .line 36
    .line 37
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 38
    .line 39
    const-string v10, "android.hardware.type.watch"

    .line 40
    .line 41
    invoke-virtual {v1, v10}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result v1

    .line 45
    const/4 v10, 0x0

    .line 46
    if-eqz v1, :cond_31

    .line 47
    .line 48
    move v5, v10

    .line 49
    goto :goto_6c

    .line 50
    :cond_31
    invoke-virtual {p2, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    if-nez v1, :cond_3e

    .line 55
    .line 56
    invoke-virtual {p2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-nez v1, :cond_3e

    .line 61
    .line 62
    goto :goto_6b

    .line 63
    :cond_3e
    const-wide/16 v11, 0x1000

    .line 64
    .line 65
    :try_start_40
    invoke-static {v11, v12}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    iget-object v11, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 70
    .line 71
    invoke-static {p1, v6, v1, v11}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 72
    .line 73
    .line 74
    move-result-object v1
    :try_end_4a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_40 .. :try_end_4a} :catch_6b

    .line 75
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 76
    .line 77
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 78
    .line 79
    if-lt v1, v4, :cond_51

    .line 80
    .line 81
    goto :goto_6b

    .line 82
    :cond_51
    invoke-static {p2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    :try_start_55
    invoke-virtual {p0, p1, v6, v4}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthPermissionsFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Ljava/util/Map;

    .line 87
    .line 88
    .line 89
    move-result-object v4
    :try_end_59
    .catch Ljava/lang/IllegalArgumentException; {:try_start_55 .. :try_end_59} :catch_6b

    .line 90
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v10

    .line 94
    invoke-interface {v4, p2, v10}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    check-cast v4, Ljava/lang/Integer;

    .line 99
    .line 100
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 101
    .line 102
    .line 103
    move-result v4

    .line 104
    invoke-static {v4, v1}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->isFromSplitPermission(II)Z

    .line 105
    .line 106
    .line 107
    move-result v10

    .line 108
    :catch_6b
    :goto_6b
    xor-int/2addr v5, v10

    .line 109
    :cond_6c
    :goto_6c
    if-nez v5, :cond_6f

    .line 110
    .line 111
    goto :goto_77

    .line 112
    :cond_6f
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPermissionIntentAppsTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 113
    .line 114
    invoke-virtual {v1, p1, v6}, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->supportsPermissionUsageIntent(Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    if-eqz v1, :cond_da

    .line 119
    .line 120
    :goto_77
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 121
    .line 122
    .line 123
    move-result-wide v10

    .line 124
    :try_start_7b
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 125
    .line 126
    invoke-virtual {v1, p1, p2, v6}, Landroid/content/pm/PackageManager;->grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 127
    .line 128
    .line 129
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 130
    .line 131
    const v4, 0x20003

    .line 132
    .line 133
    .line 134
    const/4 v5, 0x1

    .line 135
    move-object v3, p1

    .line 136
    move-object v2, p2

    .line 137
    invoke-virtual/range {v1 .. v6}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p2, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    move-result v1

    .line 144
    if-nez v1, :cond_9c

    .line 145
    .line 146
    invoke-virtual {p2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    move-result v1

    .line 150
    if-eqz v1, :cond_98

    .line 151
    .line 152
    goto :goto_9c

    .line 153
    :cond_98
    move-object v6, v7

    .line 154
    goto :goto_ba

    .line 155
    :catchall_9a
    move-exception v0

    .line 156
    goto :goto_d6

    .line 157
    :cond_9c
    :goto_9c
    invoke-static {p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->toLegacyPermission(Ljava/lang/String;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v1

    .line 161
    invoke-virtual {p0, p1, v1, v7}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->isAppRequestingPermissionWithOutdatedTargetSdk(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 162
    .line 163
    .line 164
    move-result v1

    .line 165
    if-eqz v1, :cond_98

    .line 166
    .line 167
    invoke-static {p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->toLegacyPermission(Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 172
    .line 173
    invoke-virtual {v1, p1, v2, v7}, Landroid/content/pm/PackageManager;->grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 174
    .line 175
    .line 176
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 177
    .line 178
    const v4, 0x20003

    .line 179
    .line 180
    .line 181
    const/4 v5, 0x1

    .line 182
    move-object v3, p1

    .line 183
    move-object v6, v7

    .line 184
    invoke-virtual/range {v1 .. v6}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    .line 185
    .line 186
    .line 187
    :goto_ba
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 188
    .line 189
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getOrInsertAppInfoId(Ljava/lang/String;)J

    .line 190
    .line 191
    .line 192
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 193
    .line 194
    invoke-virtual {v1, p2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->isWritePermission(Ljava/lang/String;)Z

    .line 195
    .line 196
    .line 197
    move-result v1

    .line 198
    if-eqz v1, :cond_d2

    .line 199
    .line 200
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 201
    .line 202
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 203
    .line 204
    invoke-virtual {v0, p2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getHealthDataCategoryForWritePermission(Ljava/lang/String;)I

    .line 205
    .line 206
    .line 207
    move-result v0

    .line 208
    invoke-virtual {v1, p1, v0, v6}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->appendToPriorityList(Ljava/lang/String;ILandroid/os/UserHandle;)V
    :try_end_d2
    .catchall {:try_start_7b .. :try_end_d2} :catchall_9a

    .line 209
    .line 210
    .line 211
    :cond_d2
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 212
    .line 213
    .line 214
    return-void

    .line 215
    :goto_d6
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 216
    .line 217
    .line 218
    throw v0

    .line 219
    :cond_da
    new-instance v0, Ljava/lang/SecurityException;

    .line 220
    .line 221
    new-instance v1, Ljava/lang/StringBuilder;

    .line 222
    .line 223
    const-string v2, "Package "

    .line 224
    .line 225
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    .line 230
    .line 231
    const-string v2, " for "

    .line 232
    .line 233
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v2

    .line 240
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    .line 242
    .line 243
    const-string v2, " doesn\'t support health permissions usage intent."

    .line 244
    .line 245
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    .line 247
    .line 248
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v1

    .line 252
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    throw v0
.end method

.method public final handleIncomingUser(I)I
    .registers 4

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-ne p1, v0, :cond_f

    .line 14
    .line 15
    goto :goto_26

    .line 16
    :cond_f
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 17
    .line 18
    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    .line 19
    .line 20
    invoke-virtual {p0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    if-nez p0, :cond_27

    .line 25
    .line 26
    sget-object p0, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    if-ne p1, p0, :cond_26

    .line 33
    .line 34
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    return p0

    .line 39
    :cond_26
    :goto_26
    return p1

    .line 40
    :cond_27
    new-instance p0, Ljava/lang/SecurityException;

    .line 41
    .line 42
    new-instance p1, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    const-string v1, "Permission denied. Need to run as either the calling user id ("

    .line 45
    .line 46
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string v0, "), or with android.permission.INTERACT_ACROSS_USERS_FULL permission"

    .line 53
    .line 54
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p0
.end method

.method public final hasNonUserSensitiveHealthPermission(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 12

    .line 1
    const-wide/16 v0, 0x1000

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    :try_start_3
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-static {p1, p2, v0, p3}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 9
    .line 10
    .line 11
    move-result-object p3
    :try_end_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_b} :catch_44

    .line 12
    iget-object v0, p3, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 13
    .line 14
    iget-object p3, p3, Landroid/content/pm/PackageInfo;->requestedPermissionsFlags:[I

    .line 15
    .line 16
    if-eqz v0, :cond_43

    .line 17
    .line 18
    if-nez p3, :cond_14

    .line 19
    .line 20
    goto :goto_43

    .line 21
    :cond_14
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 22
    .line 23
    invoke-static {v1}, Landroid/health/connect/HealthConnectManager;->getHealthPermissions(Landroid/content/Context;)Ljava/util/Set;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    array-length v3, v0

    .line 28
    move v4, v2

    .line 29
    :goto_1c
    if-ge v4, v3, :cond_43

    .line 30
    .line 31
    aget v5, p3, v4

    .line 32
    .line 33
    aget-object v6, v0, v4

    .line 34
    .line 35
    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v7

    .line 39
    if-nez v7, :cond_29

    .line 40
    .line 41
    goto :goto_3e

    .line 42
    :cond_29
    invoke-virtual {p0, p1, v6, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    and-int/lit8 v5, v5, 0x2

    .line 47
    .line 48
    if-eqz v5, :cond_3a

    .line 49
    .line 50
    and-int/lit8 v5, v6, 0x8

    .line 51
    .line 52
    if-nez v5, :cond_3a

    .line 53
    .line 54
    and-int/lit16 v5, v6, 0x100

    .line 55
    .line 56
    if-eqz v5, :cond_41

    .line 57
    .line 58
    goto :goto_3e

    .line 59
    :cond_3a
    and-int/lit16 v5, v6, 0x200

    .line 60
    .line 61
    if-eqz v5, :cond_41

    .line 62
    .line 63
    :goto_3e
    add-int/lit8 v4, v4, 0x1

    .line 64
    .line 65
    goto :goto_1c

    .line 66
    :cond_41
    const/4 p0, 0x1

    .line 67
    return p0

    .line 68
    :cond_43
    :goto_43
    return v2

    .line 69
    :catch_44
    new-instance p0, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string p2, "Invalid package name "

    .line 72
    .line 73
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    const-string p1, "HealthConnectPermissionHelper"

    .line 84
    .line 85
    invoke-static {p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    return v2
.end method

.method public final isAppRequestingPermissionWithOutdatedTargetSdk(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 9

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x24

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-lt v0, v1, :cond_29

    .line 7
    .line 8
    if-ge v0, v1, :cond_a

    .line 9
    .line 10
    goto :goto_29

    .line 11
    :cond_a
    const-wide/16 v3, 0x1000

    .line 12
    .line 13
    :try_start_c
    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 18
    .line 19
    invoke-static {p1, p3, v0, p0}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 20
    .line 21
    .line 22
    move-result-object p0
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_16} :catch_29

    .line 23
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 24
    .line 25
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 26
    .line 27
    if-lt p1, v1, :cond_1d

    .line 28
    .line 29
    goto :goto_29

    .line 30
    :cond_1d
    new-instance p1, Landroid/util/ArraySet;

    .line 31
    .line 32
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 33
    .line 34
    invoke-direct {p1, p0}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, p2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    return p0

    .line 42
    :catch_29
    :cond_29
    :goto_29
    return v2
.end method

.method public final removeFromPriorityListIfRequired(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->isWritePermission(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_31

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 12
    .line 13
    invoke-virtual {p0, p2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getHealthDataCategoryForWritePermission(Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-enter v0

    .line 18
    :try_start_11
    iget-object p2, v0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 19
    .line 20
    invoke-virtual {p2}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p2

    .line 28
    if-eqz p2, :cond_2d

    .line 29
    .line 30
    iget-object p2, v0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserManager:Landroid/os/UserManager;

    .line 31
    .line 32
    invoke-virtual {p2, p3}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    .line 33
    .line 34
    .line 35
    move-result p2

    .line 36
    if-nez p2, :cond_26

    .line 37
    .line 38
    goto :goto_2d

    .line 39
    :cond_26
    invoke-virtual {v0, p1, p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->maybeRemoveAppFromPriorityList(Ljava/lang/String;I)V
    :try_end_29
    .catchall {:try_start_11 .. :try_end_29} :catchall_2b

    .line 40
    .line 41
    .line 42
    monitor-exit v0

    .line 43
    return-void

    .line 44
    :catchall_2b
    move-exception p0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit v0

    .line 47
    return-void

    .line 48
    :goto_2f
    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2b

    .line 49
    throw p0

    .line 50
    :cond_31
    return-void
.end method

.method public final revokeAllHealthPermissions(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 6

    .line 1
    const-string v0, "revokeAllHealthPermissions"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p3}, Landroid/os/UserHandle;->getIdentifier()I

    .line 7
    .line 8
    .line 9
    move-result p3

    .line 10
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 11
    .line 12
    .line 13
    move-result p3

    .line 14
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 15
    .line 16
    .line 17
    move-result-object p3

    .line 18
    invoke-virtual {p0, p1, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    :try_start_18
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->revokeAllHealthPermissionsUnchecked(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 26
    .line 27
    .line 28
    move-result p0
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_20

    .line 29
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 30
    .line 31
    .line 32
    return p0

    .line 33
    :catchall_20
    move-exception p0

    .line 34
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 35
    .line 36
    .line 37
    throw p0
.end method

.method public final revokeAllHealthPermissionsUnchecked(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 13

    .line 1
    iget-object v3, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-wide/16 v4, 0x1000

    .line 4
    .line 5
    invoke-static {v4, v5}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 6
    .line 7
    .line 8
    move-result-object v4

    .line 9
    invoke-static {p1, p3, v4, v3}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getGrantedHealthPermissions(Landroid/content/Context;Landroid/content/pm/PackageInfo;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v7

    .line 17
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 18
    .line 19
    .line 20
    move-result-object v8

    .line 21
    :goto_14
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    if-eqz v3, :cond_3c

    .line 26
    .line 27
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    check-cast v3, Ljava/lang/String;

    .line 32
    .line 33
    iget-object v4, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 34
    .line 35
    if-nez p2, :cond_27

    .line 36
    .line 37
    const-string v5, "Unknown Reason"

    .line 38
    .line 39
    goto :goto_28

    .line 40
    :cond_27
    move-object v5, p2

    .line 41
    :goto_28
    invoke-virtual {v4, p1, v3, p3, v5}, Landroid/content/pm/PackageManager;->revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 45
    .line 46
    const v4, 0x20003

    .line 47
    .line 48
    .line 49
    const/4 v5, 0x1

    .line 50
    move-object v6, p3

    .line 51
    move-object v2, v3

    .line 52
    move-object v3, p1

    .line 53
    invoke-virtual/range {v1 .. v6}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    .line 54
    .line 55
    .line 56
    move-object v3, v2

    .line 57
    invoke-virtual {p0, p1, v3, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->removeFromPriorityListIfRequired(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 58
    .line 59
    .line 60
    goto :goto_14

    .line 61
    :cond_3c
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    xor-int/lit8 v6, v3, 0x1

    .line 66
    .line 67
    const-string v3, "android.permission.BODY_SENSORS"

    .line 68
    .line 69
    invoke-virtual {p0, p1, v3, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->isAppRequestingPermissionWithOutdatedTargetSdk(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_56

    .line 74
    .line 75
    const-string v3, "android.permission.BODY_SENSORS"

    .line 76
    .line 77
    const/4 v4, 0x1

    .line 78
    move-object v0, p0

    .line 79
    move-object v1, p1

    .line 80
    move-object v5, p2

    .line 81
    move-object v2, p3

    .line 82
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->revokeRuntimePermissionAndUpdateFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;ILjava/lang/String;)Z

    .line 83
    .line 84
    .line 85
    move-result v3

    .line 86
    or-int/2addr v6, v3

    .line 87
    :cond_56
    const-string v3, "android.permission.BODY_SENSORS_BACKGROUND"

    .line 88
    .line 89
    invoke-virtual {p0, p1, v3, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->isAppRequestingPermissionWithOutdatedTargetSdk(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 90
    .line 91
    .line 92
    move-result v3

    .line 93
    if-eqz v3, :cond_6b

    .line 94
    .line 95
    const-string v3, "android.permission.BODY_SENSORS_BACKGROUND"

    .line 96
    .line 97
    const/4 v4, 0x1

    .line 98
    move-object v0, p0

    .line 99
    move-object v1, p1

    .line 100
    move-object v5, p2

    .line 101
    move-object v2, p3

    .line 102
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->revokeRuntimePermissionAndUpdateFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;ILjava/lang/String;)Z

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    or-int/2addr v0, v6

    .line 107
    return v0

    .line 108
    :cond_6b
    return v6
.end method

.method public final revokeRuntimePermissionAndUpdateFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;ILjava/lang/String;)Z
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    invoke-virtual {v0, p3, p1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, -0x1

    .line 8
    if-eq v0, v1, :cond_10

    .line 9
    .line 10
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p3, p2, p5}, Landroid/content/pm/PackageManager;->revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 p5, 0x1

    .line 16
    goto :goto_11

    .line 17
    :cond_10
    const/4 p5, 0x0

    .line 18
    :goto_11
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 19
    .line 20
    const v3, 0x20003

    .line 21
    .line 22
    .line 23
    move-object v2, p1

    .line 24
    move-object v5, p2

    .line 25
    move-object v1, p3

    .line 26
    move v4, p4

    .line 27
    invoke-virtual/range {v0 .. v5}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    .line 28
    .line 29
    .line 30
    return p5
.end method
