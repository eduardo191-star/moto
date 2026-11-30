.class public Lcom/android/server/wifi/WifiSettingsConfigStore;
.super Ljava/lang/Object;
.source "WifiSettingsConfigStore.java"


# static fields
.field public static final D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final SECONDARY_WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final SHOW_DIALOG_WHEN_THIRD_PARTY_APPS_ENABLE_WIFI:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final SHOW_DIALOG_WHEN_THIRD_PARTY_APPS_ENABLE_WIFI_SET_BY_API:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final SUPPLICANT_HAL_AIDL_SERVICE_VERSION:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_AVAILABLE_SOFT_AP_FREQS_MHZ:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_AWARE_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_DEFAULT_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_MULTI_INTERNET_MODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_NATIVE_EXTENDED_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_NATIVE_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_NATIVE_SUPPORTED_STA_BANDS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_P2P_DEVICE_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_P2P_DEVICE_NAME:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_P2P_PENDING_FACTORY_RESET:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_P2P_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_PASSPOINT_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_SCAN_ALWAYS_AVAILABLE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_SCAN_THROTTLE_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_SCORING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_SOFT_AP_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_STATIC_CHIP_INFO:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_WAKEUP_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_WEP_ALLOWED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public static final WIFI_WIPHY_11BE_SUPPORTED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field private static final sKeys:Ljava/util/ArrayList;


# instance fields
.field private mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

.field private final mContext:Landroid/content/Context;

.field private mCurrentUserId:I

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private mHasNewSharedStoreDataToSerialize:Z

.field private mHasNewUserStoreDataToSerialize:Z

.field private final mListeners:Ljava/util/Map;

.field private final mLock:Ljava/lang/Object;

.field private final mSettings:Ljava/util/Map;

.field private final mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

.field final mSharedToPrivateMigrationDataHolder:Ljava/util/Map;

.field private final mUserManager:Landroid/os/UserManager;

.field private final mUserPrivateKeys:Ljava/util/Set;

