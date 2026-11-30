.class public Lcom/android/server/wifi/WifiApConfigStore;
.super Ljava/lang/Object;
.source "WifiApConfigStore.java"


# static fields
.field static final PSK_ASCII_MIN_LEN:I = 0x8

.field static final PSK_SAE_ASCII_MAX_LEN:I = 0x3f

.field static final SAE_ASCII_MIN_LEN:I = 0x1


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCurrentUserId:I

.field private mForceApChannel:Z

.field private mForcedApBand:I

.field private mForcedApChannel:I

.field private mForcedApMaximumChannelBandWidth:I

.field private final mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private final mHandler:Landroid/os/Handler;

.field private mHasNewDataToSerialize:Z

.field private final mIsAutoAppendLowerBandEnabled:Z

.field private mLastConfiguredPassphrase:Ljava/lang/String;

.field private final mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

.field private mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

.field private final mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

.field private final mUserManager:Landroid/os/UserManager;

.field private final mUsersNeedMigration:Ljava/util/Set;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;


# direct methods
.method public static synthetic $r8$lambda$09euUo-8Htpcc0ipl8ls7ScrRmk(Lcom/android/server/wifi/WifiApConfigStore;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiApConfigStore;->lambda$new$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0jKCUJl-5O-8McUG_VDwzQQeU3Y(Lcom/android/server/wifi/WifiApConfigStore;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiApConfigStore;->lambda$persistConfigAndTriggerBackupManagerProxy$1()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiApConfigStore;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHasNewDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPersistentWifiApConfig(Lcom/android/server/wifi/WifiApConfigStore;)Landroid/net/wifi/SoftApConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiApConfigStore;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHasNewDataToSerialize:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastConfiguredPassphrase(Lcom/android/server/wifi/WifiApConfigStore;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mLastConfiguredPassphrase:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPersistentWifiApConfig(Lcom/android/server/wifi/WifiApConfigStore;Landroid/net/wifi/SoftApConfiguration;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePersistentRandomizedMacAddress(Lcom/android/server/wifi/WifiApConfigStore;Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->updatePersistentRandomizedMacAddress(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;Lcom/android/server/wifi/BackupManagerProxy;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiMetrics;)V
    .registers 12

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    .line 89
    iput-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mLastConfiguredPassphrase:Ljava/lang/String;

    const/4 v1, 0x0

    .line 103
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHasNewDataToSerialize:Z

    .line 104
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForceApChannel:Z

    .line 110
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mUsersNeedMigration:Ljava/util/Set;

    .line 112
    sget-object v2, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    iput v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mCurrentUserId:I

    .line 113
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mVerboseLoggingEnabled:Z

    .line 195
    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    .line 196
    iput-object p3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHandler:Landroid/os/Handler;

    .line 197
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mUserManager:Landroid/os/UserManager;

    .line 198
    iput-object p4, p0, Lcom/android/server/wifi/WifiApConfigStore;->mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

    .line 199
    iput-object p6, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 200
    iput-object p7, p0, Lcom/android/server/wifi/WifiApConfigStore;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 201
    iput-object p8, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 202
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 203
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 206
    new-instance p4, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;

    invoke-direct {p4, p0, v0}, Lcom/android/server/wifi/WifiApConfigStore$SoftApStoreDataSource;-><init>(Lcom/android/server/wifi/WifiApConfigStore;Lcom/android/server/wifi/WifiApConfigStore-IA;)V

    .line 208
    invoke-virtual {p2, p4}, Lcom/android/server/wifi/WifiInjector;->makeSharedSoftApStoreData(Lcom/android/server/wifi/SoftApStoreData$DataSource;)Lcom/android/server/wifi/SoftApStoreData;

    move-result-object p4

    .line 207
    invoke-virtual {p5, p4}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 215
    new-instance p4, Landroid/content/IntentFilter;

    invoke-direct {p4}, Landroid/content/IntentFilter;-><init>()V

    .line 216
    const-string p5, "com.android.server.wifi.WifiApConfigStoreUtil.HOTSPOT_CONFIG_USER_TAPPED_CONTENT"

    invoke-virtual {p4, p5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 217
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getMacAddressUtil()Lcom/android/server/wifi/MacAddressUtil;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiApConfigStore;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    .line 218
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p4, 0x7f020059

    .line 219
    invoke-virtual {p1, p4}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mIsAutoAppendLowerBandEnabled:Z

    .line 221
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 222
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 223
    sget-object p2, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_STATIC_CHIP_INFO:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    new-instance p4, Lcom/android/server/wifi/WifiApConfigStore$$ExternalSyntheticLambda0;

    invoke-direct {p4, p0}, Lcom/android/server/wifi/WifiApConfigStore$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiApConfigStore;)V

    invoke-virtual {p1, p2, p4, p3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->registerChangeListener(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;Landroid/os/Handler;)V

    return-void
.end method

.method public static generateDefaultBand(Landroid/net/wifi/WifiContext;)I
    .registers 6

    .line 862
    sget-object v0, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget v3, v0, v2

    .line 863
    invoke-static {v3, p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result v4

    if-eqz v4, :cond_f

    return v3

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 867
    :cond_12
    const-string p0, "WifiApConfigStore"

    const-string v0, "Invalid overlay configuration! No any band supported on SoftAp"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method

.method private generateKeyForPersistentMac(Landroid/net/wifi/WifiSsid;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    .line 662
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private static generateLohsSsid(Landroid/net/wifi/WifiContext;)Ljava/lang/String;
    .registers 3

    .line 553
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v1, 0x7f080068

    invoke-virtual {p0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 555
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->getRandomIntForDefaultSsid()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static generatePassword()Ljava/lang/String;
    .registers 6

    .line 847
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 848
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v1, :cond_21

    const/16 v4, 0x20

    .line 850
    invoke-virtual {v2, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v4

    const-string v5, "23456789abcdefghijkmnpqrstuvwxyz"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 852
    :cond_21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getDefaultApConfiguration()Landroid/net/wifi/SoftApConfiguration;
    .registers 6

    .line 506
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>()V

    .line 507
    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v1}, Lcom/android/server/wifi/WifiApConfigStore;->generateDefaultBand(Landroid/net/wifi/WifiContext;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 508
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f0800a4

    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 509
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->getRandomIntForDefaultSsid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 508
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/SoftApConfiguration$Builder;

    const/4 v1, 0x1

    .line 511
    :try_start_33
    iget-object v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isWpa3SaeSupported(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 512
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->generatePassword()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_61

    :catch_44
    move-exception v2

    goto :goto_4e

    .line 515
    :cond_46
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->generatePassword()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;
    :try_end_4d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_33 .. :try_end_4d} :catch_44

    goto :goto_61

    .line 519
    :goto_4e
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Generated password was invalid: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiApConfigStore"

    invoke-static {v3, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    :goto_61
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v2

    if-eqz v2, :cond_86

    .line 525
    iget-object v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/HalDeviceManager;->isConcurrencyComboLoadedFromDriver()Z

    move-result v2

    .line 527
    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    if-eqz v2, :cond_78

    .line 526
    iget-object v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-static {v3, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v2

    goto :goto_7c

    .line 527
    :cond_78
    invoke-static {v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupportedInConfig(Landroid/net/wifi/WifiContext;)Z

    move-result v2

    :goto_7c
    if-eqz v2, :cond_86

    const/4 v2, 0x3

    .line 529
    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 532
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBands([I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 537
    :cond_86
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isApMacRandomizationSupported(Landroid/net/wifi/WifiContext;)Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_98

    .line 538
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_98

    .line 539
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 543
    :cond_98
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setUserConfiguration(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 544
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private static getRandomIntForDefaultSsid()I
    .registers 2

    .line 548
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0x2328

    .line 549
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/lit16 v0, v0, 0x3e8

    return v0
.end method

.method private static hasAutomotiveFeature(Landroid/content/Context;)Z
    .registers 2

    .line 559
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.type.automotive"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isBandsSupported([ILandroid/net/wifi/WifiContext;)Z
    .registers 6

    .line 872
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_11

    aget v3, p0, v2

    .line 873
    invoke-static {v3, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result v3

    if-nez v3, :cond_e

    return v1

    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$new$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/String;)V
    .registers 5

    .line 225
    iget-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    if-eqz p1, :cond_49

    iget-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 226
    invoke-virtual {p1}, Lcom/android/server/wifi/HalDeviceManager;->isConcurrencyComboLoadedFromDriver()Z

    move-result p1

    if-eqz p1, :cond_49

    .line 227
    const-string p1, "Chip capability is updated, check config"

    const-string p2, "WifiApConfigStore"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    new-instance p1, Landroid/net/wifi/SoftApConfiguration$Builder;

    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    invoke-direct {p1, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 230
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    .line 231
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_49

    .line 233
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v0

    if-nez v0, :cond_49

    .line 234
    const-string v0, "Chip doesn\'t support bridgedAp, reset to default band"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    iget-object p2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {p2}, Lcom/android/server/wifi/WifiApConfigStore;->generateDefaultBand(Landroid/net/wifi/WifiContext;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 236
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->persistConfigAndTriggerBackupManagerProxy(Landroid/net/wifi/SoftApConfiguration;)V

    :cond_49
    return-void
.end method

.method private synthetic lambda$persistConfigAndTriggerBackupManagerProxy$1()V
    .registers 1

    .line 494
    iget-object p0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method private declared-synchronized persistConfigAndTriggerBackupManagerProxy(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 3

    monitor-enter p0

    .line 489
    :try_start_1
    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    .line 490
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 491
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mLastConfiguredPassphrase:Ljava/lang/String;

    goto :goto_16

    :catchall_14
    move-exception p1

    goto :goto_2a

    :cond_16
    :goto_16
    const/4 p1, 0x1

    .line 493
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHasNewDataToSerialize:Z

    .line 494
    iget-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/WifiApConfigStore$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiApConfigStore$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiApConfigStore;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 495
    iget-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

    invoke-virtual {p1}, Lcom/android/server/wifi/BackupManagerProxy;->notifyDataChanged()V
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_14

    .line 496
    monitor-exit p0

    return-void

    :goto_2a
    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_14

    throw p1
.end method

.method private sanitizePersistentApConfig(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;
    .registers 11

    .line 441
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 443
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v1

    .line 444
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 446
    :goto_10
    array-length v5, v1

    if-ge v4, v5, :cond_6e

    .line 447
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v5

    if-eqz v5, :cond_22

    .line 448
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    goto :goto_26

    :cond_22
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result v5

    .line 449
    :goto_26
    aget v6, v1, v4

    if-nez v5, :cond_68

    .line 450
    iget-boolean v7, p0, Lcom/android/server/wifi/WifiApConfigStore;->mIsAutoAppendLowerBandEnabled:Z

    if-eqz v7, :cond_68

    iget-object v7, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    .line 451
    invoke-static {v6, v7}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result v7

    if-eqz v7, :cond_68

    and-int/lit8 v7, v6, 0x1

    .line 454
    const-string v8, "WifiApConfigStore"

    if-nez v7, :cond_4e

    .line 456
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isBandOptimizationEnabled()Z

    move-result v7

    if-nez v7, :cond_48

    .line 457
    const-string v7, "Band optimization is disabled, skip appending 2.4Ghz"

    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4e

    .line 459
    :cond_48
    iget-object v7, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v6, v7}, Lcom/android/server/wifi/util/ApConfigUtil;->append24GToBandIf24GSupported(ILandroid/net/wifi/WifiContext;)I

    move-result v6

    :cond_4e
    :goto_4e
    and-int/lit8 v7, v6, 0x4

    if-eqz v7, :cond_68

    and-int/lit8 v7, v6, 0x2

    if-nez v7, :cond_68

    .line 470
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isBandOptimizationEnabled()Z

    move-result v7

    if-nez v7, :cond_62

    .line 471
    const-string v7, "Band optimization is disabled, skip appending 5Ghz"

    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_68

    .line 473
    :cond_62
    iget-object v7, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v6, v7}, Lcom/android/server/wifi/util/ApConfigUtil;->append5GToBandIf5GSupported(ILandroid/net/wifi/WifiContext;)I

    move-result v6

    .line 477
    :cond_68
    :goto_68
    invoke-virtual {v2, v6, v5}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 479
    :cond_6e
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_78

    .line 480
    invoke-virtual {v0, v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_88

    .line 481
    :cond_78
    array-length p0, v1

    if-lez p0, :cond_88

    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p0

    if-nez p0, :cond_88

    .line 482
    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 484
    :cond_88
    :goto_88
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private updatePersistentRandomizedMacAddress(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;
    .registers 4

    .line 904
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    .line 905
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiApConfigStore;->generateKeyForPersistentMac(Landroid/net/wifi/WifiSsid;)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x3f2

    .line 904
    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacForSap(Ljava/lang/String;I)Landroid/net/MacAddress;

    move-result-object p0

    if-eqz p0, :cond_20

    .line 908
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 909
    invoke-virtual {v0, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setRandomizedMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    .line 912
    :cond_20
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getPersistentRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    if-eqz p0, :cond_27

    return-object p1

    .line 916
    :cond_27
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object p0

    .line 917
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 918
    invoke-virtual {v0, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setRandomizedMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private static validateApConfigAsciiPreSharedKey(ILjava/lang/String;)Z
    .registers 8

    .line 713
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne p0, v1, :cond_a

    move v1, v2

    goto :goto_c

    :cond_a
    const/16 v1, 0x8

    :goto_c
    const/4 v3, 0x0

    .line 716
    const-string v4, "WifiApConfigStore"

    if-lt v0, v1, :cond_22

    const/16 v5, 0x3f

    if-le v0, v5, :cond_16

    goto :goto_22

    .line 724
    :cond_16
    :try_start_16
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    :try_end_1b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_1b} :catch_1c

    return v2

    .line 726
    :catch_1c
    const-string p0, "softap network password verification failed: malformed string"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 717
    :cond_22
    :goto_22
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "softap network password string size must be at least "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " and no more than 63 when type is "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method

.method static validateApWifiConfiguration(Landroid/net/wifi/SoftApConfiguration;ZLandroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z
    .registers 12

    .line 747
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    .line 748
    const-string v1, "WifiApConfigStore"

    const/4 v2, 0x0

    if-eqz v0, :cond_10b

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    if-nez v0, :cond_12

    goto/16 :goto_10b

    .line 754
    :cond_12
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_20

    if-nez p1, :cond_20

    .line 755
    const-string p0, "Config BSSID needs NETWORK_SETTINGS permission"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 759
    :cond_20
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object p1

    .line 760
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 764
    :try_start_28
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v3
    :try_end_2c
    .catch Ljava/lang/IllegalStateException; {:try_start_28 .. :try_end_2c} :catch_f4

    .line 770
    invoke-static {v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isNonPasswordAP(I)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3b

    if-nez v0, :cond_78

    .line 773
    const-string p0, "open softap network should not have a password"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_3b
    if-eq v3, v5, :cond_4a

    const/4 v4, 0x2

    if-eq v3, v4, :cond_4a

    const/4 v4, 0x3

    if-ne v3, v4, :cond_44

    goto :goto_4a

    .line 799
    :cond_44
    const-string p0, "softap configs must either be open or WPA2 PSK networks"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_4a
    :goto_4a
    if-eqz v0, :cond_52

    .line 781
    const-string p0, "softap network password must be set"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 785
    :cond_52
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v0

    const v4, 0x7f020064

    invoke-virtual {v0, v4}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_78

    .line 787
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    .line 788
    invoke-virtual {v0, p1}, Ljava/nio/charset/CharsetEncoder;->canEncode(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_71

    .line 789
    const-string p0, "passphrase not ASCII encodable"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 792
    :cond_71
    invoke-static {v3, p1}, Lcom/android/server/wifi/WifiApConfigStore;->validateApConfigAsciiPreSharedKey(ILjava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_78

    return v2

    .line 803
    :cond_78
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p1

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiApConfigStore;->isBandsSupported([ILandroid/net/wifi/WifiContext;)Z

    move-result p1

    if-nez p1, :cond_83

    return v2

    .line 807
    :cond_83
    invoke-static {v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isSecurityTypeRestrictedFor6gBand(I)Z

    move-result p1

    const/4 v0, 0x4

    if-eqz p1, :cond_ba

    .line 808
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p1

    array-length v4, p1

    move v6, v2

    :goto_90
    if-ge v6, v4, :cond_ba

    aget v7, p1, v6

    if-ne v7, v0, :cond_b7

    .line 812
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v7

    .line 811
    invoke-static {v7, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->canHALConvertRestrictedSecurityTypeFor6GHz(Landroid/net/wifi/util/WifiResourceCache;I)Z

    move-result v7

    if-nez v7, :cond_b7

    .line 813
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "security type: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is not allowed for softap in 6GHz band"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_b7
    add-int/lit8 v6, v6, 0x1

    goto :goto_90

    .line 820
    :cond_ba
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-eqz p1, :cond_db

    if-ne v3, v0, :cond_db

    .line 822
    invoke-static {p2, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result p1

    if-nez p1, :cond_ce

    .line 823
    const-string p0, "softap owe transition needs bridge mode support"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 825
    :cond_ce
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p1

    array-length p1, p1

    if-le p1, v5, :cond_db

    .line 826
    const-string p0, "softap owe transition must use single band"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 832
    :cond_db
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p1

    if-eqz p1, :cond_f3

    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211beEnabled()Z

    move-result p1

    if-eqz p1, :cond_f3

    .line 833
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211axEnabledInternal()Z

    move-result p0

    if-nez p0, :cond_f3

    .line 834
    const-string p0, "11AX is required when configuring 11BE"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_f3
    return v5

    :catch_f4
    move-exception p0

    .line 766
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unable to get AuthType for softap config: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 749
    :cond_10b
    :goto_10b
    const-string p0, "SSID for softap configuration cannot be null or 0 length."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method


# virtual methods
.method public declared-synchronized disableForceSoftApBandOrChannel()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 899
    :try_start_2
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForceApChannel:Z
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 900
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public declared-synchronized enableForceSoftApBandOrChannel(III)V
    .registers 5

    monitor-enter p0

    const/4 v0, 0x1

    .line 889
    :try_start_2
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForceApChannel:Z

    .line 890
    iput p2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApChannel:I

    .line 891
    iput p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApBand:I

    .line 892
    iput p3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApMaximumChannelBandWidth:I
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_c

    .line 893
    monitor-exit p0

    return-void

    :catchall_c
    move-exception p1

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw p1
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 980
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public generateLocalOnlyHotspotConfig(Landroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Z)Landroid/net/wifi/SoftApConfiguration;
    .registers 12

    const/4 p3, 0x4

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p2, :cond_3d

    if-eqz p4, :cond_3d

    .line 578
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getSsid()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    xor-int/2addr p4, v1

    .line 581
    new-instance v2, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v2, p2}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 583
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    if-nez v3, :cond_b7

    .line 584
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v3

    invoke-static {v3, p1}, Lcom/android/server/wifi/WifiApConfigStore;->isBandsSupported([ILandroid/net/wifi/WifiContext;)Z

    move-result v3

    if-nez v3, :cond_b7

    .line 585
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->isBandOptimizationEnabled()Z

    move-result v3

    if-nez v3, :cond_34

    .line 586
    const-string v3, "WifiApConfigStore"

    const-string v4, "Band optimization is disabled, skip appending default band"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_b7

    .line 588
    :cond_34
    invoke-static {p1}, Lcom/android/server/wifi/WifiApConfigStore;->generateDefaultBand(Landroid/net/wifi/WifiContext;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto/16 :goto_b7

    .line 592
    :cond_3d
    new-instance v2, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>()V

    if-eqz p2, :cond_52

    .line 593
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p4

    if-eqz p4, :cond_52

    .line 594
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object p4

    invoke-virtual {v2, p4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_59

    .line 597
    :cond_52
    invoke-static {p1}, Lcom/android/server/wifi/WifiApConfigStore;->generateDefaultBand(Landroid/net/wifi/WifiContext;)I

    move-result p4

    invoke-virtual {v2, p4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    :goto_59
    const/4 p4, 0x0

    .line 600
    invoke-virtual {v2, p4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setAutoShutdownEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 602
    :try_start_5d
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isWpa3SaeSupported(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_7e

    if-eqz p2, :cond_76

    .line 604
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v3

    if-ne v3, p3, :cond_76

    .line 606
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->generatePassword()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v2, v3, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_99

    :catch_74
    move-exception v3

    goto :goto_86

    .line 609
    :cond_76
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->generatePassword()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_99

    .line 613
    :cond_7e
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->generatePassword()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;
    :try_end_85
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5d .. :try_end_85} :catch_74

    goto :goto_99

    .line 617
    :goto_86
    const-string v4, "WifiApConfigStore"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Generated password was invalid: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    :goto_99
    monitor-enter p0

    .line 622
    :try_start_9a
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isApMacRandomizationSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v3

    if-eqz v3, :cond_ad

    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    if-eqz v3, :cond_b6

    .line 624
    invoke-virtual {v3}, Landroid/net/wifi/SoftApConfiguration;->getMacRandomizationSettingInternal()I

    move-result v3

    if-nez v3, :cond_b6

    goto :goto_ad

    :catchall_ab
    move-exception p1

    goto :goto_10f

    .line 626
    :cond_ad
    :goto_ad
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_b6

    .line 627
    invoke-virtual {v2, p4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 631
    :cond_b6
    monitor-exit p0
    :try_end_b7
    .catchall {:try_start_9a .. :try_end_b7} :catchall_ab

    .line 635
    :cond_b7
    :goto_b7
    invoke-static {p1}, Lcom/android/server/wifi/WifiApConfigStore;->hasAutomotiveFeature(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_fd

    if-eqz p2, :cond_cd

    .line 637
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->isBandOptimizationEnabled()Z

    move-result p2

    if-nez p2, :cond_cd

    .line 638
    const-string p2, "WifiApConfigStore"

    const-string p3, "Skipped band optimization for auto platform"

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_fd

    .line 641
    :cond_cd
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p2

    const v3, 0x7f020036

    invoke-virtual {p2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_e3

    iget-object p2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    .line 642
    invoke-static {p3, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result p2

    if-eqz p2, :cond_e3

    const/4 v1, 0x5

    .line 645
    :cond_e3
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p2

    const p3, 0x7f020087

    invoke-virtual {p2, p3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p2

    if-eqz p2, :cond_fa

    iget-object p2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    .line 647
    invoke-static {v0, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result p2

    if-eqz p2, :cond_fa

    or-int/lit8 v1, v1, 0x2

    .line 650
    :cond_fa
    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    :cond_fd
    :goto_fd
    if-nez p4, :cond_106

    .line 655
    invoke-static {p1}, Lcom/android/server/wifi/WifiApConfigStore;->generateLohsSsid(Landroid/net/wifi/WifiContext;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setSsid(Ljava/lang/String;)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 658
    :cond_106
    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->updatePersistentRandomizedMacAddress(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0

    .line 631
    :goto_10f
    :try_start_10f
    monitor-exit p0
    :try_end_110
    .catchall {:try_start_10f .. :try_end_110} :catchall_ab

    throw p1
.end method

.method public declared-synchronized getApConfiguration()Landroid/net/wifi/SoftApConfiguration;
    .registers 5

    const-string v0, "getApConfiguration: Band force to "

    monitor-enter p0

    .line 247
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    if-nez v1, :cond_1d

    .line 249
    const-string v1, "WifiApConfigStore"

    const-string v2, "Fallback to use default AP configuration"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    invoke-direct {p0}, Lcom/android/server/wifi/WifiApConfigStore;->getDefaultApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiApConfigStore;->updatePersistentRandomizedMacAddress(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    .line 250
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiApConfigStore;->persistConfigAndTriggerBackupManagerProxy(Landroid/net/wifi/SoftApConfiguration;)V

    goto :goto_1d

    :catchall_1a
    move-exception v0

    goto/16 :goto_ca

    .line 253
    :cond_1d
    :goto_1d
    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    .line 254
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiApConfigStore;->sanitizePersistentApConfig(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    .line 255
    iget-object v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    .line 256
    const-string v2, "WifiApConfigStore"

    const-string v3, "persisted config was converted, need to resave it"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiApConfigStore;->persistConfigAndTriggerBackupManagerProxy(Landroid/net/wifi/SoftApConfiguration;)V

    .line 260
    :cond_35
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForceApChannel:Z

    if-eqz v1, :cond_c6

    .line 261
    const-string v1, "WifiApConfigStore"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApBand:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", and channel force to "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApChannel:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", and maximum channel width limited to "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApMaximumChannelBandWidth:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0
    :try_end_64
    .catchall {:try_start_3 .. :try_end_64} :catchall_1a

    .line 278
    iget v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApChannel:I

    if-eqz v0, :cond_9d

    if-nez v1, :cond_82

    .line 272
    :try_start_6a
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    invoke-direct {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    iget v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApBand:I

    .line 270
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApMaximumChannelBandWidth:I

    .line 271
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    .line 272
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    goto :goto_9b

    .line 276
    :cond_82
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    invoke-direct {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    iget v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApChannel:I

    iget v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApBand:I

    .line 274
    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApMaximumChannelBandWidth:I

    .line 275
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxChannelBandwidth(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    .line 276
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0
    :try_end_9b
    .catchall {:try_start_6a .. :try_end_9b} :catchall_1a

    .line 268
    :goto_9b
    monitor-exit p0

    return-object v0

    :cond_9d
    if-nez v1, :cond_b1

    .line 281
    :try_start_9f
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    invoke-direct {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    iget v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApBand:I

    .line 280
    invoke-virtual {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    .line 281
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0

    goto :goto_c4

    .line 284
    :cond_b1
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;

    invoke-direct {v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    iget v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApChannel:I

    iget v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mForcedApBand:I

    .line 283
    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannel(II)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object v0

    .line 284
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v0
    :try_end_c4
    .catchall {:try_start_9f .. :try_end_c4} :catchall_1a

    .line 278
    :goto_c4
    monitor-exit p0

    return-object v0

    .line 287
    :cond_c6
    :try_start_c6
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mPersistentWifiApConfig:Landroid/net/wifi/SoftApConfiguration;
    :try_end_c8
    .catchall {:try_start_c6 .. :try_end_c8} :catchall_1a

    monitor-exit p0

    return-object v0

    :goto_ca
    :try_start_ca
    monitor-exit p0
    :try_end_cb
    .catchall {:try_start_ca .. :try_end_cb} :catchall_1a

    throw v0
.end method

.method public declared-synchronized getLastConfiguredTetheredApPassphraseSinceBoot()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 925
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mLastConfiguredPassphrase:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method randomizeBssidIfUnset(Landroid/content/Context;Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;
    .registers 5

    .line 677
    new-instance p1, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {p1, p2}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 678
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBssid()Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_56

    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isApMacRandomizationSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 679
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getMacRandomizationSettingInternal()I

    move-result v0

    if-eqz v0, :cond_56

    .line 682
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getMacRandomizationSettingInternal()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_40

    .line 684
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getPersistentRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_41

    .line 686
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    .line 687
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiApConfigStore;->generateKeyForPersistentMac(Landroid/net/wifi/WifiSsid;)Ljava/lang/String;

    move-result-object p0

    const/16 p2, 0x3f2

    .line 686
    invoke-virtual {v0, p0, p2}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacForSap(Ljava/lang/String;I)Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_41

    .line 690
    const-string p0, "WifiApConfigStore"

    const-string p2, "Failed to calculate MAC from SSID. Generating new random MAC instead."

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_41

    :cond_40
    const/4 v0, 0x0

    :cond_41
    :goto_41
    if-nez v0, :cond_47

    .line 696
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object v0

    .line 698
    :cond_47
    invoke-virtual {p1, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBssid(Landroid/net/MacAddress;)Landroid/net/wifi/SoftApConfiguration$Builder;

    if-eqz v0, :cond_56

    .line 699
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    if-eqz p0, :cond_56

    const/4 p0, 0x0

    .line 700
    invoke-virtual {p1, p0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 703
    :cond_56
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized resetToDefaultForUnsupportedConfig(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;
    .registers 10

    const-string v0, "Reset band from "

    const-string v1, "Generated password was invalid: "

    monitor-enter p0

    .line 344
    :try_start_5
    new-instance v2, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v2, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 345
    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isClientForceDisconnectSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_22

    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v5, 0x7f020069

    .line 346
    invoke-virtual {v3, v5}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_44

    goto :goto_22

    :catchall_1f
    move-exception p1

    goto/16 :goto_1c2

    .line 348
    :cond_22
    :goto_22
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isClientControlByUserEnabled()Z

    move-result v3

    if-nez v3, :cond_32

    .line 349
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBlockedClientList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eqz v3, :cond_44

    .line 350
    :cond_32
    invoke-virtual {v2, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setClientControlByUserEnabled(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 351
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v3}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBlockedClientList(Ljava/util/List;)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 352
    const-string v3, "WifiApConfigStore"

    const-string v5, "Reset ClientControlByUser to false due to device doesn\'t support"

    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    :cond_44
    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isClientForceDisconnectSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v3

    if-eqz v3, :cond_57

    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v5, 0x7f020068

    .line 356
    invoke-virtual {v3, v5}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_67

    .line 358
    :cond_57
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxNumberOfClients()I

    move-result v3

    if-eqz v3, :cond_67

    .line 359
    invoke-virtual {v2, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMaxNumberOfClients(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 360
    const-string v3, "WifiApConfigStore"

    const-string v5, "Reset MaxNumberOfClients to 0 due to device doesn\'t support"

    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    :cond_67
    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isWpa3SaeSupported(Landroid/content/Context;)Z

    move-result v3

    const/4 v5, 0x1

    if-nez v3, :cond_9f

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v3

    const/4 v6, 0x3

    if-eq v3, v6, :cond_7e

    .line 365
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v3
    :try_end_7b
    .catchall {:try_start_5 .. :try_end_7b} :catchall_1f

    const/4 v6, 0x2

    if-ne v3, v6, :cond_9f

    .line 368
    :cond_7e
    :try_start_7e
    invoke-static {}, Lcom/android/server/wifi/WifiApConfigStore;->generatePassword()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v5}, Landroid/net/wifi/SoftApConfiguration$Builder;->setPassphrase(Ljava/lang/String;I)Landroid/net/wifi/SoftApConfiguration$Builder;
    :try_end_85
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7e .. :try_end_85} :catch_86
    .catchall {:try_start_7e .. :try_end_85} :catchall_1f

    goto :goto_98

    :catch_86
    move-exception v3

    .line 371
    :try_start_87
    const-string v6, "WifiApConfigStore"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    :goto_98
    const-string v1, "WifiApConfigStore"

    const-string v3, "Device doesn\'t support WPA3-SAE, reset config to WPA2"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    :cond_9f
    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f020066

    invoke-virtual {v1, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_c4

    .line 377
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result v1

    if-eqz v1, :cond_c4

    .line 381
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    .line 380
    invoke-static {v1, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->append24GToBandIf24GSupported(ILandroid/net/wifi/WifiContext;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 382
    const-string v1, "WifiApConfigStore"

    const-string v3, "Reset SAP channel configuration"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    :cond_c4
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_11c

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v1

    array-length v1, v1

    if-le v1, v5, :cond_11c

    .line 386
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v0

    if-eqz v0, :cond_e7

    .line 387
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiApConfigStore;->isBandsSupported([ILandroid/net/wifi/WifiContext;)Z

    move-result v0

    if-nez v0, :cond_152

    .line 389
    :cond_e7
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object v0

    array-length v1, v0

    move v3, v4

    move v5, v3

    :goto_ee
    if-ge v3, v1, :cond_fc

    aget v6, v0, v3

    .line 390
    iget-object v7, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v7, v6}, Lcom/android/server/wifi/util/ApConfigUtil;->removeUnsupportedBands(Landroid/net/wifi/WifiContext;I)I

    move-result v6

    or-int/2addr v5, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_ee

    .line 394
    :cond_fc
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v5, v0}, Lcom/android/server/wifi/util/ApConfigUtil;->append24GToBandIf24GSupported(ILandroid/net/wifi/WifiContext;)I

    move-result v0

    .line 396
    invoke-virtual {v2, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 397
    const-string v1, "WifiApConfigStore"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "An unsupported band setting for the bridged mode, force to "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_152

    .line 402
    :cond_11c
    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v3

    invoke-static {v1, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->removeUnsupportedBands(Landroid/net/wifi/WifiContext;I)I

    move-result v1

    .line 403
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v3

    if-eq v1, v3, :cond_152

    .line 404
    iget-object v3, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v1, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->append24GToBandIf24GSupported(ILandroid/net/wifi/WifiContext;)I

    move-result v1

    .line 405
    const-string v3, "WifiApConfigStore"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    invoke-virtual {v2, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBand(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 411
    :cond_152
    :goto_152
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f020067

    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 412
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 413
    invoke-virtual {v2, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setHiddenSsid(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 414
    const-string v0, "WifiApConfigStore"

    const-string v1, "Reset SAP Hidden Network configuration"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    :cond_16d
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v1, 0x7f020065

    invoke-virtual {v0, v1}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_19b

    .line 419
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getShutdownTimeoutMillis()J

    move-result-wide v0

    const-wide/16 v5, 0x0

    cmp-long v0, v0, v5

    if-lez v0, :cond_19b

    const-wide/32 v0, 0xcb68ac8

    .line 420
    invoke-static {v0, v1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v0

    if-eqz v0, :cond_191

    const-wide/16 v0, -0x1

    .line 422
    invoke-virtual {v2, v0, v1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setShutdownTimeoutMillis(J)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_194

    .line 424
    :cond_191
    invoke-virtual {v2, v5, v6}, Landroid/net/wifi/SoftApConfiguration$Builder;->setShutdownTimeoutMillis(J)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 426
    :goto_194
    const-string v0, "WifiApConfigStore"

    const-string v1, "Reset SAP auto shutdown configuration"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    :cond_19b
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v0}, Lcom/android/server/wifi/util/ApConfigUtil;->isApMacRandomizationSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v0

    if-nez v0, :cond_1b3

    .line 430
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_1b3

    .line 431
    invoke-virtual {v2, v4}, Landroid/net/wifi/SoftApConfiguration$Builder;->setMacRandomizationSetting(I)Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 432
    const-string v0, "WifiApConfigStore"

    const-string v1, "Force set SAP MAC randomization to NONE when not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    :cond_1b3
    iget-object v0, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/WifiMetrics;->noteSoftApConfigReset(Landroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApConfiguration;)V

    .line 437
    invoke-virtual {v2}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1
    :try_end_1c0
    .catchall {:try_start_87 .. :try_end_1c0} :catchall_1f

    monitor-exit p0

    return-object p1

    :goto_1c2
    :try_start_1c2
    monitor-exit p0
    :try_end_1c3
    .catchall {:try_start_1c2 .. :try_end_1c3} :catchall_1f

    throw p1
.end method

.method public declared-synchronized setApConfiguration(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 3

    monitor-enter p0

    if-nez p1, :cond_a

    .line 297
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/WifiApConfigStore;->getDefaultApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    goto :goto_1c

    :catchall_8
    move-exception p1

    goto :goto_25

    .line 299
    :cond_a
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    .line 298
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->sanitizePersistentApConfig(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    const/4 p1, 0x1

    .line 299
    invoke-virtual {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setUserConfiguration(Z)Landroid/net/wifi/SoftApConfiguration$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    .line 301
    :goto_1c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->updatePersistentRandomizedMacAddress(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1

    .line 300
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiApConfigStore;->persistConfigAndTriggerBackupManagerProxy(Landroid/net/wifi/SoftApConfiguration;)V
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_8

    .line 302
    monitor-exit p0

    return-void

    :goto_25
    :try_start_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_8

    throw p1
.end method

.method public declared-synchronized upgradeSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)Landroid/net/wifi/SoftApConfiguration;
    .registers 5

    monitor-enter p0

    .line 310
    :try_start_1
    new-instance v0, Landroid/net/wifi/SoftApConfiguration$Builder;

    invoke-direct {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;-><init>(Landroid/net/wifi/SoftApConfiguration;)V

    .line 311
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_41

    iget-object v1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v2, p0, Lcom/android/server/wifi/WifiApConfigStore;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-static {v1, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 312
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBands()[I

    move-result-object p1

    array-length p1, p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_41

    iget-object p1, p0, Lcom/android/server/wifi/WifiApConfigStore;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v2, 0x7f02005a

    invoke-virtual {p1, v2}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_41

    const/4 p1, 0x3

    .line 314
    filled-new-array {v1, p1}, [I

    move-result-object p1

    .line 317
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 318
    invoke-virtual {v0, p1}, Landroid/net/wifi/SoftApConfiguration$Builder;->setBands([I)Landroid/net/wifi/SoftApConfiguration$Builder;

    goto :goto_3a

    :catchall_38
    move-exception p1

    goto :goto_47

    .line 320
    :cond_3a
    :goto_3a
    const-string p1, "WifiApConfigStore"

    const-string v1, "Device support bridged AP, upgrade band setting to bridged configuration"

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    :cond_41
    invoke-virtual {v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->build()Landroid/net/wifi/SoftApConfiguration;

    move-result-object p1
    :try_end_45
    .catchall {:try_start_1 .. :try_end_45} :catchall_38

    monitor-exit p0

    return-object p1

    :goto_47
    :try_start_47
    monitor-exit p0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_38

    throw p1
.end method
