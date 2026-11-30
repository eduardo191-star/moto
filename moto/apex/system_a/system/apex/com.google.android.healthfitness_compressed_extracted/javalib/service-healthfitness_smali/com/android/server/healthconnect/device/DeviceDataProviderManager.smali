.class public final Lcom/android/server/healthconnect/device/DeviceDataProviderManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final EMPTY_EXTRA_PERMISSION_MAPPING:Landroid/util/ArrayMap;


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

.field public mDeviceDataProviderMetadataHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;

.field public mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

.field public mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

.field public mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

.field public mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

.field public mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

.field public mRuntimeCurrentDeviceId:Ljava/lang/String;

.field public mStableCurrentDeviceId:Ljava/lang/String;

.field public mSyntheticPackageNameCreator:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->EMPTY_EXTRA_PERMISSION_MAPPING:Landroid/util/ArrayMap;

    .line 7
    .line 8
    return-void
.end method

.method public static censoredDeviceMessage(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->SPN_PATTERN:Ljava/util/regex/Pattern;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    goto :goto_20

    .line 14
    :cond_d
    const-string v0, "."

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    add-int/lit8 v0, v0, 0x1

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    const/16 v1, 0x64

    .line 27
    .line 28
    if-ne v0, v1, :cond_20

    .line 29
    .line 30
    const-string p0, "The current device"

    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_20
    :goto_20
    const-string v0, "The device with id "

    .line 34
    .line 35
    invoke-static {v0, p0}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0
.end method


# virtual methods
.method public final getDeviceDataProviderInfos(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;
    .registers 12

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    :goto_d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_50

    .line 19
    .line 20
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Ljava/util/Map$Entry;

    .line 25
    .line 26
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    move-object v4, v2

    .line 31
    check-cast v4, Ljava/lang/String;

    .line 32
    .line 33
    iget-object v2, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 34
    .line 35
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    const-wide/16 v5, 0x0

    .line 40
    .line 41
    invoke-static {v5, v6}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-virtual {v2, v4, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    .line 46
    .line 47
    .line 48
    const-string v2, "android.health.connect.action.SHOW_DEVICE_ONBOARDING"

    .line 49
    .line 50
    invoke-virtual {p0, v4, v2}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getResolvedActivityLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    const-string v2, "android.health.connect.action.SHOW_DEVICE_MANAGEMENT"

    .line 55
    .line 56
    invoke-virtual {p0, v4, v2}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getResolvedActivityLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    new-instance v3, Landroid/health/connect/DeviceDataProviderInfo;

    .line 61
    .line 62
    new-instance v8, Ljava/util/HashSet;

    .line 63
    .line 64
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    check-cast v1, Ljava/util/Collection;

    .line 69
    .line 70
    invoke-direct {v8, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 71
    .line 72
    .line 73
    move-object v5, p1

    .line 74
    invoke-direct/range {v3 .. v8}, Landroid/health/connect/DeviceDataProviderInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 75
    .line 76
    .line 77
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    goto :goto_d

    .line 81
    :cond_50
    return-object v0
.end method

.method public final getOrThrowAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 12
    .line 13
    if-eqz p0, :cond_f

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_f
    const-string p0, "syntheticPackageName not found in app_info_table"

    .line 17
    .line 18
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method public getOrThrowAppInfoId(Ljava/lang/String;Ljava/lang/String;)J
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getAppInfoIds(Ljava/lang/String;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_60

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_4b

    .line 22
    .line 23
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Ljava/lang/Long;

    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 30
    .line 31
    .line 32
    move-result-wide v1

    .line 33
    invoke-virtual {p0, v1, v2}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowSyntheticPackageName(J)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getDeviceInfoId()Ljava/lang/Long;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    iget-object v2, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 49
    .line 50
    invoke-virtual {v2}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->getIdDeviceInfoMap()Ljava/util/Map;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    const/4 v3, 0x0

    .line 55
    invoke-interface {v2, v1, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    check-cast v1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 60
    .line 61
    if-eqz v1, :cond_10

    .line 62
    .line 63
    iget-object v1, v1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 64
    .line 65
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    if-eqz v1, :cond_10

    .line 70
    .line 71
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 72
    .line 73
    .line 74
    move-result-wide p0

    .line 75
    return-wide p0

    .line 76
    :cond_4b
    invoke-static {p2}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->censoredDeviceMessage(Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    const-string p1, " was not found, ensure the device data source has been advertised"

    .line 81
    .line 82
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    const-string p1, "DeviceDataProviderManager"

    .line 87
    .line 88
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    const-wide/16 p0, 0x0

    .line 95
    .line 96
    return-wide p0

    .line 97
    :cond_60
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 98
    .line 99
    new-instance p2, Ljava/lang/StringBuilder;

    .line 100
    .line 101
    const-string v0, "appInfoId not found for calling package "

    .line 102
    .line 103
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const-string p1, ", ensure an advertisement has been made"

    .line 110
    .line 111
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    throw p0
.end method

.method public getOrThrowSyntheticPackageName(J)Ljava/lang/String;
    .registers 3

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0
    :try_end_6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    .line 7
    return-object p0

    .line 8
    :catch_7
    const-string p0, "syntheticPackageName not found in application_info_table"

    .line 9
    .line 10
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    return-object p0
.end method

.method public final getResolvedActivityLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    invoke-direct {v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    const/4 p2, 0x0

    .line 16
    invoke-virtual {p1, v0, p2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    if-eqz p1, :cond_22

    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p1, p0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0

    .line 35
    :cond_22
    const-string p0, ""

    .line 36
    .line 37
    return-object p0
.end method

.method public getSerial()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-static {}, Landroid/os/Build;->getSerial()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final initializeOrRefreshCurrentDeviceIds()V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mSyntheticPackageNameCreator:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getSerial()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/4 v2, 0x2

    .line 8
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->createCanonical(Ljava/lang/String;I)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    iput-object v1, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mStableCurrentDeviceId:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v3, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 15
    .line 16
    const/4 v4, 0x0

    .line 17
    invoke-virtual {v3, v1, v4}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->addAppInfoIfNoAppInfoEntryExists(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    new-instance v1, Ljava/security/SecureRandom;

    .line 21
    .line 22
    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/security/SecureRandom;->nextInt()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->createCanonical(Ljava/lang/String;I)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iput-object v0, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mRuntimeCurrentDeviceId:Ljava/lang/String;

    .line 38
    .line 39
    return-void
.end method

.method public final isPermittedToProvideDeviceData(Ljava/lang/String;II)Z
    .registers 8

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 2
    .line 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 4
    .line 5
    const/16 v1, 0x24

    .line 6
    .line 7
    if-gt v0, v1, :cond_30

    .line 8
    .line 9
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v1, "string"

    .line 14
    .line 15
    const-string v2, "android"

    .line 16
    .line 17
    const-string v3, "config_systemActivityRecognizer"

    .line 18
    .line 19
    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_27

    .line 24
    .line 25
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    if-eqz p1, :cond_27

    .line 38
    .line 39
    goto :goto_38

    .line 40
    :cond_27
    const-string p1, "android.permission.MANAGE_HEALTH_DATA"

    .line 41
    .line 42
    invoke-virtual {p0, p1, p3, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-nez p0, :cond_3a

    .line 47
    .line 48
    goto :goto_38

    .line 49
    :cond_30
    const-string p1, "android.permission.PROVIDE_HEALTH_CONNECT_DEVICE_DATA"

    .line 50
    .line 51
    invoke-virtual {p0, p1, p3, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    if-nez p0, :cond_3a

    .line 56
    .line 57
    :goto_38
    const/4 p0, 0x1

    .line 58
    return p0

    .line 59
    :cond_3a
    const/4 p0, 0x0

    .line 60
    return p0
.end method

.method public final populateOrThrowRecords(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;J)V
    .registers 12

    .line 1
    invoke-virtual {p0, p4}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getDeviceInfoId()Ljava/lang/Long;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    iget-object v2, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 17
    .line 18
    monitor-enter v2

    .line 19
    :try_start_12
    invoke-virtual {v2, p1, p5, p6}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getExistingAdvertisements(Ljava/lang/String;J)Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object p5

    .line 23
    invoke-interface {p5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 24
    .line 25
    .line 26
    move-result-object p5

    .line 27
    new-instance p6, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;

    .line 28
    .line 29
    const/4 v3, 0x0

    .line 30
    invoke-direct {p6, v3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 31
    .line 32
    .line 33
    invoke-interface {p5, p6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 34
    .line 35
    .line 36
    move-result-object p5

    .line 37
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 38
    .line 39
    .line 40
    move-result-object p6

    .line 41
    invoke-interface {p5, p6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p5

    .line 45
    check-cast p5, Ljava/util/List;
    :try_end_2e
    .catchall {:try_start_12 .. :try_end_2e} :catchall_81

    .line 46
    .line 47
    monitor-exit v2

    .line 48
    iget-object p6, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataProviderMetadataHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;

    .line 49
    .line 50
    invoke-virtual {p6, p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->getDeviceDataProviderMetadataId(Ljava/lang/String;)J

    .line 51
    .line 52
    .line 53
    move-result-wide v2

    .line 54
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    :goto_39
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 59
    .line 60
    .line 61
    move-result p3

    .line 62
    if-eqz p3, :cond_80

    .line 63
    .line 64
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p3

    .line 68
    check-cast p3, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 69
    .line 70
    invoke-virtual {p3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 71
    .line 72
    .line 73
    move-result p6

    .line 74
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 75
    .line 76
    .line 77
    move-result-object v4

    .line 78
    invoke-interface {p5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v4

    .line 82
    if-eqz v4, :cond_62

    .line 83
    .line 84
    iget-object p6, p0, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 85
    .line 86
    invoke-virtual {p6, v0, v1, p3}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateRecordWithValue(JLandroid/health/connect/internal/datatypes/RecordInternal;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p3, v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceInfoId(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 90
    .line 91
    .line 92
    invoke-virtual {p3, p4}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 93
    .line 94
    .line 95
    invoke-virtual {p3, v2, v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceDataProviderId(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 96
    .line 97
    .line 98
    goto :goto_39

    .line 99
    :cond_62
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 100
    .line 101
    invoke-static {p2}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->censoredDeviceMessage(Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p1

    .line 105
    new-instance p2, Ljava/lang/StringBuilder;

    .line 106
    .line 107
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    const-string p1, " was not advertised for data type "

    .line 114
    .line 115
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    throw p0

    .line 129
    :cond_80
    return-void

    .line 130
    :catchall_81
    move-exception p0

    .line 131
    :try_start_82
    monitor-exit v2
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    .line 132
    throw p0
.end method
