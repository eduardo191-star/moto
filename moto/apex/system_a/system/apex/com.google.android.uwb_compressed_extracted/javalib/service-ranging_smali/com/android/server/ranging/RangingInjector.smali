.class public Lcom/android/server/ranging/RangingInjector;
.super Ljava/lang/Object;
.source "RangingInjector.java"


# static fields
.field private static final DEVICE_TYPE_POWER_RANK:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

.field private static sInstance:Lcom/android/server/ranging/RangingInjector;

.field private static sOverridePackageImportance:Ljava/util/Map;


# instance fields
.field private final mAlarmHandler:Landroid/os/Handler;

.field private final mCapabilitiesProvider:Lcom/android/server/ranging/CapabilitiesProvider;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceConfigFacade:Lcom/android/server/ranging/DeviceConfigFacade;

.field private final mLooper:Landroid/os/Looper;

.field private final mOobController:Lcom/android/server/ranging/oob/OobController;

.field private final mPermissionManager:Landroid/permission/PermissionManager;

.field private final mRangingServiceManager:Lcom/android/server/ranging/RangingServiceManager;

.field private final mTelemetryManager:Lcom/android/server/ranging/telemetry/TelemetryManager;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 88
    sget-object v0, Lcom/android/server/ranging/oob/packets/DeviceType;->Tablet:Lcom/android/server/ranging/oob/packets/DeviceType$Tablet;

    const/4 v1, 0x0

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/oob/packets/DeviceType;->Phone:Lcom/android/server/ranging/oob/packets/DeviceType$Phone;

    const/4 v3, 0x1

    .line 91
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget-object v4, Lcom/android/server/ranging/oob/packets/DeviceType;->Wearable:Lcom/android/server/ranging/oob/packets/DeviceType$Wearable;

    const/4 v5, 0x2

    .line 92
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v6, Lcom/android/server/ranging/oob/packets/DeviceType;->Hearable:Lcom/android/server/ranging/oob/packets/DeviceType$Hearable;

    const/4 v7, 0x3

    .line 93
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v8, Lcom/android/server/ranging/oob/packets/DeviceType;->Tag:Lcom/android/server/ranging/oob/packets/DeviceType$Tag;

    const/4 v9, 0x4

    .line 94
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sget-object v10, Lcom/android/server/ranging/oob/packets/DeviceType;->Unknown:Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

    const/4 v11, 0x5

    .line 95
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 89
    invoke-static/range {v0 .. v11}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/RangingInjector;->DEVICE_TYPE_POWER_RANK:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 391
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/ranging/RangingInjector;->sOverridePackageImportance:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "RangingServiceHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 116
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/RangingInjector;->mLooper:Landroid/os/Looper;

    .line 117
    iput-object p1, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    .line 118
    new-instance v1, Lcom/android/server/ranging/CapabilitiesProvider;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/CapabilitiesProvider;-><init>(Lcom/android/server/ranging/RangingInjector;)V

    iput-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mCapabilitiesProvider:Lcom/android/server/ranging/CapabilitiesProvider;

    .line 119
    new-instance v1, Lcom/android/server/ranging/RangingServiceManager;

    const-class v2, Landroid/app/ActivityManager;

    .line 120
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    invoke-direct {v1, p0, v2, v0}, Lcom/android/server/ranging/RangingServiceManager;-><init>(Lcom/android/server/ranging/RangingInjector;Landroid/app/ActivityManager;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mRangingServiceManager:Lcom/android/server/ranging/RangingServiceManager;

    .line 122
    new-instance v1, Lcom/android/server/ranging/oob/OobController;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/oob/OobController;-><init>(Lcom/android/server/ranging/RangingInjector;)V

    iput-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mOobController:Lcom/android/server/ranging/oob/OobController;

    .line 123
    new-instance v1, Lcom/android/server/ranging/telemetry/TelemetryManager;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/telemetry/TelemetryManager;-><init>(Lcom/android/server/ranging/RangingInjector;)V

    iput-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mTelemetryManager:Lcom/android/server/ranging/telemetry/TelemetryManager;

    .line 124
    const-class v1, Landroid/permission/PermissionManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/permission/PermissionManager;

    iput-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 125
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mAlarmHandler:Landroid/os/Handler;

    .line 126
    new-instance v1, Lcom/android/server/ranging/DeviceConfigFacade;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v1, v2, p1}, Lcom/android/server/ranging/DeviceConfigFacade;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mDeviceConfigFacade:Lcom/android/server/ranging/DeviceConfigFacade;

    .line 127
    sput-object p0, Lcom/android/server/ranging/RangingInjector;->sInstance:Lcom/android/server/ranging/RangingInjector;

    return-void
