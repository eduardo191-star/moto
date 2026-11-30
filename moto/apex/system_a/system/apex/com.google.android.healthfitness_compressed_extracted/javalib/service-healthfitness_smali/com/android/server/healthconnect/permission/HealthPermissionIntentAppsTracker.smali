.class public final Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final HEALTH_PERMISSIONS_USAGE_INTENT:Landroid/content/Intent;


# instance fields
.field public mLock:Ljava/lang/Object;

.field public mPackageManager:Landroid/content/pm/PackageManager;

.field public mUserToHealthPackageNamesMap:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "android.intent.action.VIEW_PERMISSION_USAGE"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "android.intent.category.HEALTH_PERMISSIONS"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 11
    .line 12
    .line 13
    sput-object v0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->HEALTH_PERMISSIONS_USAGE_INTENT:Landroid/content/Intent;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final supportsPermissionUsageIntent(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 5
    .line 6
    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-nez v1, :cond_18

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 13
    .line 14
    new-instance v2, Landroid/util/ArraySet;

    .line 15
    .line 16
    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-interface {v1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    goto :goto_18

    .line 23
    :catchall_16
    move-exception p0

    .line 24
    goto :goto_2f

    .line 25
    :cond_18
    :goto_18
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 26
    .line 27
    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Ljava/util/Set;

    .line 32
    .line 33
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_29

    .line 38
    .line 39
    const/4 p0, 0x1

    .line 40
    monitor-exit v0

    .line 41
    return p0

    .line 42
    :cond_29
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->updateAndGetSupportsPermissionUsageIntent(Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    monitor-exit v0

    .line 47
    return p0

    .line 48
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_16

    .line 49
    throw p0
.end method

.method public final updateAndGetSupportsPermissionUsageIntent(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 5
    .line 6
    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-nez v1, :cond_18

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 13
    .line 14
    new-instance v2, Landroid/util/ArraySet;

    .line 15
    .line 16
    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-interface {v1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    goto :goto_18

    .line 23
    :catchall_16
    move-exception p0

    .line 24
    goto :goto_54

    .line 25
    :cond_18
    :goto_18
    new-instance v1, Landroid/content/Intent;

    .line 26
    .line 27
    const-string v2, "android.intent.action.VIEW_PERMISSION_USAGE"

    .line 28
    .line 29
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    const-string v2, "android.intent.category.HEALTH_PERMISSIONS"

    .line 33
    .line 34
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    .line 39
    .line 40
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 41
    .line 42
    const-wide/32 v3, 0xe0000

    .line 43
    .line 44
    .line 45
    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-virtual {v2, v1, v3, p2}, Landroid/content/pm/PackageManager;->queryIntentActivitiesAsUser(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;Landroid/os/UserHandle;)Ljava/util/List;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 54
    .line 55
    .line 56
    move-result v1
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_16

    .line 57
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 58
    .line 59
    if-eqz v1, :cond_48

    .line 60
    .line 61
    :try_start_3c
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    check-cast p0, Ljava/util/Set;

    .line 66
    .line 67
    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    const/4 p0, 0x0

    .line 71
    monitor-exit v0

    .line 72
    return p0

    .line 73
    :cond_48
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    check-cast p0, Ljava/util/Set;

    .line 78
    .line 79
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    const/4 p0, 0x1

    .line 83
    monitor-exit v0

    .line 84
    return p0

    .line 85
    :goto_54
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_3c .. :try_end_55} :catchall_16

    .line 86
    throw p0
.end method
