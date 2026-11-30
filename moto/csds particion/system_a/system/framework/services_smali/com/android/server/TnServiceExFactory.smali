.class public Lcom/android/server/TnServiceExFactory;
.super Ljava/lang/Object;
.source "TnServiceExFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/TnServiceExFactory$ExFactory;
    }
.end annotation


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field public static final PERFORMANCE_SERVICE:Ljava/lang/String; = "tnperf"

.field private static volatile obj:Lcom/android/server/TnServiceExFactory$ExFactory;


# direct methods
.method public static synthetic $r8$lambda$CbImObKWYKbOIImGSR60hAMmoWk(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/TnServiceExFactory$ExFactory;)Lcom/android/server/am/ITnAutoStartManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/TnServiceExFactory;->lambda$getTnAutoStartManager$0(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/TnServiceExFactory$ExFactory;)Lcom/android/server/am/ITnAutoStartManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pYUfmGwdU_73wZZ9gQm_jV0D7UA(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/TnServiceExFactory$ExFactory;)Lcom/android/server/am/IDelayRestartServicesManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/TnServiceExFactory;->lambda$getDelayRestartServicesManager$1(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/TnServiceExFactory$ExFactory;)Lcom/android/server/am/IDelayRestartServicesManager;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/TnServiceExFactory;->LOCK:Ljava/lang/Object;

    .line 65
    const/4 v0, 0x0

    sput-object v0, Lcom/android/server/TnServiceExFactory;->obj:Lcom/android/server/TnServiceExFactory$ExFactory;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDelayRestartServicesManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/IDelayRestartServicesManager;
    .registers 4
    .param p0, "ams"    # Lcom/android/server/am/ActivityManagerService;

    .line 182
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 183
    .local v0, "factory":Ljava/util/Optional;, "Ljava/util/Optional<Lcom/android/server/TnServiceExFactory$ExFactory;>;"
    new-instance v1, Lcom/android/server/TnServiceExFactory$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/TnServiceExFactory$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/IDelayRestartServicesManager;

    return-object v1
.end method

.method private static getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;
    .registers 4

    .line 70
    sget-object v0, Lcom/android/server/TnServiceExFactory;->obj:Lcom/android/server/TnServiceExFactory$ExFactory;

    if-eqz v0, :cond_7

    .line 71
    sget-object v0, Lcom/android/server/TnServiceExFactory;->obj:Lcom/android/server/TnServiceExFactory$ExFactory;

    return-object v0

    .line 74
    :cond_7
    sget-object v0, Lcom/android/server/TnServiceExFactory;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 76
    :try_start_a
    const-string v1, "com.android.server.TnServiceExFactoryImpl"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 77
    .local v1, "impl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 78
    .local v2, "object":Ljava/lang/Object;
    instance-of v3, v2, Lcom/android/server/TnServiceExFactory$ExFactory;

    if-eqz v3, :cond_2b

    .line 79
    move-object v3, v2

    check-cast v3, Lcom/android/server/TnServiceExFactory$ExFactory;

    sput-object v3, Lcom/android/server/TnServiceExFactory;->obj:Lcom/android/server/TnServiceExFactory$ExFactory;
    :try_end_26
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_26} :catch_29
    .catch Ljava/lang/NoSuchMethodException; {:try_start_a .. :try_end_26} :catch_29
    .catch Ljava/lang/InstantiationException; {:try_start_a .. :try_end_26} :catch_29
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_26} :catch_29
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a .. :try_end_26} :catch_29
    .catchall {:try_start_a .. :try_end_26} :catchall_27

    goto :goto_2b

    .line 85
    .end local v1    # "impl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "object":Ljava/lang/Object;
    :catchall_27
    move-exception v1

    goto :goto_34

    .line 81
    :catch_29
    move-exception v1

    goto :goto_2c

    .line 84
    :cond_2b
    :goto_2b
    goto :goto_30

    .line 81
    :goto_2c
    nop

    .line 83
    .local v1, "e":Ljava/lang/ReflectiveOperationException;
    :try_start_2d
    invoke-virtual {v1}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 85
    .end local v1    # "e":Ljava/lang/ReflectiveOperationException;
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_27

    .line 86
    sget-object v0, Lcom/android/server/TnServiceExFactory;->obj:Lcom/android/server/TnServiceExFactory$ExFactory;

    return-object v0

    .line 85
    :goto_34
    :try_start_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_27

    throw v1
