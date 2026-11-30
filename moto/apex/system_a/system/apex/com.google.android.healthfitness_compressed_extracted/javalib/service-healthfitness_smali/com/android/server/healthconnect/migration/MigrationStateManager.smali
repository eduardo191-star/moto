.class public final Lcom/android/server/healthconnect/migration/MigrationStateManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mLock:Ljava/lang/Object;

.field public mMigrationBroadcastScheduler:Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

.field public mMigrationUtils:Lcom/android/server/healthconnect/migration/MigrationUtils;

.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public mStateChangedListeners:Ljava/util/Set;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mUserHandle:Landroid/os/UserHandle;


# direct methods
.method public static doesMigratorHandleInfoIntent(Landroid/content/Context;)Z
    .registers 4

    .line 1
    invoke-static {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getDataMigratorPackageName(Landroid/content/Context;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Landroid/content/Intent;

    .line 6
    .line 7
    const-string v2, "android.health.connect.action.SHOW_MIGRATION_INFO"

    .line 8
    .line 9
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-wide/32 v1, 0x20000

    .line 21
    .line 22
    .line 23
    invoke-static {v1, v2}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    xor-int/lit8 p0, p0, 0x1

    .line 36
    .line 37
    return p0
.end method

.method public static existsMigrationAwarePackage(Landroid/content/Context;)Z
    .registers 3

    .line 1
    invoke-static {p0}, Lcom/android/server/healthconnect/migration/MigrationUtils;->filterPermissions(Landroid/content/Context;)Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const v1, 0x20200

    .line 6
    .line 7
    .line 8
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/migration/MigrationUtils;->filterIntent(Landroid/content/Context;Ljava/util/List;I)Ljava/util/List;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-static {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getDataMigratorPackageName(Landroid/content/Context;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    new-instance v1, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda4;

    .line 21
    .line 22
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p0, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    .line 26
    .line 27
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 28
    .line 29
    .line 30
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    if-eqz p0, :cond_2d

    .line 43
    .line 44
    const/4 p0, 0x1

    .line 45
    return p0

    .line 46
    :cond_2d
    const/4 p0, 0x0

    .line 47
    return p0
.end method

.method public static getDataMigratorPackageName(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "android:string/config_healthConnectMigratorPackageName"

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-virtual {v0, v1, v2, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public static hasMatchingSignatures(Ljava/util/List;[Ljava/lang/String;)Z
    .registers 3

    .line 1
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda3;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda3;

    .line 23
    .line 24
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-static {p0, p1}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    xor-int/lit8 p0, p0, 0x1

    .line 40
    .line 41
    return p0
.end method


# virtual methods
.method public final existsMigratorPackage(Landroid/content/Context;)Z
    .registers 6

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/high16 v1, 0x8000000

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    const-string v2, "android:array/config_healthConnectMigrationKnownSigners"

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    invoke-virtual {v1, v2, v3, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    :cond_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_39

    .line 39
    .line 40
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 45
    .line 46
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getPackageSignatures(Landroid/content/pm/PackageInfo;)Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-static {v1, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->hasMatchingSignatures(Ljava/util/List;[Ljava/lang/String;)Z

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    if-eqz v1, :cond_21

    .line 55
    .line 56
    const/4 p0, 0x1

    .line 57
    return p0

    .line 58
    :cond_39
    const/4 p0, 0x0

    .line 59
    return p0
.end method

.method public final getAllowedStateTimeout()Ljava/lang/String;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    const-string v0, "allowed_state_start_time"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-eqz p0, :cond_1d

    .line 10
    .line 11
    invoke-static {p0}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    sget-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->NON_IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 18
    .line 19
    .line 20
    move-result-wide v0

    .line 21
    invoke-virtual {p0, v0, v1}, Ljava/time/Instant;->plusMillis(J)Ljava/time/Instant;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0

    .line 30
    :cond_1d
    const/4 p0, 0x0

    .line 31
    return-object p0
.end method

.method public final getMigrationStartsCount()I
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 5
    .line 6
    const-string v1, "migration_starts_count"

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string v1, "0"

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Ljava/lang/String;

    .line 23
    .line 24
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    monitor-exit v0

    .line 29
    return p0

    .line 30
    :catchall_1d
    move-exception p0

    .line 31
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1d

    .line 32
    throw p0
.end method

.method public final getMigrationState()I
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    const-string v0, "migration_state"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-nez p0, :cond_c

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return p0

    .line 13
    :cond_c
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method

.method public final getPackageSignatures(Landroid/content/pm/PackageInfo;)Ljava/util/List;
    .registers 3

    .line 1
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p0, v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 17
    .line 18
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 19
    .line 20
    .line 21
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    new-instance p1, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda2;

    .line 26
    .line 27
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public final onPackageInstalledOrChangedGuarded(Landroid/content/Context;Ljava/lang/String;)V
    .registers 11

    .line 1
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getDataMigratorPackageName(Landroid/content/Context;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_c

    .line 10
    .line 11
    goto/16 :goto_9d

    .line 12
    .line 13
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v1, 0x4

    .line 18
    const-string v2, "MigrationStateManager"

    .line 19
    .line 20
    const/4 v3, 0x0

    .line 21
    const/4 v4, 0x1

    .line 22
    if-eqz v0, :cond_19

    .line 23
    .line 24
    if-ne v0, v4, :cond_44

    .line 25
    .line 26
    :cond_19
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationUtils;->filterPermissions(Landroid/content/Context;)Ljava/util/List;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    const v6, 0x20200

    .line 31
    .line 32
    .line 33
    invoke-static {p1, v5, v6}, Lcom/android/server/healthconnect/migration/MigrationUtils;->filterIntent(Landroid/content/Context;Ljava/util/List;I)Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object v5

    .line 37
    check-cast v5, Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 40
    .line 41
    .line 42
    move-result v6

    .line 43
    if-nez v6, :cond_32

    .line 44
    .line 45
    const-string v5, "There are no migration aware apps"

    .line 46
    .line 47
    invoke-static {v2, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    goto :goto_3d

    .line 51
    :cond_32
    if-ne v6, v4, :cond_3d

    .line 52
    .line 53
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v5

    .line 57
    invoke-static {v5, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    goto :goto_3e

    .line 62
    :cond_3d
    :goto_3d
    move v5, v3

    .line 63
    :goto_3e
    if-eqz v5, :cond_44

    .line 64
    .line 65
    invoke-virtual {p0, p1, v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :cond_44
    if-nez v0, :cond_83

    .line 70
    .line 71
    :try_start_46
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    const/high16 v6, 0x8000000

    .line 76
    .line 77
    invoke-virtual {v5, p2, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    invoke-virtual {p0, v5}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getPackageSignatures(Landroid/content/pm/PackageInfo;)Ljava/util/List;

    .line 82
    .line 83
    .line 84
    move-result-object v2
    :try_end_54
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_46 .. :try_end_54} :catch_73

    .line 85
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 86
    .line 87
    .line 88
    move-result v5

    .line 89
    if-eqz v5, :cond_5b

    .line 90
    .line 91
    goto :goto_78

    .line 92
    :cond_5b
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 97
    .line 98
    .line 99
    move-result-object v5

    .line 100
    const-string v6, "android:array/config_healthConnectMigrationKnownSigners"

    .line 101
    .line 102
    const/4 v7, 0x0

    .line 103
    invoke-virtual {v5, v6, v7, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    .line 105
    .line 106
    move-result v5

    .line 107
    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v3

    .line 111
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->hasMatchingSignatures(Ljava/util/List;[Ljava/lang/String;)Z

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    goto :goto_78

    .line 116
    :catch_73
    const-string v5, "Could not get package signatures. Package not found"

    .line 117
    .line 118
    invoke-static {v2, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    .line 120
    .line 121
    :goto_78
    if-eqz v3, :cond_83

    .line 122
    .line 123
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/migration/MigrationUtils;->isPackageStub(Landroid/content/Context;Ljava/lang/String;)Z

    .line 124
    .line 125
    .line 126
    move-result p2

    .line 127
    if-nez p2, :cond_83

    .line 128
    .line 129
    invoke-virtual {p0, p1, v4}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 130
    .line 131
    .line 132
    :cond_83
    if-ne v0, v1, :cond_9d

    .line 133
    .line 134
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mStateChangedListeners:Ljava/util/Set;

    .line 135
    .line 136
    check-cast p0, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 137
    .line 138
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    :goto_8d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 143
    .line 144
    .line 145
    move-result p1

    .line 146
    if-eqz p1, :cond_9d

    .line 147
    .line 148
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    check-cast p1, Lcom/android/server/healthconnect/migration/MigrationStateManager$StateChangedListener;

    .line 153
    .line 154
    invoke-interface {p1, v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager$StateChangedListener;->onChanged(I)V

    .line 155
    .line 156
    .line 157
    goto :goto_8d

    .line 158
    :cond_9d
    :goto_9d
    return-void
.end method

.method public final reconcileStateChangeJob(Landroid/content/Context;)V
    .registers 6

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-string v1, "migration_completion_job"

    .line 6
    .line 7
    if-eqz v0, :cond_4e

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    if-eq v0, v2, :cond_4e

    .line 11
    .line 12
    const/4 v2, 0x2

    .line 13
    const/4 v3, 0x4

    .line 14
    if-eq v0, v2, :cond_2a

    .line 15
    .line 16
    const/4 v2, 0x3

    .line 17
    if-eq v0, v2, :cond_1c

    .line 18
    .line 19
    if-eq v0, v3, :cond_4e

    .line 20
    .line 21
    const/4 p0, 0x5

    .line 22
    if-eq v0, p0, :cond_18

    .line 23
    .line 24
    goto :goto_59

    .line 25
    :cond_18
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->cancelAllJobs(Landroid/content/Context;)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_1c
    const-string v0, "migration_pause_job"

    .line 30
    .line 31
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->existsAStateChangeJob(Landroid/content/Context;Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-nez v0, :cond_59

    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 38
    .line 39
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->scheduleMigrationPauseJob(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_2a
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 44
    .line 45
    const-string v2, "min_data_migration_sdk_extension_version"

    .line 46
    .line 47
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    const/16 v2, 0x22

    .line 56
    .line 57
    invoke-static {v2}, Landroid/os/ext/SdkExtensions;->getExtensionVersion(I)I

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    if-gt v0, v2, :cond_42

    .line 62
    .line 63
    invoke-virtual {p0, p1, v3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :cond_42
    invoke-static {p1, v1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->existsAStateChangeJob(Landroid/content/Context;Ljava/lang/String;)Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-nez v0, :cond_59

    .line 72
    .line 73
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 74
    .line 75
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->scheduleMigrationCompletionJob(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :cond_4e
    invoke-static {p1, v1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->existsAStateChangeJob(Landroid/content/Context;Ljava/lang/String;)Z

    .line 80
    .line 81
    .line 82
    move-result v0

    .line 83
    if-nez v0, :cond_59

    .line 84
    .line 85
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 86
    .line 87
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->scheduleMigrationCompletionJob(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 88
    .line 89
    .line 90
    :cond_59
    :goto_59
    return-void
.end method

.method public final resetMigrationStateIfNeeded(Landroid/content/Context;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    const-string v1, "have_reset_migration_state"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-nez v2, :cond_3b

    .line 14
    .line 15
    const-string v2, "current_state_start_time"

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    if-eqz v2, :cond_3b

    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    const/4 v4, 0x5

    .line 28
    if-ne v3, v4, :cond_3b

    .line 29
    .line 30
    invoke-static {v2}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    sget-object v3, Ljava/time/ZoneOffset;->MIN:Ljava/time/ZoneOffset;

    .line 35
    .line 36
    invoke-static {v2, v3}, Ljava/time/LocalDate;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDate;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    sget-object v3, Lcom/android/server/healthconnect/migration/MigrationConstants;->PREMATURE_MIGRATION_TIMEOUT_DATE:Ljava/time/LocalDate;

    .line 41
    .line 42
    invoke-virtual {v2, v3}, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eqz v2, :cond_3b

    .line 47
    .line 48
    const/4 v2, 0x0

    .line 49
    invoke-virtual {p0, p1, v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 50
    .line 51
    .line 52
    const/4 p0, 0x1

    .line 53
    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {v0, v1, p0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    :cond_3b
    return-void
.end method

.method public final switchToSetupForUser(Landroid/content/Context;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->resetMigrationStateIfNeeded(Landroid/content/Context;)V

    .line 5
    .line 6
    .line 7
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->cancelAllJobs(Landroid/content/Context;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const/4 v2, 0x4

    .line 15
    const/4 v3, 0x1

    .line 16
    if-ne v1, v3, :cond_1b

    .line 17
    .line 18
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->existsMigrationAwarePackage(Landroid/content/Context;)Z

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    if-eqz v4, :cond_1b

    .line 23
    .line 24
    invoke-virtual {p0, p1, v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 25
    .line 26
    .line 27
    goto :goto_51

    .line 28
    :cond_1b
    if-nez v1, :cond_3b

    .line 29
    .line 30
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->existsMigrationAwarePackage(Landroid/content/Context;)Z

    .line 31
    .line 32
    .line 33
    move-result v4

    .line 34
    if-eqz v4, :cond_27

    .line 35
    .line 36
    invoke-virtual {p0, p1, v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 37
    .line 38
    .line 39
    goto :goto_51

    .line 40
    :cond_27
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->existsMigratorPackage(Landroid/content/Context;)Z

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    if-eqz v2, :cond_3b

    .line 45
    .line 46
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getDataMigratorPackageName(Landroid/content/Context;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-static {p1, v2}, Lcom/android/server/healthconnect/migration/MigrationUtils;->isPackageStub(Landroid/content/Context;Ljava/lang/String;)Z

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    if-nez v2, :cond_3b

    .line 55
    .line 56
    invoke-virtual {p0, p1, v3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 57
    .line 58
    .line 59
    goto :goto_51

    .line 60
    :cond_3b
    if-eqz v1, :cond_51

    .line 61
    .line 62
    const/4 v2, 0x5

    .line 63
    if-eq v1, v2, :cond_51

    .line 64
    .line 65
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->existsMigrationAwarePackage(Landroid/content/Context;)Z

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    if-eqz v1, :cond_47

    .line 70
    .line 71
    goto :goto_51

    .line 72
    :cond_47
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->existsMigratorPackage(Landroid/content/Context;)Z

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    if-eqz v1, :cond_4e

    .line 77
    .line 78
    goto :goto_51

    .line 79
    :cond_4e
    invoke-virtual {p0, p1, v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 80
    .line 81
    .line 82
    :cond_51
    :goto_51
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->reconcileStateChangeJob(Landroid/content/Context;)V

    .line 83
    .line 84
    .line 85
    monitor-exit v0

    .line 86
    return-void

    .line 87
    :catchall_56
    move-exception p0

    .line 88
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_3 .. :try_end_58} :catchall_56

    .line 89
    throw p0
.end method

.method public final throwIfMigrationIsComplete()V
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/4 v0, 0x5

    .line 6
    if-eq p0, v0, :cond_8

    .line 7
    .line 8
    return-void

    .line 9
    :cond_8
    new-instance p0, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;

    .line 10
    .line 11
    const-string v0, "Migration already marked complete."

    .line 12
    .line 13
    invoke-direct {p0, v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    throw p0
.end method

.method public final updateMigrationState(Landroid/content/Context;I)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x0

    .line 5
    :try_start_4
    invoke-virtual {p0, p1, p2, v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStateGuarded(Landroid/content/Context;IZ)V

    .line 6
    .line 7
    .line 8
    monitor-exit v0

    .line 9
    return-void

    .line 10
    :catchall_9
    move-exception p0

    .line 11
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_9

    .line 12
    throw p0
.end method

.method public final updateMigrationStateGuarded(Landroid/content/Context;IZ)V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-ne p2, v1, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    if-eqz p2, :cond_92

    .line 11
    .line 12
    const/4 v1, 0x1

    .line 13
    if-eq p2, v1, :cond_92

    .line 14
    .line 15
    const/4 v2, 0x2

    .line 16
    if-eq p2, v2, :cond_92

    .line 17
    .line 18
    const-string v2, "0"

    .line 19
    .line 20
    const-string v3, "migration_starts_count"

    .line 21
    .line 22
    const/4 v4, 0x3

    .line 23
    if-eq p2, v4, :cond_6c

    .line 24
    .line 25
    const/4 v1, 0x4

    .line 26
    const/4 v4, 0x5

    .line 27
    if-eq p2, v1, :cond_2b

    .line 28
    .line 29
    if-ne p2, v4, :cond_25

    .line 30
    .line 31
    invoke-virtual {p0, p1, v4, p3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStatePreference(Landroid/content/Context;IZ)V

    .line 32
    .line 33
    .line 34
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->cancelAllJobs(Landroid/content/Context;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_25
    const-string p0, "Cannot updated migration state. Unknown state: "

    .line 39
    .line 40
    invoke-static {p0, p2}, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :cond_2b
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getAllowedStateTimeout()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    if-eqz p2, :cond_47

    .line 49
    .line 50
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    invoke-static {p2}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    invoke-virtual {v5, p2}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 59
    .line 60
    .line 61
    move-result p2

    .line 62
    if-eqz p2, :cond_47

    .line 63
    .line 64
    const-string p2, "MigrationStateManager"

    .line 65
    .line 66
    const-string p3, "Allowed state period has timed out."

    .line 67
    .line 68
    invoke-static {p2, p3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    goto :goto_5c

    .line 72
    :cond_47
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    invoke-virtual {p2, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object p2

    .line 84
    check-cast p2, Ljava/lang/String;

    .line 85
    .line 86
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 87
    .line 88
    .line 89
    move-result p2

    .line 90
    const/4 v0, 0x6

    .line 91
    if-lt p2, v0, :cond_60

    .line 92
    .line 93
    :goto_5c
    invoke-virtual {p0, p1, v4}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 94
    .line 95
    .line 96
    return-void

    .line 97
    :cond_60
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->cancelAllJobs(Landroid/content/Context;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0, p1, v1, p3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStatePreference(Landroid/content/Context;IZ)V

    .line 101
    .line 102
    .line 103
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 104
    .line 105
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->scheduleMigrationCompletionJob(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :cond_6c
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->cancelAllJobs(Landroid/content/Context;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {p0, p1, v4, p3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStatePreference(Landroid/content/Context;IZ)V

    .line 113
    .line 114
    .line 115
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 116
    .line 117
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->scheduleMigrationPauseJob(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    invoke-virtual {p0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    check-cast p0, Ljava/lang/String;

    .line 133
    .line 134
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 135
    .line 136
    .line 137
    move-result p0

    .line 138
    add-int/2addr p0, v1

    .line 139
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    invoke-virtual {v0, v3, p0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    return-void

    .line 147
    :cond_92
    invoke-static {p1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->cancelAllJobs(Landroid/content/Context;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStatePreference(Landroid/content/Context;IZ)V

    .line 151
    .line 152
    .line 153
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 154
    .line 155
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->scheduleMigrationCompletionJob(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 156
    .line 157
    .line 158
    return-void
.end method

.method public final updateMigrationStatePreference(Landroid/content/Context;IZ)V
    .registers 10

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-instance v1, Ljava/util/HashMap;

    .line 6
    .line 7
    const-string v2, "migration_state"

    .line 8
    .line 9
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    const-string v4, "current_state_start_time"

    .line 14
    .line 15
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 16
    .line 17
    .line 18
    move-result-object v5

    .line 19
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v5

    .line 23
    invoke-static {v2, v3, v4, v5}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 28
    .line 29
    .line 30
    const/4 v2, 0x3

    .line 31
    if-ne p2, v2, :cond_2a

    .line 32
    .line 33
    const-string v2, "in_progress_timeout_reached_key"

    .line 34
    .line 35
    const/4 v3, 0x0

    .line 36
    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    :cond_2a
    const/4 v2, 0x1

    .line 44
    const/4 v3, 0x4

    .line 45
    if-ne p2, v3, :cond_39

    .line 46
    .line 47
    if-eqz p3, :cond_39

    .line 48
    .line 49
    const-string v4, "in_progress_timeout_reached_key"

    .line 50
    .line 51
    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    :cond_39
    const/4 v4, 0x5

    .line 59
    if-ne p2, v4, :cond_49

    .line 60
    .line 61
    if-nez v0, :cond_49

    .line 62
    .line 63
    if-eqz p3, :cond_49

    .line 64
    .line 65
    const-string p3, "idle_timeout_reached_key"

    .line 66
    .line 67
    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-virtual {v1, p3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    :cond_49
    if-ne p2, v3, :cond_5e

    .line 75
    .line 76
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getAllowedStateTimeout()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p3

    .line 80
    if-nez p3, :cond_5e

    .line 81
    .line 82
    const-string p3, "allowed_state_start_time"

    .line 83
    .line 84
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    invoke-virtual {v1, p3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    :cond_5e
    iget-object p3, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 96
    .line 97
    monitor-enter p3

    .line 98
    :try_start_61
    new-instance v0, Ljava/util/ArrayList;

    .line 99
    .line 100
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 101
    .line 102
    .line 103
    new-instance v3, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper$$ExternalSyntheticLambda0;

    .line 104
    .line 105
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 106
    .line 107
    .line 108
    iput-object p3, v3, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 109
    .line 110
    iput-object v0, v3, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 111
    .line 112
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 116
    .line 117
    .line 118
    iget-object v3, p3, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 119
    .line 120
    invoke-virtual {v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_7e
    .catchall {:try_start_61 .. :try_end_7e} :catchall_c9

    .line 125
    .line 126
    .line 127
    :try_start_7e
    new-instance v5, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;

    .line 128
    .line 129
    invoke-direct {v5, v2}, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 130
    .line 131
    .line 132
    iput-object v3, v5, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 133
    .line 134
    iput-object v4, v5, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 135
    .line 136
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_90
    .catchall {:try_start_7e .. :try_end_90} :catchall_cb

    .line 143
    .line 144
    .line 145
    :try_start_90
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 146
    .line 147
    .line 148
    iget-object v0, p3, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mPreferences:Ljava/util/concurrent/ConcurrentHashMap;

    .line 149
    .line 150
    if-nez v0, :cond_9b

    .line 151
    .line 152
    invoke-virtual {p3}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->populatePreferences()Ljava/util/concurrent/ConcurrentHashMap;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    :cond_9b
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    :try_end_9e
    .catchall {:try_start_90 .. :try_end_9e} :catchall_c9

    .line 157
    .line 158
    .line 159
    monitor-exit p3

    .line 160
    iget-object p3, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 161
    .line 162
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$1;

    .line 163
    .line 164
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 165
    .line 166
    .line 167
    iput-object p0, v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$1;->this$0:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 168
    .line 169
    iput-object p1, v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$1;->val$context:Landroid/content/Context;

    .line 170
    .line 171
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 172
    .line 173
    .line 174
    invoke-virtual {p3, v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 175
    .line 176
    .line 177
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mStateChangedListeners:Ljava/util/Set;

    .line 178
    .line 179
    check-cast p0, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 180
    .line 181
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 182
    .line 183
    .line 184
    move-result-object p0

    .line 185
    :goto_b8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 186
    .line 187
    .line 188
    move-result p1

    .line 189
    if-eqz p1, :cond_c8

    .line 190
    .line 191
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object p1

    .line 195
    check-cast p1, Lcom/android/server/healthconnect/migration/MigrationStateManager$StateChangedListener;

    .line 196
    .line 197
    invoke-interface {p1, p2}, Lcom/android/server/healthconnect/migration/MigrationStateManager$StateChangedListener;->onChanged(I)V

    .line 198
    .line 199
    .line 200
    goto :goto_b8

    .line 201
    :cond_c8
    return-void

    .line 202
    :catchall_c9
    move-exception p0

    .line 203
    goto :goto_d0

    .line 204
    :catchall_cb
    move-exception p0

    .line 205
    :try_start_cc
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 206
    .line 207
    .line 208
    throw p0

    .line 209
    :goto_d0
    monitor-exit p3
    :try_end_d1
    .catchall {:try_start_cc .. :try_end_d1} :catchall_c9

    .line 210
    throw p0
.end method

.method public final validateWriteMigrationData()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->throwIfMigrationIsComplete()V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    const/4 v1, 0x3

    .line 12
    if-ne p0, v1, :cond_11

    .line 13
    .line 14
    monitor-exit v0

    .line 15
    return-void

    .line 16
    :catchall_f
    move-exception p0

    .line 17
    goto :goto_19

    .line 18
    :cond_11
    new-instance p0, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;

    .line 19
    .line 20
    const-string v1, "Migration is not started."

    .line 21
    .line 22
    invoke-direct {p0, v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p0

    .line 26
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_f

    .line 27
    throw p0
.end method
