.class public Lcom/android/server/wifi/WifiSettingsStore;
.super Ljava/lang/Object;
.source "WifiSettingsStore.java"


# static fields
.field public static final APM_DISABLED:I = 0x0

.field public static final APM_ENABLED:I = 0x1

.field public static final APM_WIFI_ENABLED_NOTIFICATION:Ljava/lang/String; = "apm_wifi_enabled_notification"

.field public static final APM_WIFI_NOTIFICATION:Ljava/lang/String; = "apm_wifi_notification"

.field public static final BLUETOOTH_APM_STATE:Ljava/lang/String; = "bluetooth_apm_state"

.field public static final BT_REMAINS_ON_IN_APM:I = 0x1

.field public static final BT_TURNS_OFF_IN_APM:I = 0x0

.field public static final NOTIFICATION_NOT_SHOWN:I = 0x0

.field public static final NOTIFICATION_SHOWN:I = 0x1

.field public static final WIFI_APM_STATE:Ljava/lang/String; = "wifi_apm_state"

.field public static final WIFI_DISABLED:I = 0x0

.field public static final WIFI_DISABLED_APM_ON:I = 0x3

.field public static final WIFI_ENABLED:I = 0x1

.field public static final WIFI_ENABLED_APM_OVERRIDE:I = 0x2

.field public static final WIFI_REMAINS_ON_IN_APM:I = 0x1

.field public static final WIFI_TURNS_OFF_IN_APM:I


# instance fields
.field private mAirplaneModeOn:Z

.field private mApmEnabledTimeSinceBootMillis:J

.field private final mApmEnhancementHelpLink:Ljava/lang/String;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mIsWifiOnAfterEnteringApm:Z

.field private mIsWifiOnBeforeEnteringApm:Z

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private mPersistWifiState:I

.field private mSatelliteModeOn:Z

.field private final mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private mUserToggledWifiAfterEnteringApmWithinMinute:Z