.end method

.method private createPackageContextAsUser(I)Landroid/content/Context;
    .registers 7

    .line 313
    const-string v0, "RangingInjector"

    const/4 v1, 0x0

    :try_start_3
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 314
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    const/4 v4, 0x0

    .line 313
    invoke-virtual {p0, v2, v4, v3}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0
    :try_end_12
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_12} :catch_27

    if-nez p0, :cond_26

    .line 320
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to retrieve user context for "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_26
    return-object p0

    .line 316
    :catch_27
    const-string p0, "Unknown package name"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public static getInstance()Lcom/android/server/ranging/RangingInjector;
    .registers 1

    .line 131
    sget-object v0, Lcom/android/server/ranging/RangingInjector;->sInstance:Lcom/android/server/ranging/RangingInjector;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getPackageImportance(ILjava/lang/String;)I
    .registers 5

    .line 377
    sget-object v0, Lcom/android/server/ranging/RangingInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "RangingInjector"

    if-eqz v0, :cond_1c

    .line 378
    const-string p0, "Overriding package importance for testing"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    sget-object p0, Lcom/android/server/ranging/RangingInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 382
    :cond_1c
    :try_start_1c
    invoke-direct {p0, p1}, Lcom/android/server/ranging/RangingInjector;->createPackageContextAsUser(I)Landroid/content/Context;

    move-result-object p0

    const-class p1, Landroid/app/ActivityManager;

    .line 383
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 384
    invoke-virtual {p0, p2}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_2c
    .catch Ljava/lang/SecurityException; {:try_start_1c .. :try_end_2c} :catch_2d

    return p0

    :catch_2d
    move-exception p0

    .line 386
    const-string p1, "Failed to retrieve the app importance"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 p0, 0x3e8

    return p0
.end method

.method public static isFlagEnabled(Ljava/lang/Class;Ljava/lang/String;)Z
    .registers 8

    .line 149
    const-string v0, "#"

    const-string v1, "RangingInjector"

    const/4 v2, 0x0

    :try_start_5
    new-array v3, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    invoke-virtual {p0, p1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v3, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_16
    .catch Ljava/lang/NoSuchMethodException; {:try_start_5 .. :try_end_16} :catch_38
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_5 .. :try_end_16} :catch_17
    .catch Ljava/lang/IllegalAccessException; {:try_start_5 .. :try_end_16} :catch_17

    return p0

    :catch_17
    move-exception v3

    .line 154
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Could not access flag "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 151
    :catch_38
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Could not find flag "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public static isFlagEnabled(Ljava/lang/String;)Z
    .registers 2

    .line 143
    const-class v0, Lcom/android/x/ranging/com/android/ranging/flags/Flags;

    .line 144
    invoke-static {v0, p0}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/Class;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isForegroundAppOrServiceImportance(I)Z
    .registers 2

    .line 0
    const/16 v0, 0x7d

    if-gt p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static isNonExistentAppOrService(I)Z
    .registers 2

    .line 0
    const/16 v0, 0x3e8

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private isTablet()Z
    .registers 5

    .line 455
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    .line 456
    iget v0, p0, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v0, v0, 0xf

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v0, v1, :cond_15

    move v0, v3

    goto :goto_16

    :cond_15
    move v0, v2

    .line 458
    :goto_16
    iget p0, p0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v1, 0x258

    if-le p0, v1, :cond_1e

    move p0, v3

    goto :goto_1f

    :cond_1e
    move p0, v2

    :goto_1f
    if-nez v0, :cond_25

    if-eqz p0, :cond_24

    goto :goto_25

    :cond_24
    return v2

    :cond_25
    :goto_25
    return v3
.end method

.method public static setInstance(Lcom/android/server/ranging/RangingInjector;)V
    .registers 1

    .line 136
    sput-object p0, Lcom/android/server/ranging/RangingInjector;->sInstance:Lcom/android/server/ranging/RangingInjector;

    return-void
.end method


