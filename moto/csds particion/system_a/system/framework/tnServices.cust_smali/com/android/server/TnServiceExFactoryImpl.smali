.class public Lcom/android/server/TnServiceExFactoryImpl;
.super Ljava/lang/Object;
.source "TnServiceExFactoryImpl.java"

# interfaces
.implements Lcom/android/server/TnServiceExFactory$ExFactory;


# instance fields
.field private mPerfService:Lcom/android/server/perf/ITnPerformanceService;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDelayRestartServicesManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/IDelayRestartServicesManager;
    .registers 3
    .param p1, "ams"    # Lcom/android/server/am/ActivityManagerService;

    .line 160
    new-instance v0, Lcom/android/server/am/DelayRestartServicesManager;

    invoke-direct {v0, p1}, Lcom/android/server/am/DelayRestartServicesManager;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    return-object v0
.end method

.method public getOntimFlipDnd()Lcom/android/server/notification/IOntimFlipDND;
    .registers 2

    .line 186
    new-instance v0, Lcom/android/server/notification/OntimFlipDND;

    invoke-direct {v0}, Lcom/android/server/notification/OntimFlipDND;-><init>()V

    return-object v0
.end method

.method public getTnAudioServiceEx(Lcom/android/server/audio/ITnAudioServiceInner;Landroid/content/Context;)Lcom/android/server/audio/ITnAudioServiceEx;
    .registers 4
    .param p1, "as"    # Lcom/android/server/audio/ITnAudioServiceInner;
    .param p2, "context"    # Landroid/content/Context;

    .line 110
    new-instance v0, Lcom/android/server/audio/TnAudioServiceEx;

    invoke-direct {v0, p1, p2}, Lcom/android/server/audio/TnAudioServiceEx;-><init>(Lcom/android/server/audio/ITnAudioServiceInner;Landroid/content/Context;)V

    return-object v0
.end method

.method public getTnAutoStartManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/ITnAutoStartManager;
    .registers 3
    .param p1, "ams"    # Lcom/android/server/am/ActivityManagerService;

    .line 155
    new-instance v0, Lcom/android/server/am/TnAutoStartManager;

    invoke-direct {v0, p1}, Lcom/android/server/am/TnAutoStartManager;-><init>(Lcom/android/server/am/ActivityManagerService;)V

    return-object v0
.end method

.method public getTnAutomaticBrightnessControllerEx(Landroid/content/Context;Landroid/os/Handler;)Lcom/android/server/display/ITnAutomaticBrightnessControllerEx;
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 126
    new-instance v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;

    invoke-direct {v0, p1, p2}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    return-object v0
.end method

.method public getTnBatteryServiceEx(Lcom/android/server/power/ITnBatteryManagerInner;)Lcom/android/server/power/ITnBatteryServiceEx;
    .registers 3
    .param p1, "inner"    # Lcom/android/server/power/ITnBatteryManagerInner;

    .line 181
    new-instance v0, Lcom/android/server/power/TnBatteryServiceEx;

    invoke-direct {v0, p1}, Lcom/android/server/power/TnBatteryServiceEx;-><init>(Lcom/android/server/power/ITnBatteryManagerInner;)V

    return-object v0
.end method

.method public getTnDeviceStorageMonitorServiceEx(Landroid/content/Context;)Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 118
    new-instance v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;

    invoke-direct {v0, p1}, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getTnGestureLauncherServiceEx(Landroid/content/Context;)Lcom/android/server/gesture/ITnGestureLauncherServiceEx;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 140
    new-instance v0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-direct {v0, p1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getTnNotificationManagerServiceEx(Lcom/android/server/notification/ITnNotificationManagerInner;Landroid/content/Context;)Lcom/android/server/notification/ITnNotificationManagerServiceEx;
    .registers 4
    .param p1, "nms"    # Lcom/android/server/notification/ITnNotificationManagerInner;
    .param p2, "context"    # Landroid/content/Context;

    .line 97
    new-instance v0, Lcom/android/server/notification/TnNotificationManagerServiceEx;

    invoke-direct {v0, p1, p2}, Lcom/android/server/notification/TnNotificationManagerServiceEx;-><init>(Lcom/android/server/notification/ITnNotificationManagerInner;Landroid/content/Context;)V

    return-object v0
.end method

.method public getTnPackageManagerServiceEx(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)Lcom/android/server/pm/ITnPackageManagerServiceEx;
    .registers 4
    .param p1, "pms"    # Lcom/android/server/pm/ITnPackageManagerInner;
    .param p2, "context"    # Landroid/content/Context;

    .line 91
    new-instance v0, Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-direct {v0, p1, p2}, Lcom/android/server/pm/TnPackageManagerServiceEx;-><init>(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)V

    return-object v0
.end method

.method public getTnPerformanceService(Landroid/content/Context;)Lcom/android/server/perf/ITnPerformanceService;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 147
    iget-object v0, p0, Lcom/android/server/TnServiceExFactoryImpl;->mPerfService:Lcom/android/server/perf/ITnPerformanceService;

    if-nez v0, :cond_b

    .line 148
    new-instance v0, Lcom/android/server/perf/TnPerformanceService;

    invoke-direct {v0, p1}, Lcom/android/server/perf/TnPerformanceService;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/TnServiceExFactoryImpl;->mPerfService:Lcom/android/server/perf/ITnPerformanceService;

    .line 151
    :cond_b
    iget-object v0, p0, Lcom/android/server/TnServiceExFactoryImpl;->mPerfService:Lcom/android/server/perf/ITnPerformanceService;

    return-object v0
.end method

.method public getTnPowerManagerServiceEx(Lcom/android/server/power/ITnPowerManagerInner;)Lcom/android/server/power/ITnPowerManagerServiceEx;
    .registers 3
    .param p1, "inner"    # Lcom/android/server/power/ITnPowerManagerInner;

    .line 168
    new-instance v0, Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-direct {v0, p1}, Lcom/android/server/power/TnPowerManagerServiceEx;-><init>(Lcom/android/server/power/ITnPowerManagerInner;)V

    return-object v0
.end method

.method public getTnQuickLaunchPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnQuickLaunchPolicyEx;
    .registers 3
    .param p1, "inner"    # Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 174
    new-instance v0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-direct {v0, p1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;-><init>(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)V

    return-object v0
.end method

.method public getTnSystemConfigEx()Lcom/android/server/ITnSystemConfigEx;
    .registers 2

    .line 192
    new-instance v0, Lcom/android/server/TnSystemConfigEx;

    invoke-direct {v0}, Lcom/android/server/TnSystemConfigEx;-><init>()V

    return-object v0
.end method

.method public getTnTnColorDisplayServiceEx(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/display/color/ColorDisplayService;)Lcom/android/server/display/color/ITnColorDisplayServiceEx;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "colorDisplayService"    # Lcom/android/server/display/color/ColorDisplayService;

    .line 104
    new-instance v0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/display/color/ColorDisplayService;)V

    return-object v0
.end method

.method public getTnWindowManagerPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;
    .registers 3
    .param p1, "inner"    # Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 133
    new-instance v0, Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-direct {v0, p1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;-><init>(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)V

    return-object v0
.end method
