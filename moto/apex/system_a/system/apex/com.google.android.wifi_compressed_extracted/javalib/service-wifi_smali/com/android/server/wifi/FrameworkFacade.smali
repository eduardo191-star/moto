.class public Lcom/android/server/wifi/FrameworkFacade;
.super Ljava/lang/Object;
.source "FrameworkFacade.java"


# instance fields
.field private mActivityManager:Landroid/app/ActivityManager;

.field private mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mSettingsPackageName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/android/server/wifi/FrameworkFacade;->mContentResolver:Landroid/content/ContentResolver;

    .line 63
    iput-object v0, p0, Lcom/android/server/wifi/FrameworkFacade;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 64
    iput-object v0, p0, Lcom/android/server/wifi/FrameworkFacade;->mActivityManager:Landroid/app/ActivityManager;

    return-void
.end method

.method private getActivityManager(Landroid/content/Context;)Landroid/app/ActivityManager;
    .registers 3

    .line 89
    iget-object v0, p0, Lcom/android/server/wifi/FrameworkFacade;->mActivityManager:Landroid/app/ActivityManager;

    if-nez v0, :cond_e

    .line 90
    const-string v0, "activity"

    .line 91
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    iput-object p1, p0, Lcom/android/server/wifi/FrameworkFacade;->mActivityManager:Landroid/app/ActivityManager;

    .line 93
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/FrameworkFacade;->mActivityManager:Landroid/app/ActivityManager;

    return-object p0
.end method

.method private getCarrierConfigManager(Landroid/content/Context;)Landroid/telephony/CarrierConfigManager;
    .registers 3

    .line 81
    iget-object v0, p0, Lcom/android/server/wifi/FrameworkFacade;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-nez v0, :cond_e

    .line 82
    const-string v0, "carrier_config"

    .line 83
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    iput-object p1, p0, Lcom/android/server/wifi/FrameworkFacade;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 85
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/FrameworkFacade;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    return-object p0
.end method

.method private getContentResolver(Landroid/content/Context;)Landroid/content/ContentResolver;
    .registers 3

    .line 74
    iget-object v0, p0, Lcom/android/server/wifi/FrameworkFacade;->mContentResolver:Landroid/content/ContentResolver;

    if-nez v0, :cond_a

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/FrameworkFacade;->mContentResolver:Landroid/content/ContentResolver;

    .line 77
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/FrameworkFacade;->mContentResolver:Landroid/content/ContentResolver;

    return-object p0
.end method


