.class public interface abstract Lcom/android/server/TnServiceExFactory$ExFactory;
.super Ljava/lang/Object;
.source "TnServiceExFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/TnServiceExFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ExFactory"
.end annotation


# virtual methods
.method public abstract getDelayRestartServicesManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/IDelayRestartServicesManager;
.end method

.method public abstract getOntimFlipDnd()Lcom/android/server/notification/IOntimFlipDND;
.end method

.method public abstract getTnAudioServiceEx(Lcom/android/server/audio/ITnAudioServiceInner;Landroid/content/Context;)Lcom/android/server/audio/ITnAudioServiceEx;
.end method

.method public abstract getTnAutoStartManager(Lcom/android/server/am/ActivityManagerService;)Lcom/android/server/am/ITnAutoStartManager;
.end method

.method public abstract getTnAutomaticBrightnessControllerEx(Landroid/content/Context;Landroid/os/Handler;)Lcom/android/server/display/ITnAutomaticBrightnessControllerEx;
.end method

.method public abstract getTnBatteryServiceEx(Lcom/android/server/power/ITnBatteryManagerInner;)Lcom/android/server/power/ITnBatteryServiceEx;
.end method

.method public abstract getTnDeviceStorageMonitorServiceEx(Landroid/content/Context;)Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;
.end method

.method public abstract getTnGestureLauncherServiceEx(Landroid/content/Context;)Lcom/android/server/gesture/ITnGestureLauncherServiceEx;
.end method

.method public abstract getTnNotificationManagerServiceEx(Lcom/android/server/notification/ITnNotificationManagerInner;Landroid/content/Context;)Lcom/android/server/notification/ITnNotificationManagerServiceEx;
.end method

.method public abstract getTnPackageManagerServiceEx(Lcom/android/server/pm/ITnPackageManagerInner;Landroid/content/Context;)Lcom/android/server/pm/ITnPackageManagerServiceEx;
.end method

.method public abstract getTnPerformanceService(Landroid/content/Context;)Lcom/android/server/perf/ITnPerformanceService;
.end method

.method public abstract getTnPowerManagerServiceEx(Lcom/android/server/power/ITnPowerManagerInner;)Lcom/android/server/power/ITnPowerManagerServiceEx;
.end method

.method public abstract getTnQuickLaunchPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnQuickLaunchPolicyEx;
.end method

.method public abstract getTnSystemConfigEx()Lcom/android/server/ITnSystemConfigEx;
.end method

.method public abstract getTnTnColorDisplayServiceEx(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/display/color/ColorDisplayService;)Lcom/android/server/display/color/ITnColorDisplayServiceEx;
.end method

.method public abstract getTnWindowManagerPolicyEx(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;
.end method
