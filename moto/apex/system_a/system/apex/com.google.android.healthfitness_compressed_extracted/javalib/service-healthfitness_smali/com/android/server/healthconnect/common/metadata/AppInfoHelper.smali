.class public final Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final UNIQUE_COLUMN_INFO:Ljava/util/List;


# instance fields
.field public volatile mAppInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

.field public mDeviceDataSourceHelper:Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public volatile mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

.field public mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Landroid/util/Pair;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const-string v2, "package_name"

    .line 9
    .line 10
    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 18
    .line 19
    return-void
.end method

.method public static encodeBitmap(Landroid/graphics/Bitmap;)[B
    .registers 4

    .line 1
    if-nez p0, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_4
    :try_start_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_9} :catch_22

    .line 8
    .line 9
    .line 10
    :try_start_9
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 11
    .line 12
    const/16 v2, 0x64

    .line 13
    .line 14
    invoke-virtual {p0, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 18
    .line 19
    .line 20
    move-result-object p0
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_18

    .line 21
    :try_start_14
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_17} :catch_22

    .line 22
    .line 23
    .line 24
    return-object p0

    .line 25
    :catchall_18
    move-exception p0

    .line 26
    :try_start_19
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    .line 27
    .line 28
    .line 29
    goto :goto_21

    .line 30
    :catchall_1d
    move-exception v0

    .line 31
    :try_start_1e
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 32
    .line 33
    .line 34
    :goto_21
    throw p0
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_22} :catch_22

    .line 35
    :catch_22
    move-exception p0

    .line 36
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 37
    .line 38
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 39
    .line 40
    .line 41
    throw v0
.end method