# virtual methods
.method public getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    .registers 6

    .line 218
    sget-object p0, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p2, p3, p4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public getAppName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/CharSequence;
    .registers 6

    .line 468
    const-string p0, ""

    .line 470
    :try_start_2
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 471
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p3

    const/4 v1, 0x0

    .line 470
    invoke-virtual {v0, p2, v1, p3}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p2
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_f} :catch_1b

    .line 476
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_1a

    return-object p1

    :cond_1a
    return-object p0

    .line 473
    :catch_1b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to find app name for "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FrameworkFacade"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    .registers 5

    .line 211
    invoke-static {p1, p2, p3, p4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public getConfigWiFiDisableInECBM(Landroid/content/Context;)Z
    .registers 2

    .line 223
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getCarrierConfigManager(Landroid/content/Context;)Landroid/telephony/CarrierConfigManager;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return p1

    .line 227
    :cond_8
    invoke-virtual {p0}, Landroid/telephony/CarrierConfigManager;->getConfig()Landroid/os/PersistableBundle;

    move-result-object p0

    if-nez p0, :cond_f

    return p1

    .line 231
    :cond_f
    const-string p1, "config_wifi_disable_in_ecbm"

    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;)I
    .registers 3

    .line 130
    invoke-static {p1, p2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 4

    .line 114
    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 4

    .line 122
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getContentResolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p2, p3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getMobileRxBytes()J
    .registers 3

    .line 335
    invoke-static {}, Landroid/net/TrafficStats;->getMobileRxBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMobileTxBytes()J
    .registers 3

    .line 328
    invoke-static {}, Landroid/net/TrafficStats;->getMobileTxBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRxBytes(Ljava/lang/String;)J
    .registers 2

    .line 247
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-static {p1}, Landroid/net/TrafficStats;->getRxBytes(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0

    :cond_b
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public getRxPackets(Ljava/lang/String;)J
    .registers 2

    .line 239
    invoke-static {p1}, Landroid/net/TrafficStats;->getRxPackets(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method public getSecureIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 4

    .line 149
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p2, p3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getSecureStringSetting(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 163
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSettingsPackageName(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 358
    iget-object v0, p0, Lcom/android/server/wifi/FrameworkFacade;->mSettingsPackageName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 360
    :cond_5
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.WIFI_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 361
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 363
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    const/high16 v2, 0x110000

    .line 361
    invoke-virtual {p1, v0, v2, v1}, Landroid/content/pm/PackageManager;->queryIntentActivitiesAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_35

    .line 364
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_35

    :cond_27
    const/4 v0, 0x0

    .line 369
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/server/wifi/FrameworkFacade;->mSettingsPackageName:Ljava/lang/String;

    return-object p1

    .line 365
    :cond_35
    :goto_35
    const-string p0, "FrameworkFacade"

    const-string p1, "Failed to resolve wifi settings activity"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;
    .registers 3

    .line 377
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x3e8

    if-nez p0, :cond_e

    .line 378
    new-instance p0, Landroid/os/WorkSource;

    invoke-direct {p0, p1}, Landroid/os/WorkSource;-><init>(I)V

    return-object p0

    .line 379
    :cond_e
    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0, p1, p0}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public getStringSetting(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 142
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getContentResolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTotalRxBytes()J
    .registers 3

    .line 349
    invoke-static {}, Landroid/net/TrafficStats;->getTotalRxBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTotalTxBytes()J
    .registers 3

    .line 342
    invoke-static {}, Landroid/net/TrafficStats;->getTotalTxBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTxBytes(Ljava/lang/String;)J
    .registers 2

    .line 243
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-static {p1}, Landroid/net/TrafficStats;->getTxBytes(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0

    :cond_b
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public getTxPackets(Ljava/lang/String;)J
    .registers 2

    .line 235
    invoke-static {p1}, Landroid/net/TrafficStats;->getTxPackets(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method public getUserContext(Landroid/content/Context;)Landroid/content/Context;
    .registers 3

    .line 100
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public getWifiKeyGrantAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 393
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 396
    :cond_8
    invoke-static {p1, p2, p3}, Landroid/security/KeyChain;->getWifiKeyGrantAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasWifiKeyGrantAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)Z
    .registers 4

    .line 386
    invoke-static {p1, p2, p3}, Landroid/security/KeyChain;->hasWifiKeyGrantAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isAppForeground(Landroid/content/Context;I)Z
    .registers 3

    .line 266
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getActivityManager(Landroid/content/Context;)Landroid/app/ActivityManager;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return p1

    .line 268
    :cond_8
    invoke-virtual {p0, p2}, Landroid/app/ActivityManager;->getUidImportance(I)I

    move-result p0

    const/16 p2, 0xc8

    if-gt p0, p2, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    return p1
.end method

.method public isNiapModeOn(Landroid/content/Context;)Z
    .registers 3

    .line 170
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020040

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    return p0

    .line 174
    :cond_f
    const-class p0, Landroid/app/admin/DevicePolicyManager;

    .line 175
    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/admin/DevicePolicyManager;

    if-nez p0, :cond_2c

    .line 177
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "android.software.device_admin"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 178
    const-string p1, "FrameworkFacade"

    const-string v0, "Error retrieving DPM service"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2c
    if-nez p0, :cond_30

    const/4 p0, 0x0

    return p0

    :cond_30
    const/4 p1, 0x0

    .line 181
    invoke-virtual {p0, p1}, Landroid/app/admin/DevicePolicyManager;->isCommonCriteriaModeEnabled(Landroid/content/ComponentName;)Z

    move-result p0

    return p0
.end method

.method public isRequestFromForegroundApp(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    .line 426
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getActivityManager(Landroid/content/Context;)Landroid/app/ActivityManager;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return p1

    .line 429
    :cond_8
    :try_start_8
    invoke-virtual {p0, p2}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_c} :catch_13

    const/16 p2, 0x64

    if-gt p0, p2, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    return p1

    :catch_13
    move-exception p0

    .line 432
    const-string p2, "FrameworkFacade"

    const-string v0, "Failed to check the app state"

    invoke-static {p2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p1
.end method

.method public isRequestFromForegroundAppOrService(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    .line 407
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getActivityManager(Landroid/content/Context;)Landroid/app/ActivityManager;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return p1

    .line 410
    :cond_8
    :try_start_8
    invoke-virtual {p0, p2}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_c} :catch_13

    const/16 p2, 0x7d

    if-gt p0, p2, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    return p1

    :catch_13
    move-exception p0

    .line 413
    const-string p2, "FrameworkFacade"

    const-string v0, "Failed to check the app state"

    invoke-static {p2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p1
.end method

.method public isVerboseLoggingAlwaysOn(ILcom/android/server/wifi/BuildProperties;)Z
    .registers 3

    if-eqz p1, :cond_2a

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1d

    const/4 p2, 0x2

    if-eq p1, p2, :cond_1c

    .line 458
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Unrecognized config_wifiVerboseLoggingAlwaysOnLevel "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FrameworkFacade"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    :cond_1c
    return p0

    .line 452
    :cond_1d
    invoke-interface {p2}, Lcom/android/server/wifi/BuildProperties;->isUserdebugBuild()Z

    move-result p1

    if-nez p1, :cond_29

    invoke-interface {p2}, Lcom/android/server/wifi/BuildProperties;->isEngBuild()Z

    move-result p1

    if-eqz p1, :cond_2a

    :cond_29
    return p0

    :cond_2a
    :goto_2a
    const/4 p0, 0x0

    return p0
.end method

.method public makeAlertDialogBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .registers 4

    .line 308
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x0

    if-ne p0, v0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    move p0, v1

    .line 310
    :goto_14
    new-instance v0, Landroid/app/AlertDialog$Builder;

    if-eqz p0, :cond_1b

    const v1, 0x10302d1

    .line 311
    :cond_1b
    invoke-direct {v0, p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public makeIpClient(Landroid/content/Context;Ljava/lang/String;Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;)V
    .registers 4

    .line 257
    invoke-static {p1, p2, p3}, Lcom/android/wifi/x/android/net/ip/IpClientUtil;->makeIpClient(Landroid/content/Context;Ljava/lang/String;Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;)V

    return-void
.end method

.method public makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .registers 3

    .line 278
    new-instance p0, Landroid/app/Notification$Builder;

    invoke-direct {p0, p1, p2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object p0
.end method

.method public registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .registers 5

    .line 195
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getContentResolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2, p3, p4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public setIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .registers 4

    .line 107
    invoke-static {p1, p2, p3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public setIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 4

    .line 118
    invoke-direct {p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->getContentResolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p2, p3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public setSecureIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 4

    .line 156
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p2, p3}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public showToast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    const/4 p0, 0x0

    .line 320
    invoke-static {p1, p2, p0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 321
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public startSupplicant()Z
    .registers 1

    .line 286
    :try_start_0
    invoke-static {}, Lcom/android/server/wifi/SupplicantManager;->start()V
    :try_end_3
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p0, 0x1

    return p0

    :catch_5
    const/4 p0, 0x0

    return p0
.end method

.method public stopSupplicant()V
    .registers 1

    .line 297
    invoke-static {}, Lcom/android/server/wifi/SupplicantManager;->stop()V

    return-void
.end method
