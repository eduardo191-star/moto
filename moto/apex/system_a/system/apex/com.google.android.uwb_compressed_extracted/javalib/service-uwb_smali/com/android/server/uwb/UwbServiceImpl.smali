.class public Lcom/android/server/uwb/UwbServiceImpl;
.super Landroid/uwb/IUwbAdapter$Stub;
.source "UwbServiceImpl.java"


# static fields
.field public static final INITIALIZATION_RETRY_TIMEOUT_MS:I = 0x2710

.field public static final SETTINGS_SATELLITE_MODE_ENABLED:Ljava/lang/String; = "satellite_mode_enabled"

.field public static final SETTINGS_SATELLITE_MODE_RADIOS:Ljava/lang/String; = "satellite_mode_radios"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mInitializationFailureListener:Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private final mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

.field private final mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

.field private mUwbUserRestricted:Z


# direct methods
.method public static synthetic $r8$lambda$4M0lOI1vbUtWuROvewFDfyKXLhw(Lcom/android/server/uwb/UwbServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->lambda$new$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$T6cwH5EyYWl8x-AaHACdy9dVGdY(Lcom/android/server/uwb/UwbServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceImpl;->lambda$handleUserUnlock$3(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YbHkE047wy9_KOKQ1OXRUaAdi50(Lcom/android/server/uwb/UwbServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$fz3HRRwcIQy5iJ6seFtIfWaon8Y(Lcom/android/server/uwb/UwbServiceImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceImpl;->lambda$handleUserSwitch$2(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceImpl;)Lcom/android/server/uwb/UwbInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleAirplaneOrSatelliteModeEvent(Lcom/android/server/uwb/UwbServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->handleAirplaneOrSatelliteModeEvent()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misSatelliteModeSensitive(Lcom/android/server/uwb/UwbServiceImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isSatelliteModeSensitive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monUserRestrictionsChanged(Lcom/android/server/uwb/UwbServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->onUserRestrictionsChanged()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;)V
    .registers 3

    .line 105
    invoke-direct {p0}, Landroid/uwb/IUwbAdapter$Stub;-><init>()V

    .line 106
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mContext:Landroid/content/Context;

    .line 107
    iput-object p2, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 108
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbInjector;->getUwbSettingsStore()Lcom/android/server/uwb/UwbSettingsStore;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    .line 109
    invoke-virtual {p2}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    .line 110
    new-instance p2, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/UwbServiceImpl;)V

    iput-object p2, p0, Lcom/android/server/uwb/UwbServiceImpl;->mInitializationFailureListener:Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;

    .line 124
    invoke-virtual {p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->addInitializationFailureListener(Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;)V

    .line 125
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbUserRestricted()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbUserRestricted:Z

    return-void
.end method

.method private dumpPowerStats(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 179
    const-string p1, "---- PowerStats ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 181
    :try_start_6
    invoke-virtual {p0, p3}, Lcom/android/server/uwb/UwbServiceImpl;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p3

    .line 182
    invoke-static {p3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object p3

    if-nez p3, :cond_18

    .line 184
    const-string p0, "Spec info is empty. Fail to get power stats."

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    :catch_16
    move-exception p0

    goto :goto_36

    .line 187
    :cond_18
    invoke-virtual {p3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->hasPowerStatsSupport()Z

    move-result p3

    if-eqz p3, :cond_30

    .line 188
    iget-object p3, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p3}, Lcom/android/server/uwb/UwbInjector;->getNativeUwbManager()Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object p3

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceImpl;->getDefaultChipId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->getPowerStats(Ljava/lang/String;)Lcom/android/server/uwb/info/UwbPowerStats;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_3e

    .line 190
    :cond_30
    const-string p0, "power stats query is not supported"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_35} :catch_16

    goto :goto_3e

    .line 193
    :goto_36
    const-string p3, "Exception while getting power stats."

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0, p2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 196
    :goto_3e
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private enforceUwbPrivilegedPermission()V
    .registers 3

    .line 200
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.UWB_PRIVILEGED"

    const-string v1, "UwbService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private handleAirplaneOrSatelliteModeEvent()V
    .registers 3

    .line 762
    :try_start_0
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbEnabled()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbServiceCore;->setEnabled(Z)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 764
    const-string v0, "UwbServiceImpl"

    const-string v1, "Unable to set UWB Adapter state."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private isAirplaneModeOn()Z
    .registers 3

    .line 667
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isAirplaneModeSensitive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 668
    :cond_8
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v0, "airplane_mode_on"

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_14

    return v0

    :cond_14
    return v1
.end method

.method private isAirplaneModeSensitive()Z
    .registers 3

    .line 659
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 660
    :cond_8
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v0, "airplane_mode_radios"

    .line 661
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1d

    .line 662
    const-string v0, "uwb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 p0, 0x0

    return p0

    :cond_1d
    :goto_1d
    return v1
.end method

.method private isSatelliteModeOn()Z
    .registers 3

    .line 681
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isSatelliteModeSensitive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 682
    :cond_8
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v0, "satellite_mode_enabled"

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_14

    return v0

    :cond_14
    return v1
.end method

.method private isSatelliteModeSensitive()Z
    .registers 3

    .line 673
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 674
    :cond_8
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v0, "satellite_mode_radios"

    .line 675
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 676
    const-string v0, "uwb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1b

    goto :goto_1c

    :cond_1b
    return v1

    :cond_1c
    :goto_1c
    const/4 p0, 0x1

    return p0
.end method

.method private isUwbEnabled()Z
    .registers 2

    .line 706
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbToggleEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isAirplaneModeOn()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isSatelliteModeOn()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 707
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbUserRestricted()Z

    move-result p0

    if-nez p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private isUwbFirstToggleDone()Z
    .registers 2

    .line 647
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    sget-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_FIRST_TOGGLE_DONE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSettingsStore;->get(Lcom/android/server/uwb/UwbSettingsStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private isUwbToggleEnabled()Z
    .registers 2

    .line 655
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    sget-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_TOGGLE_STATE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbSettingsStore;->get(Lcom/android/server/uwb/UwbSettingsStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private isUwbUserRestricted()Z
    .registers 4

    .line 688
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 692
    :cond_8
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 694
    :try_start_c
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/UserManager;->getUserRestrictions()Landroid/os/Bundle;

    move-result-object p0

    const-string v2, "no_ultra_wideband_radio"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_20

    .line 697
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_20
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 698
    throw p0
.end method

.method private synthetic lambda$handleUserSwitch$2(I)V
    .registers 4

    .line 782
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Handle user switch "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbConfigStore()Lcom/android/server/uwb/UwbConfigStore;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->handleUserSwitch(I)V

    return-void
.end method

.method private synthetic lambda$handleUserUnlock$3(I)V
    .registers 4

    .line 789
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Handle user unlock "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbConfigStore()Lcom/android/server/uwb/UwbConfigStore;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->handleUserUnlock(I)V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 115
    :try_start_0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->restart()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 117
    const-string v0, "UwbServiceImpl"

    const-string v1, "Unable to restart UWB"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$new$1()V
    .registers 5

    .line 111
    const-string v0, "UwbServiceImpl"

    const-string v1, "Initialization failed, retry initialization after 10000ms"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/UwbServiceImpl;)V

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 122
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mInitializationFailureListener:Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbServiceCore;->removeInitializationFailureListener(Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;)V

    return-void
.end method

.method private onUserRestrictionsChanged()V
    .registers 3

    .line 205
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbUserRestricted:Z

    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbUserRestricted()Z

    move-result v1

    if-ne v0, v1, :cond_9

    return-void

    .line 209
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Disallow UWB user restriction changed from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbUserRestricted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbUserRestricted:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbUserRestricted:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbUserRestricted:Z

    .line 214
    :try_start_35
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbEnabled()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbServiceCore;->setEnabled(Z)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    move-exception p0

    .line 216
    const-string v0, "Unable to set UWB Adapter state."

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private persistUwbFirstToggleDone()V
    .registers 3

    .line 651
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    sget-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_FIRST_TOGGLE_DONE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/UwbSettingsStore;->put(Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private persistUwbToggleState(Z)V
    .registers 3

    .line 643
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    sget-object v0, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_TOGGLE_STATE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/UwbSettingsStore;->put(Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private registerAirplaneModeReceiver()V
    .registers 5

    .line 711
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isAirplaneModeSensitive()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 712
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/uwb/UwbServiceImpl$1;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/UwbServiceImpl$1;-><init>(Lcom/android/server/uwb/UwbServiceImpl;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    .line 723
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getHandler()Landroid/os/Handler;

    move-result-object p0

    const/4 v3, 0x0

    .line 712
    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    :cond_1e
    return-void
.end method

.method private registerSatelliteModeReceiver()V
    .registers 5

    .line 728
    const-string v0, "satellite_mode_enabled"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_10

    .line 730
    const-string p0, "UwbServiceImpl"

    const-string v0, "satellite mode key does not exist in Settings"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 733
    :cond_10
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    new-instance v2, Lcom/android/server/uwb/UwbServiceImpl$2;

    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    .line 736
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbServiceCore;->getHandler()Landroid/os/Handler;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/android/server/uwb/UwbServiceImpl$2;-><init>(Lcom/android/server/uwb/UwbServiceImpl;Landroid/os/Handler;)V

    const/4 p0, 0x0

    .line 733
    invoke-virtual {v1, v0, p0, v2}, Lcom/android/server/uwb/UwbInjector;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private registerUserRestrictionsReceiver()V
    .registers 5

    .line 748
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/uwb/UwbServiceImpl$3;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/UwbServiceImpl$3;-><init>(Lcom/android/server/uwb/UwbServiceImpl;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.os.action.USER_RESTRICTIONS_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    .line 757
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getHandler()Landroid/os/Handler;

    move-result-object p0

    const/4 v3, 0x0

    .line 748
    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private validateChipId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_1f

    .line 769
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1f

    .line 773
    :cond_9
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceImpl;->getChipIds()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    return-object p1

    .line 774
    :cond_14
    const-string p0, "invalid chipId: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 770
    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceImpl;->getDefaultChipId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 373
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 374
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->addControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public addServiceProfile(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;
    .registers 2

    .line 565
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 566
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;

    move-result-object p1

    .line 567
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 568
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object p0

    .line 569
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/profile/ServiceProfile;->getServiceID()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->addServiceProfile(I)Ljava/util/Optional;

    move-result-object p0

    .line 570
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;

    invoke-direct {p1}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;-><init>()V

    .line 571
    invoke-virtual {p1, p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;->setServiceInstanceID(Ljava/util/Optional;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;

    move-result-object p0

    .line 572
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;

    move-result-object p0

    .line 573
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public clearSessions(Landroid/content/AttributionSource;)V
    .registers 2

    .line 359
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 360
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->clearSessions(Landroid/content/AttributionSource;)V

    return-void
.end method

.method public closeLogicalLink(Landroid/uwb/SessionHandle;I)V
    .registers 3

    .line 481
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 482
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->closeLogicalLink(Landroid/uwb/SessionHandle;I)V

    return-void
.end method

.method public closeRanging(Landroid/uwb/SessionHandle;)V
    .registers 2

    .line 353
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 354
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->closeRanging(Landroid/uwb/SessionHandle;)V

    return-void
.end method

.method public createLogicalLink(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;)V
    .registers 3

    .line 472
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 473
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->createLogicalLink(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;)V

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 152
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2c

    .line 154
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Permission Denial: can\'t dump UwbService from from pid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 155
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 154
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 159
    :cond_2c
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/uwb/UwbSettingsStore;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 160
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 161
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbMetrics()Lcom/android/server/uwb/UwbMetrics;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/uwb/UwbMetrics;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 162
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 163
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/uwb/UwbServiceCore;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 164
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 165
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbSessionManager()Lcom/android/server/uwb/UwbSessionManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/uwb/UwbSessionManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 167
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbCountryCode()Lcom/android/server/uwb/UwbCountryCode;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/uwb/UwbCountryCode;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 168
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 169
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbConfigStore()Lcom/android/server/uwb/UwbConfigStore;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/uwb/UwbConfigStore;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 170
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 171
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_86

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result v0

    if-eqz v0, :cond_86

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    .line 173
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_86

    .line 174
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/UwbServiceImpl;->dumpPowerStats(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    :cond_86
    return-void
.end method

.method public declared-synchronized getAdapterState()I
    .registers 2

    monitor-enter p0

    .line 443
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public getAdfCertificateAndInfo(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;
    .registers 2

    .line 606
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 608
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Not implemented"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAdfProvisioningAuthorities(Landroid/os/PersistableBundle;)Landroid/os/PersistableBundle;
    .registers 2

    .line 598
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 600
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Not implemented"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAllServiceProfiles()Landroid/os/PersistableBundle;
    .registers 2

    .line 590
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 592
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Not implemented"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getChipIds()Ljava/util/List;
    .registers 3

    .line 548
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 549
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipInfos()Ljava/util/List;

    move-result-object p0

    .line 550
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 551
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;

    .line 552
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->getChipId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_2a
    return-object v0
.end method

.method public getChipInfos()Ljava/util/List;
    .registers 3

    .line 537
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 538
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipInfos()Ljava/util/List;

    move-result-object p0

    .line 539
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 540
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;

    .line 541
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/multichip/ChipInfoParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_2a
    return-object v0
.end method

.method public getDefaultChipId()Ljava/lang/String;
    .registers 1

    .line 559
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 560
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getDefaultChipId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLogicalLinkCreationParams(Landroid/uwb/SessionHandle;I)Landroid/uwb/LogicalLinkConnectionParams;
    .registers 3

    .line 491
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 492
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->getLogicalLinkCreationParams(Landroid/uwb/SessionHandle;I)Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object p0

    return-object p0
.end method

.method public getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;
    .registers 2

    .line 300
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 301
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceImpl;->validateChipId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 302
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public getTimestampResolutionNanos(Ljava/lang/String;)J
    .registers 2

    .line 291
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 292
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceImpl;->validateChipId(Ljava/lang/String;)Ljava/lang/String;

    .line 295
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getTimestampResolutionNanos()J

    move-result-wide p0

    return-wide p0
.end method

.method public declared-synchronized getUwbActivityEnergyInfoAsync(Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V
    .registers 5

    const-string v0, "getUwbActivityEnergyInfoAsync uid="

    monitor-enter p0

    .line 797
    :try_start_3
    const-string v1, "UwbServiceImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 799
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore;->reportUwbActivityEnergyInfo(Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_22

    .line 800
    monitor-exit p0

    return-void

    :catchall_22
    move-exception p1

    :try_start_23
    monitor-exit p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p1
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 12

    .line 631
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbInjector;->makeUwbShellCommand(Lcom/android/server/uwb/UwbServiceImpl;)Lcom/android/server/uwb/UwbShellCommand;

    move-result-object v1

    .line 632
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    .line 633
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    move-object v2, p0

    move-object v6, p4

    .line 632
    invoke-virtual/range {v1 .. v6}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public handleUserSwitch(I)V
    .registers 4

    .line 781
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/UwbServiceImpl;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public handleUserUnlock(I)V
    .registers 4

    .line 788
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/UwbServiceImpl;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public initialize()V
    .registers 3

    .line 132
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->registerAirplaneModeReceiver()V

    .line 133
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->registerSatelliteModeReceiver()V

    .line 134
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->registerUserRestrictionsReceiver()V

    .line 135
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSettingsStore;->initialize()V

    .line 136
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->initialize()V

    .line 137
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbCountryCode()Lcom/android/server/uwb/UwbCountryCode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbCountryCode;->initialize()V

    .line 138
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUciLogModeStore()Lcom/android/server/uwb/UciLogModeStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UciLogModeStore;->initialize()V

    .line 140
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbEnabled()Z

    move-result v0

    if-eqz v0, :cond_42

    .line 141
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/DeviceConfigFacade;->isUwbDisabledUntilFirstToggle()Z

    move-result v1

    if-eqz v1, :cond_42

    .line 142
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbFirstToggleDone()Z

    move-result v1

    if-nez v1, :cond_42

    const/4 v0, 0x0

    .line 147
    :cond_42
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbServiceCore;->setEnabled(Z)V

    return-void
.end method

.method public declared-synchronized isHwEnableRequested(Landroid/content/AttributionSource;)Z
    .registers 3

    monitor-enter p0

    .line 518
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isHwIdleTurnOffEnabled()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 521
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore;->isHwEnableRequested(Landroid/content/AttributionSource;)Z

    move-result p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    monitor-exit p0

    return p1

    :catchall_15
    move-exception p1

    goto :goto_1f

    .line 519
    :cond_17
    :try_start_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Hw Idle turn off not enabled"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 521
    :goto_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_15

    throw p1
.end method

.method public declared-synchronized isHwIdleTurnOffEnabled()Z
    .registers 2

    monitor-enter p0

    .line 512
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isHwIdleTurnOffEnabled()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return v0

    :catchall_d
    move-exception v0

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v0
.end method

.method public openRanging(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/PersistableBundle;Ljava/lang/String;)V
    .registers 7

    .line 321
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 322
    invoke-direct {p0, p5}, Lcom/android/server/uwb/UwbServiceImpl;->validateChipId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 323
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbInjector;->enforceUwbRangingPermissionForPreflight(Landroid/content/AttributionSource;)V

    .line 324
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/uwb/UwbServiceCore;->openRanging(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/PersistableBundle;Ljava/lang/String;)V

    return-void
.end method

.method public pause(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 385
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 386
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->pause(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public provisionProfileAdfByScript(Landroid/os/PersistableBundle;Landroid/uwb/IUwbAdfProvisionStateCallbacks;)V
    .registers 3

    .line 614
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 616
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Not implemented"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public queryLogicalLinkMaxDataSizeBytes(Landroid/uwb/SessionHandle;I)I
    .registers 3

    .line 437
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 438
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->queryLogicalLinkMaxDataSizeBytes(Landroid/uwb/SessionHandle;I)I

    move-result p0

    return p0
.end method

.method public queryMaxDataSizeBytes(Landroid/uwb/SessionHandle;)I
    .registers 3

    .line 425
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 428
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 429
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->queryMaxDataSizeBytes(Landroid/uwb/SessionHandle;)I

    move-result p0

    return p0

    .line 426
    :cond_10
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public queryUwbsTimestampMicros()J
    .registers 3

    .line 308
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 311
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 312
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->queryUwbsTimestampMicros()J

    move-result-wide v0

    return-wide v0

    .line 309
    :cond_10
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public reconfigureRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 341
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 342
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->reconfigureRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public registerAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V
    .registers 2

    .line 223
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 224
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->registerAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V

    return-void
.end method

.method public registerChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V
    .registers 4

    .line 246
    const-string v0, "UwbServiceImpl"

    const-string v1, "Register channel usage callback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 248
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->registerChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V

    return-void
.end method

.method public registerOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V
    .registers 4

    .line 270
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 273
    const-string v0, "UwbServiceImpl"

    const-string v1, "Register Oem Extension callback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 275
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->registerOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V

    return-void

    .line 271
    :cond_16
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public registerVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V
    .registers 4

    .line 230
    const-string v0, "UwbServiceImpl"

    const-string v1, "Register the callback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 232
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->registerVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V

    return-void
.end method

.method public removeControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 379
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 380
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->removeControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public removeProfileAdf(Landroid/os/PersistableBundle;)I
    .registers 2

    .line 621
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 623
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Not implemented"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeServiceProfile(Landroid/os/PersistableBundle;)I
    .registers 3

    .line 578
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 579
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;

    move-result-object p1

    .line 580
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->getServiceInstanceID()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 581
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 582
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;

    move-result-object p0

    .line 583
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/profile/UuidBundleWrapper;->getServiceInstanceID()Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/UUID;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->removeServiceProfile(Ljava/util/UUID;)I

    move-result p0

    return p0

    :cond_26
    const/4 p0, 0x2

    return p0
.end method

.method public declared-synchronized requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V
    .registers 5

    monitor-enter p0

    .line 528
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 529
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isHwIdleTurnOffEnabled()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 532
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/uwb/UwbServiceCore;->requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 533
    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    goto :goto_21

    .line 530
    :cond_19
    :try_start_19
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Hw Idle turn off not enabled"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 533
    :goto_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_17

    throw p1
.end method

.method public resume(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 391
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 392
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->resume(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public sendData(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 5

    .line 398
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 399
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/UwbServiceCore;->sendData(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    return-void
.end method

.method public declared-synchronized sendVendorUciMessage(III[B)I
    .registers 11

    monitor-enter p0

    .line 366
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 368
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceImpl;->getDefaultChipId()Ljava/lang/String;

    move-result-object v5

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/uwb/UwbServiceCore;->sendVendorUciMessage(III[BLjava/lang/String;)I

    move-result p1
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    monitor-exit p0

    return p1

    :catchall_14
    move-exception v0

    move-object p1, v0

    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_14

    throw p1
.end method

.method public setDataTransferPhaseConfig(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 406
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->dataTransferPhaseConfig()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 409
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 410
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->setDataTransferPhaseConfig(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 407
    :cond_17
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public declared-synchronized setEnabled(Z)V
    .registers 3

    monitor-enter p0

    .line 496
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 497
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isUwbDisabledUntilFirstToggle()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 498
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->persistUwbFirstToggleDone()V

    goto :goto_16

    :catchall_14
    move-exception p1

    goto :goto_33

    .line 500
    :cond_16
    :goto_16
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceImpl;->persistUwbToggleState(Z)V

    .line 503
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_14

    .line 507
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    if-nez p1, :cond_2a

    .line 504
    :try_start_21
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbToggleEnabled()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore;->setEnabled(Z)V
    :try_end_28
    .catchall {:try_start_21 .. :try_end_28} :catchall_14

    .line 505
    monitor-exit p0

    return-void

    .line 507
    :cond_2a
    :try_start_2a
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->isUwbEnabled()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore;->setEnabled(Z)V
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_14

    .line 508
    monitor-exit p0

    return-void

    :goto_33
    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_14

    throw p1
.end method

.method public setHybridSessionControleeConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 459
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 462
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 463
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->setHybridSessionControleeConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 460
    :cond_f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public setHybridSessionControllerConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 449
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 452
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 453
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->setHybridSessionControllerConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 450
    :cond_f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 334
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 335
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public stopRanging(Landroid/uwb/SessionHandle;)V
    .registers 2

    .line 347
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 348
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->stopRanging(Landroid/uwb/SessionHandle;)V

    return-void
.end method

.method public unregisterAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V
    .registers 2

    .line 263
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 264
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->unregisterAdapterStateCallbacks(Landroid/uwb/IUwbAdapterStateCallbacks;)V

    return-void
.end method

.method public unregisterChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V
    .registers 4

    .line 254
    const-string v0, "UwbServiceImpl"

    const-string v1, "Unregister channel usage callback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 256
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->unregisterChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V

    return-void
.end method

.method public unregisterOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V
    .registers 4

    .line 281
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 284
    const-string v0, "UwbServiceImpl"

    const-string v1, "Unregister Oem Extension callback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 286
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->unregisterOemExtensionCallback(Landroid/uwb/IUwbOemExtensionCallback;)V

    return-void

    .line 282
    :cond_16
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public unregisterVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V
    .registers 4

    .line 238
    const-string v0, "UwbServiceImpl"

    const-string v1, "Unregister the callback"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 240
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->unregisterVendorExtensionCallback(Landroid/uwb/IUwbVendorUciCallback;)V

    return-void
.end method

.method public updatePose(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 638
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 639
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->updatePose(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public updateRangingRoundsDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 416
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 419
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceImpl;->enforceUwbPrivilegedPermission()V

    .line 420
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore;->rangingRoundsUpdateDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    return-void

    .line 417
    :cond_f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