.field private mUserToggledWifiDuringApm:Z

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$DPpM_Ja8HrUC9ERA6xkgLTEkqkk(Lcom/android/server/wifi/WifiSettingsStore;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->lambda$handleWifiToggled$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$qlz8q35tWGmtrSkvZTS5uGpAAMA(Lcom/android/server/wifi/WifiSettingsStore;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->lambda$handleAirplaneModeToggled$1()V

    return-void
.end method

.method constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;)V
    .registers 11

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 129
    iput v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I

    .line 132
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    .line 135
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnBeforeEnteringApm:Z

    .line 138
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnAfterEnteringApm:Z

    .line 141
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiDuringApm:Z

    .line 144
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiAfterEnteringApmWithinMinute:Z

    const-wide/16 v0, 0x0

    .line 147
    iput-wide v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mApmEnabledTimeSinceBootMillis:J

    .line 164
    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    .line 165
    iput-object p2, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 166
    iput-object p3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 167
    iput-object p4, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 168
    iput-object p5, p0, Lcom/android/server/wifi/WifiSettingsStore;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 169
    iput-object p6, p0, Lcom/android/server/wifi/WifiSettingsStore;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 170
    iput-object p7, p0, Lcom/android/server/wifi/WifiSettingsStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 171
    iput-object p8, p0, Lcom/android/server/wifi/WifiSettingsStore;->mClock:Lcom/android/server/wifi/Clock;

    .line 172
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedAirplaneModeOn()Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    .line 173
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiState()I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I

    const p2, 0x7f080003

    .line 174
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mApmEnhancementHelpLink:Ljava/lang/String;

    .line 175
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedSatelliteModeOn()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSatelliteModeOn:Z

    return-void
.end method

.method private getPersistedAirplaneModeOn()Z
    .registers 4

    .line 477
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_13

    return v0

    :cond_13
    return v2
.end method

.method private getPersistedIsSatelliteModeSensitive()Z
    .registers 3

    .line 507
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    const-string v1, "satellite_mode_radios"

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getStringSetting(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 509
    const-string v0, "wifi"

    .line 510
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private getPersistedSatelliteModeOn()Z
    .registers 4

    .line 515
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedIsSatelliteModeSensitive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 516
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    const-string v2, "satellite_mode_enabled"

    invoke-virtual {v0, p0, v2, v1}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_16

    return v0

    :cond_16
    return v1
.end method

.method private getPersistedScanAlwaysAvailable()Z
    .registers 2

    .line 482
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_ALWAYS_AVAILABLE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private getPersistedWifiMultiInternetMode()I
    .registers 2

    .line 502
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_MULTI_INTERNET_MODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getPersistedWifiPasspointEnabled()Z
    .registers 2

    .line 492
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_PASSPOINT_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private getPersistedWifiScanThrottleEnabled()Z
    .registers 2

    .line 497
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_THROTTLE_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private getPersistedWifiScoringEnabled()Z
    .registers 2

    .line 487
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCORING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private getPersistedWifiState()I
    .registers 4

    .line 467
    const-string v0, "wifi_on"

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 469
    :try_start_8
    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    invoke-virtual {v2, v1, v0}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_e
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_8 .. :try_end_e} :catch_f

    return p0

    .line 471
    :catch_f
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/android/server/wifi/FrameworkFacade;->setIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return v2
.end method

.method private getUserSecureIntegerSetting(Ljava/lang/String;I)I
    .registers 5

    .line 179
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getUserContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 180
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/FrameworkFacade;->getSecureIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private isAirplaneSensitive()Z
    .registers 3

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    const-string v1, "airplane_mode_radios"

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getStringSetting(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_17

    .line 454
    const-string v0, "wifi"

    .line 455
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    const/4 p0, 0x1

    return p0
.end method

.method private isAirplaneToggleable()Z
    .registers 3

    .line 460
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    const-string v1, "airplane_mode_toggleable_radios"

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getStringSetting(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 462
    const-string v0, "wifi"

    .line 463
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private isBluetoothEnabledOnApm()Z
    .registers 5

    .line 387
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "bluetooth_on"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "bluetooth_apm_state"

    .line 389
    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/WifiSettingsStore;->getUserSecureIntegerSetting(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1b

    return v0

    :cond_1b
    return v3
.end method

.method private synthetic lambda$handleAirplaneModeToggled$1()V
    .registers 3

    const v0, 0x7f080002

    const v1, 0x7f080001

    .line 324
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiSettingsStore;->showNotification(II)V

    return-void
.end method

.method private synthetic lambda$handleWifiToggled$0()V
    .registers 3

    const v0, 0x7f08005d

    const v1, 0x7f08005c

    .line 270
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiSettingsStore;->showNotification(II)V

    return-void
.end method

.method private persistScanAlwaysAvailableState(Z)V
    .registers 3

    .line 431
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_ALWAYS_AVAILABLE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 432
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 431
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private persistWifiMultiInternetMode(I)V
    .registers 3

    .line 446
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_MULTI_INTERNET_MODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 447
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 446
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private persistWifiPasspointEnabledState(Z)V
    .registers 3

    .line 441
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_PASSPOINT_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 442
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 441
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private persistWifiScoringEnabledState(Z)V
    .registers 3

    .line 436
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCORING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 437
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 436
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private persistWifiState(I)V
    .registers 4

    .line 425
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 426
    iput p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I

    .line 427
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    const-string v1, "wifi_on"

    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/wifi/FrameworkFacade;->setIntegerSetting(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method private setUserSecureIntegerSetting(Ljava/lang/String;I)V
    .registers 5

    .line 184
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getUserContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 185
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/FrameworkFacade;->setSecureIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)Z

    return-void
.end method

.method private showNotification(II)V
    .registers 8

    .line 231
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 234
    :cond_b
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mApmEnhancementHelpLink:Ljava/lang/String;

    .line 235
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 236
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 237
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v3, 0x0

    const/high16 v4, 0xc000000

    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/android/server/wifi/FrameworkFacade;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 240
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 241
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 242
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    const-string v3, "APM_ALERTS"

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v2, 0x1

    .line 244
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 245
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 246
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 247
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 248
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 249
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v0, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v0}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 250
    invoke-virtual {v0, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiSettingsStore;->mContext:Landroid/net/wifi/WifiContext;

    .line 251
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object p2

    const/high16 v0, 0x7f030000

    invoke-static {p2, v0}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 253
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 p2, 0x49

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 402
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiState "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiState()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 403
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "AirplaneModeOn "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedAirplaneModeOn()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 404
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "ScanAlwaysAvailable "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedScanAlwaysAvailable()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 405
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiScoringState "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiScoringEnabled()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 406
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiPasspointState "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiPasspointEnabled()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 407
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiMultiInternetMode "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiMultiInternetMode()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 408
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiStateApm "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p3, "wifi_apm_state"

    const/4 v0, 0x0

    invoke-direct {p0, p3, v0}, Lcom/android/server/wifi/WifiSettingsStore;->getUserSecureIntegerSetting(Ljava/lang/String;I)I

    move-result p3

    const/4 v1, 0x1

    if-ne p3, v1, :cond_90

    move v0, v1

    :cond_90
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 410
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiStateBt "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->isBluetoothEnabledOnApm()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 411
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiStateUser "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 412
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "AirplaneModeEnhancementEnabled "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 413
    invoke-virtual {p3}, Lcom/android/server/wifi/DeviceConfigFacade;->isApmEnhancementEnabled()Z

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 412
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 414
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    if-eqz p1, :cond_12b

    .line 415
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiOnBeforeEnteringApm "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnBeforeEnteringApm:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 416
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiOnAfterEnteringApm "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnAfterEnteringApm:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 417
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "UserToggledWifiDuringApm "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiDuringApm:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 418
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "UserToggledWifiAfterEnteringApmWithinMinute "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiAfterEnteringApmWithinMinute:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 421
    :cond_12b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "SatelliteModeOn "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSatelliteModeOn:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized getWifiMultiInternetMode()I
    .registers 2

    monitor-enter p0

    .line 223
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiMultiInternetMode()I

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return v0

    :catchall_7
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v0
.end method

.method declared-synchronized handleAirplaneModeToggled()V
    .registers 13

    monitor-enter p0

    .line 312
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_5c

    .line 313
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/server/wifi/WifiSettingsStore;->mApmEnabledTimeSinceBootMillis:J

    .line 314
    iget v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I

    if-ne v0, v4, :cond_17

    move v5, v4

    goto :goto_18

    :cond_17
    move v5, v3

    :goto_18
    iput-boolean v5, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnBeforeEnteringApm:Z

    if-ne v0, v4, :cond_54

    .line 316
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isApmEnhancementEnabled()Z

    move-result v0

    if-eqz v0, :cond_51

    const-string v0, "wifi_apm_state"

    .line 317
    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/WifiSettingsStore;->getUserSecureIntegerSetting(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v4, :cond_51

    .line 319
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiState(I)V

    .line 320
    const-string v0, "apm_wifi_notification"

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/WifiSettingsStore;->getUserSecureIntegerSetting(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_54

    .line 322
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->isBluetoothEnabledOnApm()Z

    move-result v0

    if-nez v0, :cond_54

    .line 323
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/WifiSettingsStore$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiSettingsStore$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiSettingsStore;)V

    const-string v5, "WifiSettingsStore#handleAirplaneModeToggled"

    invoke-virtual {v0, v1, v5}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 327
    const-string v0, "apm_wifi_notification"

    invoke-direct {p0, v0, v4}, Lcom/android/server/wifi/WifiSettingsStore;->setUserSecureIntegerSetting(Ljava/lang/String;I)V

    goto :goto_54

    :catchall_4f
    move-exception v0

    goto :goto_8a

    .line 331
    :cond_51
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiState(I)V

    .line 334
    :cond_54
    :goto_54
    iget v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I

    if-ne v0, v2, :cond_59

    move v3, v4

    :cond_59
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnAfterEnteringApm:Z

    goto :goto_88

    .line 336
    :cond_5c
    iget-object v5, p0, Lcom/android/server/wifi/WifiSettingsStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean v6, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnBeforeEnteringApm:Z

    iget-boolean v7, p0, Lcom/android/server/wifi/WifiSettingsStore;->mIsWifiOnAfterEnteringApm:Z

    iget v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I

    if-ne v0, v2, :cond_68

    move v8, v4

    goto :goto_69

    :cond_68
    move v8, v3

    :goto_69
    const-string v0, "apm_wifi_enabled_notification"

    .line 339
    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/WifiSettingsStore;->getUserSecureIntegerSetting(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v4, :cond_73

    move v9, v4

    goto :goto_74

    :cond_73
    move v9, v3

    :goto_74
    iget-boolean v10, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiDuringApm:Z

    iget-boolean v11, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiAfterEnteringApmWithinMinute:Z

    .line 336
    invoke-virtual/range {v5 .. v11}, Lcom/android/server/wifi/WifiMetrics;->reportAirplaneModeSession(ZZZZZZ)V

    .line 342
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiDuringApm:Z

    .line 343
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiAfterEnteringApmWithinMinute:Z

    .line 346
    iget v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I

    if-eq v0, v2, :cond_85

    if-ne v0, v1, :cond_88

    .line 348
    :cond_85
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiState(I)V
    :try_end_88
    .catchall {:try_start_1 .. :try_end_88} :catchall_4f

    .line 351
    :cond_88
    :goto_88
    monitor-exit p0

    return-void

    :goto_8a
    :try_start_8a
    monitor-exit p0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_4f

    throw v0
.end method

.method public declared-synchronized handleWifiMultiInternetMode(I)V
    .registers 2

    monitor-enter p0

    .line 373
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiMultiInternetMode(I)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 374
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw p1
.end method

.method public declared-synchronized handleWifiPasspointEnabled(Z)V
    .registers 2

    monitor-enter p0

    .line 366
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiPasspointEnabledState(Z)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 367
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw p1
.end method

.method declared-synchronized handleWifiScanAlwaysAvailableToggled(Z)V
    .registers 2

    monitor-enter p0

    .line 354
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsStore;->persistScanAlwaysAvailableState(Z)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 355
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw p1
.end method

.method declared-synchronized handleWifiScoringEnabled(Z)Z
    .registers 2

    monitor-enter p0

    .line 358
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiScoringEnabledState(Z)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_7

    .line 359
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_7
    move-exception p1

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public declared-synchronized handleWifiToggled(Z)Z
    .registers 8

    monitor-enter p0

    .line 259
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->isAirplaneToggleable()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_e

    if-nez v0, :cond_10

    .line 260
    monitor-exit p0

    return v1

    :catchall_e
    move-exception p1

    goto :goto_79

    :cond_10
    const/4 v0, 0x1

    if-eqz p1, :cond_46

    .line 263
    :try_start_13
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    if-eqz p1, :cond_42

    const/4 p1, 0x2

    .line 264
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiState(I)V

    .line 265
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->isApmEnhancementEnabled()Z

    move-result p1

    if-eqz p1, :cond_5a

    .line 266
    const-string p1, "wifi_apm_state"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiSettingsStore;->setUserSecureIntegerSetting(Ljava/lang/String;I)V

    .line 267
    const-string p1, "apm_wifi_enabled_notification"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiSettingsStore;->getUserSecureIntegerSetting(Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_5a

    .line 269
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiSettingsStore$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiSettingsStore$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiSettingsStore;)V

    const-string v3, "WifiSettingsStore#handleWifiToggled"

    invoke-virtual {p1, v2, v3}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 273
    const-string p1, "apm_wifi_enabled_notification"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiSettingsStore;->setUserSecureIntegerSetting(Ljava/lang/String;I)V

    goto :goto_5a

    .line 278
    :cond_42
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiState(I)V

    goto :goto_5a

    .line 285
    :cond_46
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiSettingsStore;->persistWifiState(I)V

    .line 286
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->isApmEnhancementEnabled()Z

    move-result p1

    if-eqz p1, :cond_5a

    iget-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    if-eqz p1, :cond_5a

    .line 287
    const-string p1, "wifi_apm_state"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiSettingsStore;->setUserSecureIntegerSetting(Ljava/lang/String;I)V

    .line 290
    :cond_5a
    :goto_5a
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    if-eqz p1, :cond_77

    .line 291
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiDuringApm:Z

    if-nez p1, :cond_75

    .line 292
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mClock:Lcom/android/server/wifi/Clock;

    .line 293
    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/wifi/WifiSettingsStore;->mApmEnabledTimeSinceBootMillis:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xea60

    cmp-long p1, v2, v4

    if-gez p1, :cond_73

    move v1, v0

    :cond_73
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiAfterEnteringApmWithinMinute:Z

    .line 296
    :cond_75
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mUserToggledWifiDuringApm:Z
    :try_end_77
    .catchall {:try_start_13 .. :try_end_77} :catchall_e

    .line 298
    :cond_77
    monitor-exit p0

    return v0

    :goto_79
    :try_start_79
    monitor-exit p0
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_e

    throw p1
.end method

.method public declared-synchronized isAirplaneModeOn()Z
    .registers 2

    monitor-enter p0

    .line 199
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public isSatelliteModeOn()Z
    .registers 1

    .line 398
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSatelliteModeOn:Z

    return p0
.end method

.method public declared-synchronized isScanAlwaysAvailable()Z
    .registers 2

    monitor-enter p0

    .line 207
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z

    if-nez v0, :cond_f

    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedScanAlwaysAvailable()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_d

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :catchall_d
    move-exception v0

    goto :goto_12

    :cond_f
    const/4 v0, 0x0

    :goto_10
    monitor-exit p0

    return v0

    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_d

    throw v0
.end method

.method public declared-synchronized isScanAlwaysAvailableToggleEnabled()Z
    .registers 2

    monitor-enter p0

    .line 203
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedScanAlwaysAvailable()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return v0

    :catchall_7
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public declared-synchronized isWifiPasspointEnabled()Z
    .registers 2

    monitor-enter p0

    .line 215
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiPasspointEnabled()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return v0

    :catchall_7
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public declared-synchronized isWifiScanThrottleEnabled()Z
    .registers 2

    monitor-enter p0

    .line 219
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiScanThrottleEnabled()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return v0

    :catchall_7
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public declared-synchronized isWifiScoringEnabled()Z
    .registers 2

    monitor-enter p0

    .line 211
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedWifiScoringEnabled()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    monitor-exit p0

    return v0

    :catchall_7
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v0
.end method

.method public declared-synchronized isWifiToggleEnabled()Z
    .registers 4

    monitor-enter p0

    .line 189
    :try_start_1
    iget v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mPersistWifiState:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_d

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x2

    if-ne v0, v2, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :cond_b
    :goto_b
    monitor-exit p0

    return v1

    :catchall_d
    move-exception v0

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v0
.end method

.method public shouldWifiRemainEnabledWhenApmEnabled()Z
    .registers 3

    .line 380
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isApmEnhancementEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 381
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiToggleEnabled()Z

    move-result v0

    if-eqz v0, :cond_19

    const-string v0, "wifi_apm_state"

    .line 382
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiSettingsStore;->getUserSecureIntegerSetting(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_19

    return v0

    :cond_19
    return v1
.end method

.method declared-synchronized updateAirplaneModeTracker()Z
    .registers 2

    monitor-enter p0

    .line 303
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->isAirplaneSensitive()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_13

    if-nez v0, :cond_a

    .line 304
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 307
    :cond_a
    :try_start_a
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedAirplaneModeOn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mAirplaneModeOn:Z
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_13

    .line 308
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method declared-synchronized updateSatelliteModeTracker()V
    .registers 2

    monitor-enter p0

    .line 394
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getPersistedSatelliteModeOn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsStore;->mSatelliteModeOn:Z
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 395
    monitor-exit p0

    return-void

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method
