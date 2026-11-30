.class public final Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;
.super Landroid/content/ContextWrapper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final APEX_MODULE_PATH:Ljava/lang/String;


# instance fields
.field public mFlags:I

.field public mResourceLoadPackageName:Ljava/lang/String;

.field public mResourcesApkAction:Ljava/lang/String;

.field public mResourcesApkPath:Ljava/lang/String;

.field public mResourcesApkPkgName:Ljava/lang/String;

.field public mResourcesFromApk:Landroid/content/res/Resources;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    const-string v1, "/apex"

    .line 4
    .line 5
    const-string v2, "com.android.healthfitness"

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->APEX_MODULE_PATH:Ljava/lang/String;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final getIconByDrawableName()Landroid/graphics/drawable/Icon;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->initialisePackageNames()V

    .line 6
    .line 7
    .line 8
    :cond_7
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourceLoadPackageName:Ljava/lang/String;

    .line 11
    .line 12
    if-nez v1, :cond_10

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->initialisePackageNames()V

    .line 15
    .line 16
    .line 17
    :cond_10
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourceLoadPackageName:Ljava/lang/String;

    .line 18
    .line 19
    if-nez v0, :cond_15

    .line 20
    .line 21
    goto :goto_2b

    .line 22
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getResources()Landroid/content/res/Resources;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    if-nez p0, :cond_1c

    .line 27
    .line 28
    goto :goto_2b

    .line 29
    :cond_1c
    const-string v2, "drawable"

    .line 30
    .line 31
    const-string v3, "health_connect_logo"

    .line 32
    .line 33
    invoke-virtual {p0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    if-eqz p0, :cond_2b

    .line 38
    .line 39
    invoke-static {v0, p0}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0

    .line 44
    :cond_2b
    :goto_2b
    const/4 p0, 0x0

    .line 45
    return-object p0
.end method

.method public final getResources()Landroid/content/res/Resources;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesFromApk:Landroid/content/res/Resources;

    .line 2
    .line 3
    if-nez v0, :cond_3b

    .line 4
    .line 5
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 6
    .line 7
    if-nez v0, :cond_b

    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->initialisePackageNames()V

    .line 10
    .line 11
    .line 12
    :cond_b
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 13
    .line 14
    const-string v1, "HealthConnectResContext"

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    if-nez v0, :cond_13

    .line 18
    .line 19
    goto :goto_1f

    .line 20
    :cond_13
    const/4 v3, 0x0

    .line 21
    :try_start_14
    invoke-virtual {p0, v0, v3}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    .line 22
    .line 23
    .line 24
    move-result-object v2
    :try_end_18
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_14 .. :try_end_18} :catch_19

    .line 25
    goto :goto_1f

    .line 26
    :catch_19
    move-exception v0

    .line 27
    const-string v3, "Failed to load resources"

    .line 28
    .line 29
    invoke-static {v1, v3, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 30
    .line 31
    .line 32
    :goto_1f
    if-eqz v2, :cond_28

    .line 33
    .line 34
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iput-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesFromApk:Landroid/content/res/Resources;

    .line 39
    .line 40
    goto :goto_3b

    .line 41
    :cond_28
    new-instance v0, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v2, "No resources context available for package "

    .line 44
    .line 45
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 49
    .line 50
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    :cond_3b
    :goto_3b
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesFromApk:Landroid/content/res/Resources;

    .line 61
    .line 62
    return-object p0
.end method

.method public final getStringByName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->initialisePackageNames()V

    .line 6
    .line 7
    .line 8
    :cond_7
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourceLoadPackageName:Ljava/lang/String;

    .line 11
    .line 12
    if-nez v1, :cond_10

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->initialisePackageNames()V

    .line 15
    .line 16
    .line 17
    :cond_10
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourceLoadPackageName:Ljava/lang/String;

    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    if-nez v0, :cond_16

    .line 21
    .line 22
    goto :goto_2a

    .line 23
    :cond_16
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getResources()Landroid/content/res/Resources;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    if-nez v0, :cond_24

    .line 28
    .line 29
    const-string p1, "HealthConnectResContext"

    .line 30
    .line 31
    const-string v0, "Health Connect resource is null"

    .line 32
    .line 33
    invoke-static {p1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    goto :goto_2a

    .line 37
    :cond_24
    const-string v2, "string"

    .line 38
    .line 39
    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    :goto_2a
    if-nez v2, :cond_2e

    .line 44
    .line 45
    const/4 p0, 0x0

    .line 46
    return-object p0

    .line 47
    :cond_2e
    invoke-virtual {p0, v2}, Landroid/content/ContextWrapper;->getString(I)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    return-object p0
.end method

.method public final getStringByNameOrThrow(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const-string v0, "Cannot find string with name "

    .line 11
    .line 12
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    const-string v1, "HealthConnectResContext"

    .line 23
    .line 24
    invoke-static {v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const/4 p0, 0x0

    .line 35
    return-object p0
.end method

.method public final initialisePackageNames()V
    .registers 7

    .line 1
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Landroid/content/Intent;

    .line 6
    .line 7
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkAction:Ljava/lang/String;

    .line 8
    .line 9
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget v2, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mFlags:I

    .line 13
    .line 14
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    const-string v2, "HealthConnectResContext"

    .line 23
    .line 24
    if-eqz v1, :cond_1e

    .line 25
    .line 26
    const-string v1, "Cannot find any system apps handling action android.health.connect.action.HEALTH_HOME_SETTINGS"

    .line 27
    .line 28
    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    :cond_1e
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 32
    .line 33
    .line 34
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    const/4 v3, 0x0

    .line 43
    if-eqz v1, :cond_43

    .line 44
    .line 45
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 50
    .line 51
    iget-object v4, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPath:Ljava/lang/String;

    .line 52
    .line 53
    if-eqz v4, :cond_25

    .line 54
    .line 55
    iget-object v5, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 56
    .line 57
    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 58
    .line 59
    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 60
    .line 61
    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-eqz v4, :cond_25

    .line 66
    .line 67
    goto :goto_44

    .line 68
    :cond_43
    move-object v1, v3

    .line 69
    :goto_44
    if-nez v1, :cond_51

    .line 70
    .line 71
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 72
    .line 73
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 74
    .line 75
    .line 76
    const-string v1, "Attempted to fetch resources before Health Connect resources APK is loaded!"

    .line 77
    .line 78
    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    .line 80
    .line 81
    goto :goto_52

    .line 82
    :cond_51
    move-object v3, v1

    .line 83
    :goto_52
    if-eqz v3, :cond_6c

    .line 84
    .line 85
    iget-object v0, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 86
    .line 87
    iget-object v1, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 88
    .line 89
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 90
    .line 91
    iput-object v1, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPkgName:Ljava/lang/String;

    .line 92
    .line 93
    invoke-virtual {v0}, Landroid/content/pm/ActivityInfo;->getIconResource()I

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->getResources()Landroid/content/res/Resources;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    if-eqz v1, :cond_6c

    .line 102
    .line 103
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    iput-object v0, p0, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourceLoadPackageName:Ljava/lang/String;

    .line 108
    .line 109
    :cond_6c
    return-void
.end method