# virtual methods
.method public createAdapter(Landroid/content/AttributionSource;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;)Lcom/android/server/ranging/RangingAdapter;
    .registers 13

    .line 196
    sget-object v0, Lcom/android/server/ranging/RangingInjector$1;->$SwitchMap$com$android$server$ranging$RangingTechnology:[I

    invoke-interface {p2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_6e

    .line 213
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 214
    invoke-interface {p2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object p1

    .line 213
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Adapter does not exist for technology "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 214
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 210
    :pswitch_27
    new-instance v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    iget-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    .line 211
    invoke-interface {p2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getDeviceRole()I

    move-result v6

    move-object v2, p0

    move-object v3, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Landroid/content/AttributionSource;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;I)V

    return-object v0

    :pswitch_37
    move-object v3, p0

    move-object v5, p4

    .line 208
    new-instance p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    iget-object p1, v3, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p0, p1, v3, v5}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Ljava/lang/Object;)V

    return-object p0

    :pswitch_41
    move-object v3, p0

    move-object v4, p3

    move-object v5, p4

    .line 204
    new-instance v1, Lcom/android/server/ranging/rtt/RttAdapter;

    iget-object v2, v3, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    .line 205
    invoke-interface {p2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getDeviceRole()I

    move-result v6

    .line 206
    invoke-interface {p2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/ranging/rtt/RttAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;ILcom/android/server/ranging/RangingTechnology;)V

    return-object v1

    :pswitch_54
    move-object v3, p0

    move-object v5, p4

    .line 201
    new-instance p0, Lcom/android/server/ranging/cs/CsAdapter;

    iget-object p1, v3, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p0, p1, v3, v5}, Lcom/android/server/ranging/cs/CsAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Ljava/lang/Object;)V

    return-object p0

    :pswitch_5e
    move-object v3, p0

    move-object v4, p1

    move-object v5, p3

    move-object v6, p4

    .line 198
    new-instance v1, Lcom/android/server/ranging/uwb/UwbAdapter;

    iget-object v2, v3, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    .line 199
    invoke-interface {p2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getDeviceRole()I

    move-result v7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/ranging/uwb/UwbAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Landroid/content/AttributionSource;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;I)V

    return-object v1

    :pswitch_data_6e
    .packed-switch 0x1
        :pswitch_5e
        :pswitch_54
        :pswitch_41
        :pswitch_41
        :pswitch_37
        :pswitch_27
    .end packed-switch
.end method

.method public createCapabilitiesAdapter(Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
    .registers 5

    .line 222
    sget-object v0, Lcom/android/server/ranging/RangingInjector$1;->$SwitchMap$com$android$server$ranging$RangingTechnology:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_42

    .line 236
    const-string p0, "CapabilitiesAdapter does not exist for technology "

    invoke-static {p0, p1}, Lcom/android/server/ranging/RangingInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    .line 234
    :pswitch_12
    new-instance p1, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, p2}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    return-object p1

    .line 230
    :pswitch_1a
    new-instance p1, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, p2}, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    return-object p1

    .line 232
    :pswitch_22
    new-instance p1, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, p2}, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    return-object p1

    .line 228
    :pswitch_2a
    new-instance p1, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, p2}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    return-object p1

    .line 226
    :pswitch_32
    new-instance p1, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, p2}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    return-object p1

    .line 224
    :pswitch_3a
    new-instance p1, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, p2}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    return-object p1

    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_3a
        :pswitch_32
        :pswitch_2a
        :pswitch_22
        :pswitch_1a
        :pswitch_12
    .end packed-switch
.end method

.method public createConfigSelector(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/SessionHandle;Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;)Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
    .registers 11

    .line 245
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/CapabilitiesProvider;->getCapabilities()Landroid/ranging/RangingCapabilities;

    move-result-object v0

    .line 246
    sget-object v1, Lcom/android/server/ranging/RangingInjector$1;->$SwitchMap$com$android$server$ranging$RangingTechnology:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v1, p1

    packed-switch p1, :pswitch_data_5e

    new-instance p0, Ljava/lang/RuntimeException;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 258
    :pswitch_1a
    new-instance p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    .line 259
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getWifiPdRangingCapabilities()Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    move-result-object p1

    invoke-direct {p0, p3, p4, p1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;-><init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;)V

    return-object p0

    .line 254
    :pswitch_24
    new-instance p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    .line 255
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getBleRssiCapabilities()Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    move-result-object p1

    invoke-direct {p0, p3, p4, p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;-><init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;)V

    return-object p0

    .line 256
    :pswitch_2e
    new-instance p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;

    .line 257
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getRttStationRangingCapabilities()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p1

    invoke-direct {p0, p3, p4, p1}, Lcom/android/server/ranging/rtt/RttStationConfigSelector;-><init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;)V

    return-object p0

    .line 252
    :pswitch_38
    new-instance p0, Lcom/android/server/ranging/rtt/RttConfigSelector;

    .line 253
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getRttRangingCapabilities()Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    move-result-object p1

    invoke-direct {p0, p3, p4, p1}, Lcom/android/server/ranging/rtt/RttConfigSelector;-><init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttRangingCapabilities;)V

    return-object p0

    .line 250
    :pswitch_42
    new-instance p0, Lcom/android/server/ranging/cs/CsConfigSelector;

    .line 251
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getCsCapabilities()Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    move-result-object p1

    invoke-direct {p0, p3, p4, p1}, Lcom/android/server/ranging/cs/CsConfigSelector;-><init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/cs/BleCsRangingCapabilities;)V

    return-object p0

    :pswitch_4c
    move-object p1, v0

    .line 247
    new-instance v0, Lcom/android/server/ranging/uwb/UwbConfigSelector;

    .line 248
    invoke-virtual {p1}, Landroid/ranging/RangingCapabilities;->getUwbCapabilities()Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object v4

    .line 249
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getDeviceType()Lcom/android/server/ranging/oob/packets/DeviceType;

    move-result-object v5

    move-object v3, p2

    move-object v1, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/ranging/uwb/UwbConfigSelector;-><init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/SessionHandle;Landroid/ranging/uwb/UwbRangingCapabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V

    return-object v0

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_4c
        :pswitch_42
        :pswitch_38
        :pswitch_2e
        :pswitch_24
        :pswitch_1a
    .end packed-switch