.method public static getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 6

    .line 1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 10
    .line 11
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    new-instance v1, Landroid/graphics/Canvas;

    .line 16
    .line 17
    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    const/4 v4, 0x0

    .line 29
    invoke-virtual {p0, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 33
    .line 34
    .line 35
    return-object v0
.end method

.method public static getContentValues(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)Landroid/content/ContentValues;
    .registers 4

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "package_name"

    .line 7
    .line 8
    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string p0, "app_name"

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, p0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string p0, "app_icon"

    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getIcon()[B

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0, p0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    if-eqz p0, :cond_40

    .line 34
    .line 35
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    new-instance v1, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper$$ExternalSyntheticLambda0;

    .line 44
    .line 45
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 46
    .line 47
    .line 48
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    const-string v1, ","

    .line 53
    .line 54
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    check-cast p0, Ljava/lang/String;

    .line 63
    .line 64
    goto :goto_41

    .line 65
    :cond_40
    const/4 p0, 0x0

    .line 66
    :goto_41
    const-string v1, "record_types_used"

    .line 67
    .line 68
    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-eqz p0, :cond_55

    .line 76
    .line 77
    const-string p0, "device_info_id"

    .line 78
    .line 79
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getDeviceInfoId()Ljava/lang/Long;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 84
    .line 85
    .line 86
    :cond_55
    return-object v0
.end method


# virtual methods
.method public final addAppInfoIfNoAppInfoEntryExists(Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_39

    .line 10
    .line 11
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 12
    .line 13
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    :try_start_10
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-static {v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-static {v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->encodeBitmap(Landroid/graphics/Bitmap;)[B

    .line 26
    .line 27
    .line 28
    move-result-object v0
    :try_end_1c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_10 .. :try_end_1c} :catch_1e

    .line 29
    :goto_1c
    move-object v6, v0

    .line 30
    goto :goto_2b

    .line 31
    :catch_1e
    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-static {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-static {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->encodeBitmap(Landroid/graphics/Bitmap;)[B

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    goto :goto_1c

    .line 44
    :goto_2b
    new-instance v1, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 45
    .line 46
    const/4 v7, 0x0

    .line 47
    const/4 v8, 0x0

    .line 48
    const-wide/16 v2, -0x1

    .line 49
    .line 50
    move-object v4, p1

    .line 51
    move-object v5, p2

    .line 52
    invoke-direct/range {v1 .. v8}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, v4, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertIfNotPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 56
    .line 57
    .line 58
    :cond_39
    return-void
.end method

.method public final declared-synchronized clearCache()V
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_2
    iput-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mAppInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    iput-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_8

    .line 6
    .line 7
    monitor-exit p0

    .line 8
    return-void

    .line 9
    :catchall_8
    move-exception v0

    .line 10
    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    .line 11
    throw v0
.end method

.method public final declared-synchronized clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-super {p0, p1}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V

    .line 3
    .line 4
    .line 5
    const-string p1, "HealthConnectAppInfoHelper"

    .line 6
    .line 7
    const-string v0, "Data cleared"

    .line 8
    .line 9
    invoke-static {p1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 10
    .line 11
    .line 12
    monitor-exit p0

    .line 13
    return-void

    .line 14
    :catchall_d
    move-exception p1

    .line 15
    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    .line 16
    throw p1
.end method

.method public final getAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-wide/16 v1, 0x0

    .line 8
    .line 9
    invoke-static {v1, v2}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const-string v2, "android"

    .line 18
    .line 19
    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-eqz v2, :cond_24

    .line 24
    .line 25
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mDeviceDataSourceHelper:Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

    .line 26
    .line 27
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 28
    .line 29
    invoke-virtual {v2, p0}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->getCurrentDevice(Landroid/content/Context;)Lcom/android/server/healthconnect/device/DeviceDataSource;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    iget-object p0, p0, Lcom/android/server/healthconnect/device/DeviceDataSource;->mDisplayName:Ljava/lang/String;

    .line 34
    .line 35
    :goto_22
    move-object v6, p0

    .line 36
    goto :goto_2d

    .line 37
    :cond_24
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    goto :goto_22

    .line 46
    :goto_2d
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-static {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    new-instance v2, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 55
    .line 56
    invoke-static {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->encodeBitmap(Landroid/graphics/Bitmap;)[B

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    const/4 v8, 0x0

    .line 61
    const/4 v9, 0x0

    .line 62
    const-wide/16 v3, -0x1

    .line 63
    .line 64
    move-object v5, p1

    .line 65
    invoke-direct/range {v2 .. v9}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 66
    .line 67
    .line 68
    return-object v2
.end method

.method public final getAppInfoId(Ljava/lang/String;)J
    .registers 5

    .line 1
    const-wide/16 v0, -0x1

    .line 2
    .line 3
    if-nez p1, :cond_5

    .line 4
    .line 5
    return-wide v0

    .line 6
    :cond_5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-interface {p0, p1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 16
    .line 17
    if-nez p0, :cond_13

    .line 18
    .line 19
    return-wide v0

    .line 20
    :cond_13
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 21
    .line 22
    .line 23
    move-result-wide p0

    .line 24
    return-wide p0
.end method

.method public final getAppInfoIds(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 1
    if-eqz p1, :cond_23

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    goto :goto_23

    .line 10
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 17
    .line 18
    .line 19
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;-><init>(I)V

    .line 23
    .line 24
    .line 25
    iput-object p0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 26
    .line 27
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    .line 28
    .line 29
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 30
    .line 31
    .line 32
    invoke-interface {p1, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 33
    .line 34
    .line 35
    return-object v0

    .line 36
    :cond_23
    :goto_23
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 37
    .line 38
    return-object p0
.end method

.method public final getAppInfoMap()Ljava/util/Map;
    .registers 2

    .line 16
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap(Ljava/util/Optional;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final getAppInfoMap(Ljava/util/Optional;)Ljava/util/Map;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mAppInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->populateAppInfoMap(Ljava/util/Optional;)V

    .line 6
    .line 7
    .line 8
    :cond_7
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mAppInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    check-cast p0, Ljava/util/Map;

    .line 14
    .line 15
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "application_info_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getOrInsertAppInfoId(Ljava/lang/String;)J
    .registers 4

    .line 1
    :try_start_0
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap(Ljava/util/Optional;)Ljava/util/Map;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 14
    .line 15
    if-nez v1, :cond_17

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {p0, v0, p1, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertIfNotPresent(Ljava/util/Optional;Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 22
    .line 23
    .line 24
    :cond_17
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 25
    .line 26
    .line 27
    move-result-wide p0
    :try_end_1b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_1b} :catch_1c

    .line 28
    return-wide p0

    .line 29
    :catch_1c
    move-exception p0

    .line 30
    const-string p1, "HealthConnectAppInfoHelper"

    .line 31
    .line 32
    const-string v0, "Could not find package info for package"

    .line 33
    .line 34
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    .line 36
    .line 37
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 38
    .line 39
    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 40
    .line 41
    .line 42
    throw p1
.end method

.method public final getPackageName(J)Ljava/lang/String;
    .registers 5

    .line 1
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 6
    .line 7
    if-nez v1, :cond_b

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->populateAppInfoMap(Ljava/util/Optional;)V

    .line 10
    .line 11
    .line 12
    :cond_b
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    .line 14
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    check-cast p0, Ljava/lang/String;

    .line 26
    .line 27
    if-eqz p0, :cond_1d

    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_1d
    new-instance p0, Landroid/content/pm/PackageManager$NameNotFoundException;

    .line 31
    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-string v1, "No package name found for id "

    .line 35
    .line 36
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-direct {p0, p1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p0
.end method

.method public final getPackageNames(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 1
    if-eqz p1, :cond_1f

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    goto :goto_1f

    .line 10
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;

    .line 16
    .line 17
    const/4 v2, 0x1

    .line 18
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object p0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 22
    .line 23
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    .line 24
    .line 25
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 26
    .line 27
    .line 28
    invoke-interface {p1, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 29
    .line 30
    .line 31
    return-object v0

    .line 32
    :cond_1f
    :goto_1f
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 33
    .line 34
    return-object p0
.end method

.method public final getRecordTypesToContributingPackagesMap()Ljava/util/Map;
    .registers 4

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;-><init>(I)V

    .line 14
    .line 15
    .line 16
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;->f$0:Ljava/lang/Object;

    .line 17
    .line 18
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 19
    .line 20
    .line 21
    invoke-interface {p0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public final insertAppInfo(Ljava/util/Optional;Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)J
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 2
    .line 3
    invoke-static {p2, p3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getContentValues(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)Landroid/content/ContentValues;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    sget-object p3, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 8
    .line 9
    const-string v1, "application_info_table"

    .line 10
    .line 11
    invoke-direct {v0, v1, p2, p3}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 12
    .line 13
    .line 14
    new-instance p2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;

    .line 15
    .line 16
    const/4 p3, 0x0

    .line 17
    invoke-direct {p2, p3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object p0, p2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 21
    .line 22
    iput-object v0, p2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Object;

    .line 23
    .line 24
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1, p2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    new-instance p2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;

    .line 32
    .line 33
    invoke-direct {p2, p3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object p0, p2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 37
    .line 38
    iput-object v0, p2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 39
    .line 40
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    check-cast p0, Ljava/lang/Long;

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 50
    .line 51
    .line 52
    move-result-wide p0

    .line 53
    return-wide p0
.end method

.method public final declared-synchronized insertIfNotPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V
    .registers 4

    monitor-enter p0

    .line 56
    :try_start_1
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertIfNotPresent(Ljava/util/Optional;Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 57
    monitor-exit p0

    return-void

    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method public final declared-synchronized insertIfNotPresent(Ljava/util/Optional;Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V
    .registers 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap(Ljava/util/Optional;)Ljava/util/Map;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_34

    .line 10
    if-eqz v0, :cond_d

    .line 11
    .line 12
    monitor-exit p0

    .line 13
    return-void

    .line 14
    :cond_d
    :try_start_d
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertAppInfo(Ljava/util/Optional;Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)J

    .line 15
    .line 16
    .line 17
    move-result-wide v0

    .line 18
    invoke-virtual {p3, v0, v1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->setId(J)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap(Ljava/util/Optional;)Ljava/util/Map;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 29
    .line 30
    if-nez v0, :cond_22

    .line 31
    .line 32
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->populateAppInfoMap(Ljava/util/Optional;)V

    .line 33
    .line 34
    .line 35
    :cond_22
    iget-object p1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 36
    .line 37
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p3}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 41
    .line 42
    .line 43
    move-result-wide v0

    .line 44
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 45
    .line 46
    .line 47
    move-result-object p3

    .line 48
    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catchall {:try_start_d .. :try_end_32} :catchall_34

    .line 49
    .line 50
    .line 51
    monitor-exit p0

    .line 52
    return-void

    .line 53
    :catchall_34
    move-exception p1

    .line 54
    :try_start_35
    monitor-exit p0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    .line 55
    throw p1
.end method

.method public final populateAppInfoId(Landroid/health/connect/internal/datatypes/RecordInternal;Z)V
    .registers 11

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getPackageName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v3

    .line 5
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 17
    .line 18
    if-nez v0, :cond_83

    .line 19
    .line 20
    sget-object v0, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->SPN_PATTERN:Ljava/util/regex/Pattern;

    .line 21
    .line 22
    invoke-virtual {v0, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    const-string v1, "HealthConnectAppInfoHelper"

    .line 31
    .line 32
    if-nez v0, :cond_22

    .line 33
    .line 34
    goto :goto_32

    .line 35
    :cond_22
    const-string v0, "."

    .line 36
    .line 37
    invoke-virtual {v3, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    add-int/lit8 v0, v0, 0x1

    .line 42
    .line 43
    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    const/16 v2, 0x64

    .line 48
    .line 49
    if-eq v0, v2, :cond_58

    .line 50
    .line 51
    :goto_32
    :try_start_32
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 52
    .line 53
    .line 54
    move-result-object p2
    :try_end_36
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_32 .. :try_end_36} :catch_38

    .line 55
    move-object v0, p2

    .line 56
    goto :goto_49

    .line 57
    :catch_38
    move-exception v0

    .line 58
    if-nez p2, :cond_4d

    .line 59
    .line 60
    new-instance v0, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 61
    .line 62
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getAppName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    const/4 v6, 0x0

    .line 67
    const/4 v7, 0x0

    .line 68
    const-wide/16 v1, -0x1

    .line 69
    .line 70
    const/4 v5, 0x0

    .line 71
    invoke-direct/range {v0 .. v7}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 72
    .line 73
    .line 74
    :goto_49
    invoke-virtual {p0, v3, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertIfNotPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 75
    .line 76
    .line 77
    goto :goto_83

    .line 78
    :cond_4d
    const-string p0, "Could not find package info"

    .line 79
    .line 80
    invoke-static {v1, p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 84
    .line 85
    invoke-direct {p1, p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    .line 87
    .line 88
    throw p1

    .line 89
    :cond_58
    new-instance p0, Ljava/lang/StringBuilder;

    .line 90
    .line 91
    const-string p1, "Synthetic package name "

    .line 92
    .line 93
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    const-string p2, "not found in app info map, ensure the device data source has been advertised"

    .line 100
    .line 101
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    invoke-static {v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    .line 110
    .line 111
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 112
    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    .line 114
    .line 115
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    throw p0

    .line 132
    :cond_83
    :goto_83
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 133
    .line 134
    .line 135
    move-result-wide v1

    .line 136
    invoke-virtual {p1, v1, v2}, Landroid/health/connect/internal/datatypes/RecordInternal;->setAppInfoId(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getPackageName()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    invoke-virtual {p1, p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 144
    .line 145
    .line 146
    return-void
.end method

.method public final declared-synchronized populateAppInfoMap(Ljava/util/Optional;)V
    .registers 14

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mAppInfoMap:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_cc

    .line 3
    .line 4
    if-eqz v0, :cond_7

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_7
    :try_start_7
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 14
    .line 15
    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->readAppInfo(Ljava/util/Optional;)Landroid/database/Cursor;

    .line 19
    .line 20
    .line 21
    move-result-object p1
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_cc

    .line 22
    :goto_15
    :try_start_15
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_c3

    .line 27
    .line 28
    const-string v2, "row_id"

    .line 29
    .line 30
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    .line 35
    .line 36
    .line 37
    move-result-wide v4

    .line 38
    const-string v2, "package_name"

    .line 39
    .line 40
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    const-string v2, "app_name"

    .line 49
    .line 50
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    const-string v3, "android"

    .line 59
    .line 60
    invoke-static {v6, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-eqz v3, :cond_4b

    .line 65
    .line 66
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mDeviceDataSourceHelper:Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

    .line 67
    .line 68
    iget-object v3, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 69
    .line 70
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->getCurrentDevice(Landroid/content/Context;)Lcom/android/server/healthconnect/device/DeviceDataSource;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    iget-object v2, v2, Lcom/android/server/healthconnect/device/DeviceDataSource;->mDisplayName:Ljava/lang/String;

    .line 75
    .line 76
    :cond_4b
    move-object v7, v2

    .line 77
    goto :goto_51

    .line 78
    :catchall_4d
    move-exception v0

    .line 79
    move-object v1, v0

    .line 80
    goto/16 :goto_cf

    .line 81
    .line 82
    :goto_51
    const-string v2, "app_icon"

    .line 83
    .line 84
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getBlob(I)[B

    .line 89
    .line 90
    .line 91
    move-result-object v8

    .line 92
    const-string v2, "record_types_used"

    .line 93
    .line 94
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 95
    .line 96
    .line 97
    move-result v2

    .line 98
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 103
    .line 104
    .line 105
    move-result v3

    .line 106
    const/4 v9, 0x0

    .line 107
    if-eqz v3, :cond_8a

    .line 108
    .line 109
    const-string v3, "device_info_id"

    .line 110
    .line 111
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    invoke-interface {p1, v3}, Landroid/database/Cursor;->isNull(I)Z

    .line 116
    .line 117
    .line 118
    move-result v3

    .line 119
    if-eqz v3, :cond_7a

    .line 120
    .line 121
    move-object v3, v9

    .line 122
    goto :goto_88

    .line 123
    :cond_7a
    const-string v3, "device_info_id"

    .line 124
    .line 125
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 126
    .line 127
    .line 128
    move-result v3

    .line 129
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 130
    .line 131
    .line 132
    move-result-wide v10

    .line 133
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 134
    .line 135
    .line 136
    move-result-object v3

    .line 137
    :goto_88
    move-object v10, v3

    .line 138
    goto :goto_8b

    .line 139
    :cond_8a
    move-object v10, v9

    .line 140
    :goto_8b
    if-eqz v2, :cond_b2

    .line 141
    .line 142
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    if-nez v3, :cond_b2

    .line 147
    .line 148
    const-string v3, ","

    .line 149
    .line 150
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    invoke-static {v2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    new-instance v3, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda8;

    .line 159
    .line 160
    const/4 v9, 0x0

    .line 161
    invoke-direct {v3, v9}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda8;-><init>(I)V

    .line 162
    .line 163
    .line 164
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 169
    .line 170
    .line 171
    move-result-object v3

    .line 172
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    move-object v9, v2

    .line 177
    check-cast v9, Ljava/util/Set;

    .line 178
    .line 179
    :cond_b2
    new-instance v3, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 180
    .line 181
    invoke-direct/range {v3 .. v10}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {v0, v6, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 188
    .line 189
    .line 190
    move-result-object v2

    .line 191
    invoke-virtual {v1, v2, v6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c1
    .catchall {:try_start_15 .. :try_end_c1} :catchall_4d

    .line 192
    .line 193
    .line 194
    goto/16 :goto_15

    .line 195
    .line 196
    :cond_c3
    :try_start_c3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 197
    .line 198
    .line 199
    iput-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mAppInfoMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 200
    .line 201
    iput-object v1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_ca
    .catchall {:try_start_c3 .. :try_end_ca} :catchall_cc

    .line 202
    .line 203
    monitor-exit p0

    .line 204
    return-void

    .line 205
    :catchall_cc
    move-exception v0

    .line 206
    move-object p1, v0

    .line 207
    goto :goto_db

    .line 208
    :goto_cf
    if-eqz p1, :cond_da

    .line 209
    .line 210
    :try_start_d1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_d4
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_d5

    .line 211
    .line 212
    .line 213
    goto :goto_da

    .line 214
    :catchall_d5
    move-exception v0

    .line 215
    move-object p1, v0

    .line 216
    :try_start_d7
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 217
    .line 218
    .line 219
    :cond_da
    :goto_da
    throw v1

    .line 220
    :goto_db
    monitor-exit p0
    :try_end_dc
    .catchall {:try_start_d7 .. :try_end_dc} :catchall_cc

    .line 221
    throw p1
.end method

.method public final readAppInfo(Ljava/util/Optional;)Landroid/database/Cursor;
    .registers 5

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    const-string v1, "application_info_table"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;

    .line 9
    .line 10
    const/4 v2, 0x1

    .line 11
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 12
    .line 13
    .line 14
    iput-object p0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 15
    .line 16
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Object;

    .line 17
    .line 18
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;

    .line 26
    .line 27
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object p0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 31
    .line 32
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 33
    .line 34
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    check-cast p0, Landroid/database/Cursor;

    .line 42
    .line 43
    return-object p0
.end method

.method public final declared-synchronized syncAppInfoMapRecordTypesUsed(Ljava/util/Map;)V
    .registers 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Ljava/util/HashMap;

    .line 3
    .line 4
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 5
    .line 6
    .line 7
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;-><init>(I)V

    .line 11
    .line 12
    .line 13
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda11;->f$0:Ljava/lang/Object;

    .line 14
    .line 15
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 16
    .line 17
    .line 18
    check-cast p1, Ljava/util/HashMap;

    .line 19
    .line 20
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;

    .line 28
    .line 29
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 30
    .line 31
    .line 32
    iput-object p0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 33
    .line 34
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 35
    .line 36
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 37
    .line 38
    .line 39
    invoke-interface {p1, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2b

    .line 40
    .line 41
    .line 42
    monitor-exit p0

    .line 43
    return-void

    .line 44
    :catchall_2b
    move-exception p1

    .line 45
    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    .line 46
    throw p1
.end method

.method public final declared-synchronized syncAppInfoRecordTypesUsed()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 100
    :try_start_2
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->syncAppInfoRecordTypesUsed(Ljava/util/Set;)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_7

    .line 101
    monitor-exit p0

    return-void

    :catchall_7
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public final declared-synchronized syncAppInfoRecordTypesUsed(Ljava/util/Set;)V
    .registers 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda0;

    .line 3
    .line 4
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p0, v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 8
    .line 9
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 10
    .line 11
    .line 12
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNullElseGet(Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Ljava/util/Set;

    .line 17
    .line 18
    iget-object v1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 19
    .line 20
    new-instance v2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda14;

    .line 21
    .line 22
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p0, v2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 26
    .line 27
    iput-object v0, v2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda14;->f$1:Ljava/util/Set;

    .line 28
    .line 29
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda14;->run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    check-cast v1, Ljava/util/Map;

    .line 41
    .line 42
    new-instance v2, Ljava/util/HashMap;

    .line 43
    .line 44
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 45
    .line 46
    .line 47
    new-instance v3, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/4 v4, 0x0

    .line 50
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iput-object p0, v3, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 54
    .line 55
    iput-object v2, v3, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 56
    .line 57
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 58
    .line 59
    .line 60
    invoke-interface {v1, v3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 61
    .line 62
    .line 63
    if-nez p1, :cond_46

    .line 64
    .line 65
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->syncAppInfoMapRecordTypesUsed(Ljava/util/Map;)V

    .line 66
    .line 67
    .line 68
    goto :goto_5f

    .line 69
    :catchall_44
    move-exception p1

    .line 70
    goto :goto_61

    .line 71
    :cond_46
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    new-instance v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;

    .line 80
    .line 81
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 82
    .line 83
    .line 84
    iput-object p0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 85
    .line 86
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;

    .line 87
    .line 88
    iput-object v2, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda2;->f$2:Ljava/util/Map;

    .line 89
    .line 90
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 91
    .line 92
    .line 93
    invoke-interface {p1, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V
    :try_end_5f
    .catchall {:try_start_1 .. :try_end_5f} :catchall_44

    .line 94
    .line 95
    .line 96
    :goto_5f
    monitor-exit p0

    .line 97
    return-void

    .line 98
    :goto_61
    :try_start_61
    monitor-exit p0
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_44

    .line 99
    throw p1
.end method

.method public final declared-synchronized updateAppInfoRecordTypesUsedOnInsert(Ljava/util/Set;Ljava/lang/String;)V
    .registers 5

    .line 1
    const-string v0, "AppInfo for the current package: "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 13
    .line 14
    if-nez v1, :cond_29

    .line 15
    .line 16
    const-string p1, "HealthConnectAppInfoHelper"

    .line 17
    .line 18
    new-instance v1, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    const-string p2, " does not exist. Hence recordTypesUsed is not getting updated."

    .line 27
    .line 28
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p2

    .line 35
    invoke-static {p1, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_27

    .line 36
    .line 37
    .line 38
    monitor-exit p0

    .line 39
    return-void

    .line 40
    :catchall_27
    move-exception p1

    .line 41
    goto :goto_55

    .line 42
    :cond_29
    if-eqz p1, :cond_53

    .line 43
    .line 44
    :try_start_2b
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    if-eqz v0, :cond_32

    .line 49
    .line 50
    goto :goto_53

    .line 51
    :cond_32
    new-instance v0, Ljava/util/HashSet;

    .line 52
    .line 53
    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    if-eqz p1, :cond_44

    .line 61
    .line 62
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 67
    .line 68
    .line 69
    :cond_44
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {v0, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result p1

    .line 77
    if-nez p1, :cond_51

    .line 78
    .line 79
    invoke-virtual {p0, p2, v1, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->updateAppInfoRecordTypesUsedSync(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;Ljava/util/Set;)V
    :try_end_51
    .catchall {:try_start_2b .. :try_end_51} :catchall_27

    .line 80
    .line 81
    .line 82
    :cond_51
    monitor-exit p0

    .line 83
    return-void

    .line 84
    :cond_53
    :goto_53
    monitor-exit p0

    .line 85
    return-void

    .line 86
    :goto_55
    :try_start_55
    monitor-exit p0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_27

    .line 87
    throw p1
.end method

.method public final declared-synchronized updateAppInfoRecordTypesUsedSync(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;Ljava/util/Set;)V
    .registers 7

    .line 1
    const-string v0, "package_name = "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_3
    invoke-virtual {p2, p3}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->setRecordTypesUsed(Ljava/util/Set;)V

    .line 5
    .line 6
    .line 7
    new-instance p3, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getPackageName()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-eqz v1, :cond_22

    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-nez v2, :cond_22

    .line 23
    .line 24
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getNormalisedString(Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    :cond_22
    new-instance p3, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 36
    .line 37
    const-string v0, "application_info_table"

    .line 38
    .line 39
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getContentValues(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)Landroid/content/ContentValues;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    sget-object v2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 44
    .line 45
    invoke-direct {p3, v0, v1, v2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 46
    .line 47
    .line 48
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 49
    .line 50
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_65

    .line 55
    .line 56
    .line 57
    :try_start_38
    invoke-static {v0, p3}, Lcom/android/server/healthconnect/storage/TransactionManager;->update(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_67

    .line 61
    .line 62
    .line 63
    :try_start_3e
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 67
    .line 68
    .line 69
    move-result-object p3

    .line 70
    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 74
    .line 75
    .line 76
    move-result-object p3

    .line 77
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 78
    .line 79
    if-nez v0, :cond_53

    .line 80
    .line 81
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->populateAppInfoMap(Ljava/util/Optional;)V

    .line 82
    .line 83
    .line 84
    :cond_53
    iget-object p3, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mIdPackageNameMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 85
    .line 86
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 90
    .line 91
    .line 92
    move-result-wide v0

    .line 93
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    invoke-interface {p3, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_63
    .catchall {:try_start_3e .. :try_end_63} :catchall_65

    .line 98
    .line 99
    .line 100
    monitor-exit p0

    .line 101
    return-void

    .line 102
    :catchall_65
    move-exception p1

    .line 103
    goto :goto_6c

    .line 104
    :catchall_67
    move-exception p1

    .line 105
    :try_start_68
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 106
    .line 107
    .line 108
    throw p1

    .line 109
    :goto_6c
    monitor-exit p0
    :try_end_6d
    .catchall {:try_start_68 .. :try_end_6d} :catchall_65

    .line 110
    throw p1
.end method

.method public final declared-synchronized updateIfPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V
    .registers 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_35

    .line 10
    if-nez v0, :cond_d

    .line 11
    .line 12
    monitor-exit p0

    .line 13
    return-void

    .line 14
    :cond_d
    :try_start_d
    new-instance v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 15
    .line 16
    const-string v1, "application_info_table"

    .line 17
    .line 18
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getContentValues(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)Landroid/content/ContentValues;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    sget-object v3, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 23
    .line 24
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    iget-object v1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 28
    .line 29
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_23
    .catchall {:try_start_d .. :try_end_23} :catchall_35

    .line 34
    .line 35
    .line 36
    :try_start_23
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->update(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_37

    .line 40
    .line 41
    .line 42
    :try_start_29
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_35

    .line 50
    .line 51
    .line 52
    monitor-exit p0

    .line 53
    return-void

    .line 54
    :catchall_35
    move-exception p1

    .line 55
    goto :goto_3c

    .line 56
    :catchall_37
    move-exception p1

    .line 57
    :try_start_38
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 58
    .line 59
    .line 60
    throw p1

    .line 61
    :goto_3c
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_38 .. :try_end_3d} :catchall_35

    .line 62
    throw p1
.end method