.end method

.method public static getOntimFlipDnd()Lcom/android/server/notification/IOntimFlipDND;
    .registers 2

    .line 219
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 220
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 221
    invoke-interface {v0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getOntimFlipDnd()Lcom/android/server/notification/IOntimFlipDND;

    move-result-object v1

    return-object v1

    .line 223
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnAudioServiceEx(Lcom/android/server/audio/ITnAudioServiceInner;Landroid/content/Context;)Lcom/android/server/audio/ITnAudioServiceEx;
    .registers 4
    .param p0, "as"    # Lcom/android/server/audio/ITnAudioServiceInner;
    .param p1, "context"    # Landroid/content/Context;

    .line 118
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 119
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 120
    invoke-interface {v0, p0, p1}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnAudioServiceEx(Lcom/android/server/audio/ITnAudioServiceInner;Landroid/content/Context;)Lcom/android/server/audio/ITnAudioServiceEx;

    move-result-object v1

    return-object v1

    .line 122
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnAutoStartManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/ITnAutoStartManager;
    .registers 4
    .param p0, "ams"    # Lcom/android/server/am/ActivityManagerService;

    .line 177
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 178
    .local v0, "factory":Ljava/util/Optional;, "Ljava/util/Optional<Lcom/android/server/TnServiceExFactory$ExFactory;>;"
    new-instance v1, Lcom/android/server/TnServiceExFactory$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/TnServiceExFactory$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/ITnAutoStartManager;

    return-object v1
.end method

.method public static getTnAutomaticBrightnessControllerEx(Landroid/content/Context;Landroid/os/Handler;)Lcom/android/server/display/ITnAutomaticBrightnessControllerEx;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "handler"    # Landroid/os/Handler;

    .line 138
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 139
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 140
    invoke-interface {v0, p0, p1}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnAutomaticBrightnessControllerEx(Landroid/content/Context;Landroid/os/Handler;)Lcom/android/server/display/ITnAutomaticBrightnessControllerEx;

    move-result-object v1

    return-object v1

    .line 142
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnBatteryServiceEx(Lcom/android/server/power/ITnBatteryManagerInner;)Lcom/android/server/power/ITnBatteryServiceEx;
    .registers 3
    .param p0, "inner"    # Lcom/android/server/power/ITnBatteryManagerInner;

    .line 210
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 211
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 212
    invoke-interface {v0, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnBatteryServiceEx(Lcom/android/server/power/ITnBatteryManagerInner;)Lcom/android/server/power/ITnBatteryServiceEx;

    move-result-object v1

    return-object v1

    .line 214
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnColorDisplayServiceEx(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/display/color/ColorDisplayService;)Lcom/android/server/display/color/ITnColorDisplayServiceEx;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "colorDisplayService"    # Lcom/android/server/display/color/ColorDisplayService;

    .line 109
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 110
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 111
    invoke-interface {v0, p0, p1, p2}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnTnColorDisplayServiceEx(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/display/color/ColorDisplayService;)Lcom/android/server/display/color/ITnColorDisplayServiceEx;

    move-result-object v1

    return-object v1

    .line 113
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnDeviceStorageMonitorServiceEx(Landroid/content/Context;)Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 128
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 129
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 130
    invoke-interface {v0, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnDeviceStorageMonitorServiceEx(Landroid/content/Context;)Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;

    move-result-object v1

    return-object v1

    .line 132
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnGestureLauncherServiceEx(Landroid/content/Context;)Lcom/android/server/gesture/ITnGestureLauncherServiceEx;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 159
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 160
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 161
    invoke-interface {v0, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnGestureLauncherServiceEx(Landroid/content/Context;)Lcom/android/server/gesture/ITnGestureLauncherServiceEx;

    move-result-object v1

    return-object v1

    .line 163
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnNotificationManagerServiceEx(Lcom/android/server/notification/ITnNotificationManagerInner;Landroid/content/Context;)Lcom/android/server/notification/ITnNotificationManagerServiceEx;
    .registers 4
    .param p0, "nms"    # Lcom/android/server/notification/ITnNotificationManagerInner;
    .param p1, "context"    # Landroid/content/Context;

    .line 99
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 100
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 101
    invoke-interface {v0, p0, p1}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnNotificationManagerServiceEx(Lcom/android/server/notification/ITnNotificationManagerInner;Landroid/content/Context;)Lcom/android/server/notification/ITnNotificationManagerServiceEx;

    move-result-object v1

    return-object v1

    .line 103
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnPackageManagerServiceEx(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)Lcom/android/server/pm/ITnPackageManagerServiceEx;
    .registers 4
    .param p0, "pms"    # Lcom/android/server/pm/ITnPackageManagerInner;
    .param p1, "context"    # Landroid/content/Context;

    .line 90
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 91
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 92
    invoke-interface {v0, p0, p1}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnPackageManagerServiceEx(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)Lcom/android/server/pm/ITnPackageManagerServiceEx;

    move-result-object v1

    return-object v1

    .line 94
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnPerformanceService(Landroid/content/Context;)Lcom/android/server/perf/ITnPerformanceService;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 169
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 170
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 171
    invoke-interface {v0, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnPerformanceService(Landroid/content/Context;)Lcom/android/server/perf/ITnPerformanceService;

    move-result-object v1

    return-object v1

    .line 173
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnPowerManagerServiceEx(Lcom/android/server/power/ITnPowerManagerInner;)Lcom/android/server/power/ITnPowerManagerServiceEx;
    .registers 3
    .param p0, "inner"    # Lcom/android/server/power/ITnPowerManagerInner;

    .line 190
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 191
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 192
    invoke-interface {v0, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnPowerManagerServiceEx(Lcom/android/server/power/ITnPowerManagerInner;)Lcom/android/server/power/ITnPowerManagerServiceEx;

    move-result-object v1

    return-object v1

    .line 194
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnQuickLaunchPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnQuickLaunchPolicyEx;
    .registers 3
    .param p0, "inner"    # Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 200
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 201
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 202
    invoke-interface {v0, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnQuickLaunchPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnQuickLaunchPolicyEx;

    move-result-object v1

    return-object v1

    .line 204
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnSystemConfigEx()Lcom/android/server/ITnSystemConfigEx;
    .registers 2

    .line 228
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 229
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 230
    invoke-interface {v0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnSystemConfigEx()Lcom/android/server/ITnSystemConfigEx;

    move-result-object v1

    return-object v1

    .line 232
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getTnWindowManagerPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;
    .registers 3
    .param p0, "inner"    # Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 149
    invoke-static {}, Lcom/android/server/TnServiceExFactory;->getImplObject()Lcom/android/server/TnServiceExFactory$ExFactory;

    move-result-object v0

    .line 150
    .local v0, "factoryObj":Lcom/android/server/TnServiceExFactory$ExFactory;
    if-eqz v0, :cond_b

    .line 151
    invoke-interface {v0, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnWindowManagerPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v1

    return-object v1

    .line 153
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method private static synthetic lambda$getDelayRestartServicesManager$1(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/TnServiceExFactory$ExFactory;)Lcom/android/server/am/IDelayRestartServicesManager;
    .registers 3
    .param p0, "ams"    # Lcom/android/server/am/ActivityManagerService;
    .param p1, "exFactory"    # Lcom/android/server/TnServiceExFactory$ExFactory;

    .line 183
    invoke-interface {p1, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getDelayRestartServicesManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/IDelayRestartServicesManager;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$getTnAutoStartManager$0(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/TnServiceExFactory$ExFactory;)Lcom/android/server/am/ITnAutoStartManager;
    .registers 3
    .param p0, "ams"    # Lcom/android/server/am/ActivityManagerService;
    .param p1, "exFactory"    # Lcom/android/server/TnServiceExFactory$ExFactory;

    .line 178
    invoke-interface {p1, p0}, Lcom/android/server/TnServiceExFactory$ExFactory;->getTnAutoStartManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/ITnAutoStartManager;

    move-result-object v0

    return-object v0
.end method