.end method

.method public enforceRangingPermissionForPreflight(Landroid/content/AttributionSource;)V
    .registers 4

    .line 265
    invoke-virtual {p1}, Landroid/content/AttributionSource;->checkCallingUid()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 269
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v0, "android.permission.RANGING"

    invoke-virtual {p0, v0, p1}, Landroid/permission/PermissionManager;->checkPermissionForPreflight(Ljava/lang/String;Landroid/content/AttributionSource;)I

    move-result p0

    if-nez p0, :cond_11

    return-void

    .line 272
    :cond_11
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Caller does not hold RANGING permission"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 266
    :cond_19
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid attribution source "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 267
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    .line 266
    const-string v1, ", callingUid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAlarmHandler()Landroid/os/Handler;
    .registers 1

    .line 176
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mAlarmHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public getAnyNonPrivilegedAppInAttributionSource(Landroid/content/AttributionSource;)Landroid/content/AttributionSource;
    .registers 4

    :goto_0
    if-eqz p1, :cond_16

    .line 332
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    .line 333
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 334
    invoke-virtual {p0, v0, v1}, Lcom/android/server/ranging/RangingInjector;->isPrivilegedApp(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    return-object p1

    .line 337
    :cond_11
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object p1

    goto :goto_0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;
    .registers 1

    .line 164
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mCapabilitiesProvider:Lcom/android/server/ranging/CapabilitiesProvider;

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .registers 1

    .line 160
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public getDeviceConfigFacade()Lcom/android/server/ranging/DeviceConfigFacade;
    .registers 1

    .line 180
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mDeviceConfigFacade:Lcom/android/server/ranging/DeviceConfigFacade;

    return-object p0
.end method

.method public getDeviceType()Lcom/android/server/ranging/oob/packets/DeviceType;
    .registers 3

    .line 440
    iget-object v0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 441
    const-string v1, "android.hardware.type.watch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 442
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Wearable:Lcom/android/server/ranging/oob/packets/DeviceType$Wearable;

    return-object p0

    .line 443
    :cond_11
    const-string v1, "android.hardware.sensor.hinge_angle"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2e

    const-string v1, "android.hardware.telephony"

    .line 444
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_2e

    .line 447
    :cond_22
    invoke-direct {p0}, Lcom/android/server/ranging/RangingInjector;->isTablet()Z

    move-result p0

    if-eqz p0, :cond_2b

    .line 448
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Tablet:Lcom/android/server/ranging/oob/packets/DeviceType$Tablet;

    return-object p0

    .line 450
    :cond_2b
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Unknown:Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

    return-object p0

    .line 446
    :cond_2e
    :goto_2e
    sget-object p0, Lcom/android/server/ranging/oob/packets/DeviceType;->Phone:Lcom/android/server/ranging/oob/packets/DeviceType$Phone;

    return-object p0
.end method

.method public getDeviceTypePowerRank(Lcom/android/server/ranging/oob/packets/DeviceType;)I
    .registers 2

    .line 463
    sget-object p0, Lcom/android/server/ranging/RangingInjector;->DEVICE_TYPE_POWER_RANK:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getOobController()Lcom/android/server/ranging/oob/OobController;
    .registers 1

    .line 172
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mOobController:Lcom/android/server/ranging/oob/OobController;

    return-object p0
.end method

.method public getRangingServiceManager()Lcom/android/server/ranging/RangingServiceManager;
    .registers 1

    .line 168
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mRangingServiceManager:Lcom/android/server/ranging/RangingServiceManager;

    return-object p0
.end method

.method public getTechnologyRanking()Ljava/util/List;
    .registers 2

    .line 434
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mDeviceConfigFacade:Lcom/android/server/ranging/DeviceConfigFacade;

    invoke-virtual {p0}, Lcom/android/server/ranging/DeviceConfigFacade;->getTechnologyPreferenceList()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/ranging/RangingInjector$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/ranging/RangingInjector$$ExternalSyntheticLambda1;-><init>()V

    .line 435
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 436
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getTelemetryManager()Lcom/android/server/ranging/telemetry/TelemetryManager;
    .registers 1

    .line 184
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mTelemetryManager:Lcom/android/server/ranging/telemetry/TelemetryManager;

    return-object p0
.end method

.method public isAppSignedWithPlatformKey(I)Z
    .registers 3

    .line 344
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v0, 0x3e8

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public isForegroundAppOrService(ILjava/lang/String;)Z
    .registers 5

    .line 364
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 366
    :try_start_4
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/RangingInjector;->getPackageImportance(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/android/server/ranging/RangingInjector;->isForegroundAppOrServiceImportance(I)Z

    move-result p0
    :try_end_c
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_c} :catch_12
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 371
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_10
    move-exception p0

    goto :goto_1f

    :catch_12
    move-exception p0

    .line 368
    :try_start_13
    const-string p1, "RangingInjector"

    const-string p2, "Failed to retrieve the app importance"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1a
    .catchall {:try_start_13 .. :try_end_1a} :catchall_10

    .line 371
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_1f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 372
    throw p0
.end method

.method public isPrivilegedApp(ILjava/lang/String;)Z
    .registers 3

    .line 359
    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/RangingInjector;->isSystemApp(ILjava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_f

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingInjector;->isAppSignedWithPlatformKey(I)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isRangingTechnologyEnabled(Lcom/android/server/ranging/RangingTechnology;)Z
    .registers 2

    .line 429
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getDeviceConfigFacade()Lcom/android/server/ranging/DeviceConfigFacade;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/ranging/DeviceConfigFacade;->getTechnologyPreferenceList()[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 430
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->toString()Ljava/lang/String;

    move-result-object p1

    .line 429
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isRemoteDeviceBluetoothBonded(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 425
    :cond_4
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result p1

    const/16 v0, 0xc

    if-ne p1, v0, :cond_d

    const/4 p0, 0x1

    :cond_d
    return p0
.end method

.method public isRemoteDeviceBluetoothBonded(Ljava/lang/String;)Z
    .registers 5

    .line 407
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 409
    :try_start_4
    iget-object p0, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    const-class v2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/bluetooth/BluetoothManager;

    .line 410
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    .line 411
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p0

    .line 412
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result p0
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_25

    const/16 p1, 0xc

    if-ne p0, p1, :cond_20

    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    .line 414
    :goto_21
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_25
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 415
    throw p0
.end method

.method public isSystemApp(ILjava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 293
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/ranging/RangingInjector;->createPackageContextAsUser(I)Landroid/content/Context;

    move-result-object p0

    .line 294
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 295
    invoke-virtual {p0, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 296
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_f} :catch_16

    and-int/lit16 p0, p0, 0x81

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v0

    :catch_16
    move-exception p0

    .line 301
    const-string p1, "RangingInjector"

    const-string p2, "Failed to get the app info"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public makeRangingShellCommand(Lcom/android/server/ranging/RangingServiceImpl;)Lcom/android/server/ranging/RangingShellCommand;
    .registers 4

    .line 287
    new-instance v0, Lcom/android/server/ranging/RangingShellCommand;

    iget-object v1, p0, Lcom/android/server/ranging/RangingInjector;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, p1, v1}, Lcom/android/server/ranging/RangingShellCommand;-><init>(Lcom/android/server/ranging/RangingInjector;Lcom/android/server/ranging/RangingServiceImpl;Landroid/content/Context;)V

    return-object v0
.end method

.method public resetOverridePackageImportance(Ljava/lang/String;)V
    .registers 2

    .line 399
    sget-object p0, Lcom/android/server/ranging/RangingInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setOverridePackageImportance(Ljava/lang/String;I)V
    .registers 3

    .line 395
    sget-object p0, Lcom/android/server/ranging/RangingInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
