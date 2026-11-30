.class public abstract Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;
.super Ljava/lang/Object;
.source "DeviceConfigUtils.java"


# static fields
.field public static final DEFAULT_PACKAGE_VERSION:J = 0x3e8L

.field public static final RESOURCES_APK_INTENT:Ljava/lang/String; = "com.android.server.connectivity.intent.action.SERVICE_CONNECTIVITY_RESOURCES_APK"

.field private static final TAG:Ljava/lang/String; = "DeviceConfigUtils"

.field private static volatile sNetworkStackModuleVersion:J = -0x1L

.field private static volatile sPackageVersion:J = -0x1L

.field private static volatile sResolvModuleVersion:J = -0x1L

.field private static volatile sTetheringModuleVersion:J = -0x1L


# direct methods
.method public static synthetic $r8$lambda$12T3q7AFO0Sl5t1KdWHvdy-fYdA(Landroid/content/Context;)Ljava/lang/Long;
    .registers 3

    .line 206
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getTetheringModuleVersion(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kElKQkJTCM37a3fcvUZxeRtwK3A(Landroid/content/pm/ResolveInfo;)Z
    .registers 2

    .line 460
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const-string v0, "/apex/com.android.tethering/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$wBYFxF8MVWld9Qwjt5lXCG4JibM(Landroid/content/Context;)Ljava/lang/Long;
    .registers 3

    .line 405
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getTetheringModuleVersion(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static getConnectivityResourcesPackageName(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 458
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.server.connectivity.intent.action.SERVICE_CONNECTIVITY_RESOURCES_APK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x100000

    .line 459
    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 460
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, p0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 462
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_38

    .line 463
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "More than one connectivity resources package found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    :cond_38
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4c

    const/4 p0, 0x0

    .line 469
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ResolveInfo;

    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object p0

    .line 466
    :cond_4c
    const-string p0, "No connectivity resource package found"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDeviceConfigProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 108
    invoke-static {p0, p1}, Landroid/provider/DeviceConfig;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    return-object p0

    :cond_7
    return-object p2
.end method

.method public static getDeviceConfigPropertyBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    const/4 v0, 0x0

    .line 159
    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_c

    .line 160
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_c
    return p2
.end method

.method public static getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 4

    const/4 v0, 0x0

    .line 121
    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_c

    .line 123
    :try_start_7
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_c

    return p0

    :catch_c
    :cond_c
    return p2
.end method

.method static getNetworkStackModuleVersion(Landroid/content/Context;)J
    .registers 5

    .line 335
    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sNetworkStackModuleVersion:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_b

    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sNetworkStackModuleVersion:J

    return-wide v0

    .line 338
    :cond_b
    :try_start_b
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->resolveNetworkStackModuleVersion(Landroid/content/Context;)J

    move-result-wide v0

    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sNetworkStackModuleVersion:J
    :try_end_11
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_11} :catch_14

    .line 343
    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sNetworkStackModuleVersion:J

    return-wide v0

    :catch_14
    move-exception p0

    .line 340
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to resolve networkstack module version: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x3e8

    return-wide v0
.end method

.method private static getResolvModuleVersion(Landroid/content/Context;)J
    .registers 5

    .line 315
    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sResolvModuleVersion:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_b

    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sResolvModuleVersion:J

    return-wide v0

    .line 318
    :cond_b
    :try_start_b
    const-string v0, "resolv"

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->resolveApexModuleVersion(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sResolvModuleVersion:J
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_13} :catch_16

    .line 325
    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sResolvModuleVersion:J

    return-wide v0

    :catch_16
    move-exception p0

    .line 322
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to resolve resolv module version: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x3e8

    return-wide v0
.end method

.method private static getTetheringModuleVersion(Landroid/content/Context;)J
    .registers 5

    .line 300
    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sTetheringModuleVersion:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_b

    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sTetheringModuleVersion:J

    return-wide v0

    .line 303
    :cond_b
    :try_start_b
    const-string v0, "tethering"

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->resolveApexModuleVersion(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sTetheringModuleVersion:J
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_13} :catch_16

    .line 310
    sget-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sTetheringModuleVersion:J

    return-wide v0

    :catch_16
    move-exception p0

    .line 307
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to resolve tethering module version: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x3e8

    return-wide v0
.end method

.method private static isFeatureEnabled(Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Supplier;)Z
    .registers 7

    const/4 v0, 0x0

    .line 252
    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_20

    if-eqz p0, :cond_1f

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1e

    .line 261
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    int-to-long v1, p0

    cmp-long p0, p2, v1

    if-ltz p0, :cond_1d

    return p1

    :cond_1d
    return v0

    :cond_1e
    return p1

    :cond_1f
    return p2

    :cond_20
    return v0
.end method

.method public static isFeatureSupported(Landroid/content/Context;J)Z
    .registers 7

    const-wide v0, 0xff000000000L

    and-long/2addr v0, p1

    const-wide v2, 0x1000000000L

    cmp-long v2, v0, v2

    if-nez v2, :cond_14

    .line 378
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getTetheringModuleVersion(Landroid/content/Context;)J

    move-result-wide v0

    goto :goto_2f

    :cond_14
    const-wide v2, 0x2000000000L

    cmp-long v2, v0, v2

    if-nez v2, :cond_22

    .line 380
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getNetworkStackModuleVersion(Landroid/content/Context;)J

    move-result-wide v0

    goto :goto_2f

    :cond_22
    const-wide v2, 0x3000000000L

    cmp-long v2, v0, v2

    if-nez v2, :cond_45

    .line 382
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getResolvModuleVersion(Landroid/content/Context;)J

    move-result-wide v0

    :goto_2f
    const-wide/16 v2, 0x3e8

    cmp-long p0, v0, v2

    if-eqz p0, :cond_43

    const-wide v2, 0xfffffffffL

    and-long p0, p1, v2

    cmp-long p0, v0, p0

    if-ltz p0, :cond_41

    goto :goto_43

    :cond_41
    const/4 p0, 0x0

    return p0

    :cond_43
    :goto_43
    const/4 p0, 0x1

    return p0

    .line 384
    :cond_45
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown module "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isTetheringFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    .line 205
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-string p0, "tethering"

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isFeatureEnabled(Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Supplier;)Z

    move-result p0

    return p0
.end method

.method public static isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    .line 404
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;)V

    const-string p0, "tethering"

    const/4 v1, 0x1

    invoke-static {p0, p1, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isFeatureEnabled(Ljava/lang/String;Ljava/lang/String;ZLjava/util/function/Supplier;)Z

    move-result p0

    return p0
.end method

.method public static resetPackageVersionCacheForTest()V
    .registers 2

    const-wide/16 v0, -0x1

    .line 71
    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sPackageVersion:J

    .line 72
    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sTetheringModuleVersion:J

    .line 73
    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sResolvModuleVersion:J

    .line 74
    sput-wide v0, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->sNetworkStackModuleVersion:J

    return-void
.end method

.method private static resolveApexModuleVersion(Landroid/content/Context;Ljava/lang/String;)J
    .registers 6

    .line 272
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->resolvePkgPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 273
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/high16 v1, 0x40000000    # 2.0f

    .line 275
    :try_start_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 276
    invoke-virtual {v2}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide p0
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_a .. :try_end_21} :catch_22

    return-wide p0

    .line 278
    :catch_22
    sget-object v2, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->TAG:Ljava/lang/String;

    const-string v3, "Device is using go modules"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "go."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 283
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide p0

    return-wide p0
.end method

.method private static resolveNetworkStackModuleVersion(Landroid/content/Context;)J
    .registers 4

    .line 350
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->resolvePkgPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 351
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 353
    :try_start_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "networkstack"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 354
    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0
    :try_end_23
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_23} :catch_24

    return-wide v0

    .line 356
    :catch_24
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->TAG:Ljava/lang/String;

    const-string v2, "Device is using go or non-mainline modules"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "go.networkstack"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x20000

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 361
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    return-wide v0
.end method

.method private static resolvePkgPrefix(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 287
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getConnectivityResourcesPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 288
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_12

    const/4 v1, 0x0

    .line 294
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 290
    :cond_12
    const-string v0, "Invalid connectivity resources package: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