.field final mUsersNeedMigration:Ljava/util/Set;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method public static synthetic $r8$lambda$HK3nTE3ITP5K5cMz1nThaVOuUiU(Lcom/android/server/wifi/WifiSettingsConfigStore;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->lambda$triggerSaveToStoreAndInvokeUserPrivateOrAllListeners$1(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$X2Bl9FZtMcafzEm0oWRFtuffP7U(Ljava/lang/String;)Ljava/util/Map;
    .registers 1

    .line 549
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$h5iLq4NEgNJZGVjf2aVxpu6nEeg(Ljava/util/Map$Entry;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V
    .registers 3

    .line 355
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;->onSettingsChanged(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qiSq9osJCAGjYtgdBmXiGPqSZW4(Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->lambda$triggerSaveToStoreAndInvokeListeners$2(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/WifiSettingsConfigStore;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewSharedStoreDataToSerialize(Lcom/android/server/wifi/WifiSettingsConfigStore;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHasNewSharedStoreDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettings(Lcom/android/server/wifi/WifiSettingsConfigStore;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minvokeListenersForKeys(Lcom/android/server/wifi/WifiSettingsConfigStore;Ljava/lang/Iterable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->invokeListenersForKeys(Ljava/lang/Iterable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmigrateFromSettingsIfNeeded(Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->migrateFromSettingsIfNeeded()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsKeys()Ljava/util/ArrayList;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->sKeys:Ljava/util/ArrayList;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 8

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->sKeys:Ljava/util/ArrayList;

    .line 70
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 71
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v2, "wifi_p2p_pending_factory_reset"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_PENDING_FACTORY_RESET:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 76
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v2, "wifi_scan_always_enabled"

    .line 77
    invoke-direct {v0, v2, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_ALWAYS_AVAILABLE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 82
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 83
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "wifi_scan_throttle_enabled"

    invoke-direct {v0, v4, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_THROTTLE_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 88
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_verbose_logging_enabled"

    .line 89
    invoke-direct {v0, v4, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 94
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_aware_verbose_logging_enabled"

    .line 95
    invoke-direct {v0, v4, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_AWARE_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 100
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_p2p_device_name"

    invoke-direct {v0, v4, v3, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_NAME:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 106
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_p2p_device_address"

    invoke-direct {v0, v4, v3, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 112
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_scoring_enabled"

    .line 113
    invoke-direct {v0, v4, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCORING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 118
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_passpoint_enabled"

    .line 119
    invoke-direct {v0, v4, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_PASSPOINT_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 124
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const/4 v4, 0x0

    .line 126
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "wifi_multi_internet_mode"

    invoke-direct {v0, v6, v5, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_MULTI_INTERNET_MODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 131
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v6, "wifi_sta_factory_mac_address"

    invoke-direct {v0, v6, v3, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 137
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v6, "secondary_wifi_sta_factory_mac_address"

    invoke-direct {v0, v6, v3, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->SECONDARY_WIFI_STA_FACTORY_MAC_ADDRESS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 144
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v6, "wifi_default_country_code"

    .line 145
    invoke-static {}, Lcom/android/server/wifi/WifiCountryCode;->getOemDefaultCountryCode()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v6, v7, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_DEFAULT_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 150
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-wide/16 v6, 0x0

    .line 151
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v7, "wifi_p2p_supported_features"

    invoke-direct {v0, v7, v6, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 157
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v7, "wifi_native_supported_features"

    .line 158
    invoke-direct {v0, v7, v6, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 163
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v6, "wifi_native_extended_supported_features"

    new-array v4, v4, [J

    invoke-direct {v0, v6, v4, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_EXTENDED_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 169
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_native_supported_sta_bands"

    .line 170
    invoke-direct {v0, v4, v5, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_SUPPORTED_STA_BANDS:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 175
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_static_chip_info"

    const-string v5, ""

    invoke-direct {v0, v4, v5, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_STATIC_CHIP_INFO:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 180
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_last_country_code"

    invoke-direct {v0, v4, v5, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SOFT_AP_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 187
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_available_soft_ap_freqs_mhz"

    const-string v5, "[]"

    invoke-direct {v0, v4, v5, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_AVAILABLE_SOFT_AP_FREQS_MHZ:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 193
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "show_dialog_when_third_party_apps_enable_wifi"

    .line 194
    invoke-direct {v0, v4, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->SHOW_DIALOG_WHEN_THIRD_PARTY_APPS_ENABLE_WIFI:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 201
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "show_dialog_when_third_party_apps_enable_wifi_set_by_api"

    .line 202
    invoke-direct {v0, v4, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->SHOW_DIALOG_WHEN_THIRD_PARTY_APPS_ENABLE_WIFI_SET_BY_API:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 207
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const/4 v4, -0x1

    .line 208
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "supplicant_hal_aidl_service_version"

    invoke-direct {v0, v5, v4, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->SUPPLICANT_HAL_AIDL_SERVICE_VERSION:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 213
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wep_allowed"

    invoke-direct {v0, v4, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_WEP_ALLOWED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 218
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_wiphy_11be_supported"

    .line 219
    invoke-direct {v0, v4, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_WIPHY_11BE_SUPPORTED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 224
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "d2d_allowed_when_infra_sta_disabled"

    .line 225
    invoke-direct {v0, v4, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 230
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v4, "wifi_networks_available_notification_on"

    .line 231
    invoke-direct {v0, v4, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 236
    new-instance v0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const-string v2, "wifi_wakeup_enabled"

    invoke-direct {v0, v2, v1, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V

    sput-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_WAKEUP_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/util/SettingsMigrationDataHolder;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/UserManager;)V
    .registers 11

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 247
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCurrentUserId:I

    const/4 v0, 0x0

    .line 248
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mVerboseLoggingEnabled:Z

    .line 250
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mLock:Ljava/lang/Object;

    .line 251
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    .line 253
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mListeners:Ljava/util/Map;

    const/4 v1, 0x0

    .line 256
    iput-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    .line 258
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHasNewSharedStoreDataToSerialize:Z

    .line 259
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHasNewUserStoreDataToSerialize:Z

    .line 261
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSharedToPrivateMigrationDataHolder:Ljava/util/Map;

    .line 263
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mUsersNeedMigration:Ljava/util/Set;

    .line 267
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mUserPrivateKeys:Ljava/util/Set;

    .line 290
    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mContext:Landroid/content/Context;

    .line 291
    iput-object p2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHandler:Landroid/os/Handler;

    .line 292
    iput-object p3, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    .line 293
    iput-object p4, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 294
    iput-object p6, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 295
    iput-object p7, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 296
    iput-object p8, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mUserManager:Landroid/os/UserManager;

    .line 299
    new-instance p1, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiSettingsConfigStore$SharedStoreData;-><init>(Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    invoke-virtual {p5, p1}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 303
    sget-object p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_WEP_ALLOWED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-static {p0, p1}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static deserializeSettingsData(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Map;
    .registers 9

    const/4 v0, 0x0

    move-object v1, v0

    .line 580
    :goto_2
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v2

    if-nez v2, :cond_45

    const/4 v2, 0x1

    .line 581
    new-array v2, v2, [Ljava/lang/String;

    .line 582
    invoke-static {p0, v2}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 583
    aget-object v5, v2, v4

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3f

    .line 586
    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    const-string v6, "Values"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3b

    .line 591
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Ignoring unknown tag under Settings: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v2, v4

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiSettingsConfigStore"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 588
    :cond_3b
    move-object v1, v3

    check-cast v1, Ljava/util/Map;

    goto :goto_2

    .line 584
    :cond_3f
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v0

    :cond_45
    return-object v1
.end method

.method private invokeListeners(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V
    .registers 7

    .line 346
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 347
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    iget-object v2, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    goto :goto_53

    .line 348
    :cond_11
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    iget-object v2, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 349
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mListeners:Ljava/util/Map;

    iget-object v2, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    if-eqz p0, :cond_51

    .line 350
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_51

    .line 352
    :cond_2c
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_34
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 354
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    new-instance v4, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;

    invoke-direct {v4, v2, p1, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;-><init>(Ljava/util/Map$Entry;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_34

    .line 357
    :cond_4f
    monitor-exit v0

    return-void

    .line 350
    :cond_51
    :goto_51
    monitor-exit v0

    return-void

    .line 357
    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_3 .. :try_end_54} :catchall_f

    throw p0
.end method

.method private invokeListenersForKeys(Ljava/lang/Iterable;)V
    .registers 4

    .line 338
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 339
    :try_start_3
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 340
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->invokeListeners(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V

    goto :goto_7

    :catchall_17
    move-exception p0

    goto :goto_1b

    .line 342
    :cond_19
    monitor-exit v0

    return-void

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_17

    throw p0
.end method

.method private synthetic lambda$triggerSaveToStoreAndInvokeListeners$2(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V
    .registers 3

    const/4 v0, 0x1

    .line 398
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHasNewSharedStoreDataToSerialize:Z

    .line 400
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 402
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->invokeListeners(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V

    return-void
.end method

.method private synthetic lambda$triggerSaveToStoreAndInvokeUserPrivateOrAllListeners$1(Z)V
    .registers 3

    .line 372
    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->sKeys:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 381
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHasNewSharedStoreDataToSerialize:Z

    .line 383
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 384
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->invokeListenersForKeys(Ljava/lang/Iterable;)V

    return-void
.end method

.method private migrateFromSettingsIfNeeded()V
    .registers 4

    .line 411
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 413
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettingsMigrationDataHolder:Lcom/android/server/wifi/util/SettingsMigrationDataHolder;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/SettingsMigrationDataHolder;->retrieveData()Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    .line 414
    const-string v1, "WifiSettingsConfigStore"

    if-nez v0, :cond_1b

    .line 415
    const-string p0, "No settings data to migrate"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 418
    :cond_1b
    const-string v0, "Migrating data out of settings to shared preferences"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_NAME:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object v1, v1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    .line 421
    invoke-virtual {v2}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->getP2pDeviceName()Ljava/lang/String;

    move-result-object v2

    .line 420
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_PENDING_FACTORY_RESET:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object v1, v1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    .line 423
    invoke-virtual {v2}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isP2pFactoryResetPending()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 422
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_ALWAYS_AVAILABLE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object v1, v1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    .line 425
    invoke-virtual {v2}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isScanAlwaysAvailable()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 424
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_THROTTLE_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object v1, v1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    .line 427
    invoke-virtual {v2}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isScanThrottleEnabled()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 426
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object v1, v1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    .line 429
    invoke-virtual {v2}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isVerboseLoggingEnabled()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 428
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 430
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->triggerSaveToStoreAndInvokeUserPrivateOrAllListeners(Z)V

    return-void
.end method

.method private triggerSaveToStoreAndInvokeListeners(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V
    .registers 4

    .line 392
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private triggerSaveToStoreAndInvokeUserPrivateOrAllListeners(Z)V
    .registers 4

    .line 371
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiSettingsConfigStore;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 666
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 667
    const-string p1, "Dump of WifiSettingsConfigStore"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 668
    const-string p1, "Settings:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 669
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_17
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const-string v0, "="

    if-eqz p3, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 670
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 671
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 672
    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_17

    .line 674
    :cond_39
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    if-eqz p1, :cond_a4

    .line 675
    const-string p1, "Migration data:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 676
    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_DEVICE_NAME:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 677
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 678
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    invoke-virtual {p1}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->getP2pDeviceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 679
    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_PENDING_FACTORY_RESET:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 680
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 681
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    invoke-virtual {p1}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isP2pFactoryResetPending()Z

    move-result p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Z)V

    .line 682
    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_ALWAYS_AVAILABLE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 683
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 684
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    invoke-virtual {p1}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isScanAlwaysAvailable()Z

    move-result p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Z)V

    .line 685
    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_THROTTLE_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 686
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 687
    iget-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    invoke-virtual {p1}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isScanThrottleEnabled()Z

    move-result p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Z)V

    .line 688
    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 689
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 690
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mCachedMigrationData:Landroid/net/wifi/WifiMigration$SettingsMigrationData;

    invoke-virtual {p0}, Landroid/net/wifi/WifiMigration$SettingsMigrationData;->isVerboseLoggingEnabled()Z

    move-result p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Z)V

    .line 691
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    :cond_a4
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 659
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;
    .registers 4

    .line 533
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 534
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    iget-object v1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->defaultValue:Ljava/lang/Object;

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    .line 535
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public getAllBackupRestoreKeys()Ljava/util/Set;
    .registers 1

    .line 327
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mUserPrivateKeys:Ljava/util/Set;

    return-object p0
.end method

.method public getAllKeys()Ljava/util/ArrayList;
    .registers 1

    .line 323
    sget-object p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->sKeys:Ljava/util/ArrayList;

    return-object p0
.end method

.method public put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V
    .registers 6

    .line 520
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 521
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mSettings:Ljava/util/Map;

    iget-object v2, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-interface {v1, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_f

    .line 523
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->triggerSaveToStoreAndInvokeListeners(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V

    return-void

    :catchall_f
    move-exception p0

    .line 522
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public registerChangeListener(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;Landroid/os/Handler;)V
    .registers 6

    .line 547
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 548
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore;->mListeners:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    new-instance v1, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 549
    invoke-interface {p0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method
