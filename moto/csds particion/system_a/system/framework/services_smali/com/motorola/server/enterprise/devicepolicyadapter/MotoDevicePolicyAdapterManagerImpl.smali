.class public Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;
.super Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub;
.source "MotoDevicePolicyAdapterManagerImpl.java"


# instance fields
.field private final mAirplaneMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;

.field private final mBusinessEditionFlag:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/BusinessEditionFlagAdapter;

.field private final mCallAndMessage:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;

.field private final mChargingControl:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;

.field private final mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

.field private final mDisableRecentApps:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisableRecentAppsAdapter;

.field private final mDisallowBatterySaver:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBatterySaverAdapter;

.field private final mDisallowBluetoothSharing:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;

.field private final mDisplayAndText:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;

.field private final mDomainAccountsControl:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;

.field private final mEnhancedDataRoaming:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;

.field private final mFdrProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

.field private final mFirewallByAppConnection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;

.field private final mFotaProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;

.field private final mGlobalMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

.field private final mHardware:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;

.field private final mHotspotSecurity:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HotspotSecurityAdapter;

.field private final mKeyRemapping:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/KeyRemappingAdapter;

.field private final mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

.field private final mPhishingDetection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PhishingDetectionAdapter;

.field private final mPinScramble:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PinScrambleAdapter;

.field private final mPowerOff:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;

.field private final mProtectedLockScreen:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProtectedLockScreenAdapter;

.field private final mProxyAutoConfig:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProxyAutoConfigAdapter;

.field private final mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

.field private final mSafeMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;

.field private final mSecureMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

.field private final mSystemMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;

.field private final mTrafficRedirection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;

.field private final mVersion:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;

.field private final mWifiBlockList:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;

.field private final mWifiCalling:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiCallingAdapter;

.field private final mWifiSecurity:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiSecurityAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 94
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub;-><init>()V

    .line 95
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mAirplaneMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;

    .line 96
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/BusinessEditionFlagAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/BusinessEditionFlagAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mBusinessEditionFlag:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/BusinessEditionFlagAdapter;

    .line 97
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mChargingControl:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;

    .line 98
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    .line 99
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisableRecentAppsAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisableRecentAppsAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisableRecentApps:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisableRecentAppsAdapter;

    .line 100
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisallowBluetoothSharing:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;

    .line 101
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBatterySaverAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBatterySaverAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisallowBatterySaver:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBatterySaverAdapter;

    .line 102
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisplayAndText:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;

    .line 103
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mEnhancedDataRoaming:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;

    .line 104
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFdrProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

    .line 105
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFirewallByAppConnection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;

    .line 106
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFotaProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;

    .line 107
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mGlobalMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

    .line 108
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mHardware:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;

    .line 109
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HotspotSecurityAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HotspotSecurityAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mHotspotSecurity:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HotspotSecurityAdapter;

    .line 110
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/KeyRemappingAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/KeyRemappingAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mKeyRemapping:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/KeyRemappingAdapter;

    .line 111
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    .line 112
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PhishingDetectionAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PhishingDetectionAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPhishingDetection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PhishingDetectionAdapter;

    .line 113
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PinScrambleAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PinScrambleAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPinScramble:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PinScrambleAdapter;

    .line 114
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPowerOff:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;

    .line 115
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProtectedLockScreenAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProtectedLockScreenAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mProtectedLockScreen:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProtectedLockScreenAdapter;

    .line 116
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProxyAutoConfigAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProxyAutoConfigAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mProxyAutoConfig:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProxyAutoConfigAdapter;

    .line 117
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    .line 118
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSafeMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;

    .line 119
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSecureMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

    .line 120
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSystemMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;

    .line 121
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mTrafficRedirection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;

    .line 122
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mVersion:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;

    .line 123
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mWifiBlockList:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;

    .line 124
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiCallingAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiCallingAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mWifiCalling:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiCallingAdapter;

    .line 125
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiSecurityAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiSecurityAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mWifiSecurity:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiSecurityAdapter;

    .line 126
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDomainAccountsControl:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;

    .line 127
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mCallAndMessage:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;

    .line 128
    return-void
.end method


# virtual methods
.method public addFolderToAppTray(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "folderBundle"    # Landroid/os/Bundle;

    .line 692
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->addFolderToAppTray(Landroid/os/Bundle;)V

    .line 693
    return-void
.end method

.method public createAppShortcut(Ljava/lang/String;IIIZZI)V
    .registers 16
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "cellX"    # I
    .param p3, "cellY"    # I
    .param p4, "screenIndex"    # I
    .param p5, "isHotSeat"    # Z
    .param p6, "replace"    # Z
    .param p7, "profileId"    # I

    .line 213
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->createAppShortcut(Ljava/lang/String;IIIZZI)V

    .line 215
    return-void
.end method

.method public createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V
    .registers 16
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "cellX"    # I
    .param p4, "cellY"    # I
    .param p5, "screenIndex"    # I
    .param p6, "replace"    # Z
    .param p7, "profileId"    # I

    .line 225
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V

    .line 226
    return-void
.end method

.method public createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V
    .registers 14
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "cellX"    # I
    .param p3, "cellY"    # I
    .param p4, "screenIndex"    # I
    .param p5, "items"    # Ljava/lang/String;
    .param p6, "replace"    # Z

    .line 252
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V

    .line 253
    return-void
.end method

.method public createPermanentThinkshieldRules([I)V
    .registers 3
    .param p1, "exceptionListUIDs"    # [I

    .line 472
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFirewallByAppConnection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->createPermanentThinkshieldRules([I)V

    .line 473
    return-void
.end method

.method public createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V
    .registers 16
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "cellX"    # I
    .param p4, "cellY"    # I
    .param p5, "spanX"    # I
    .param p6, "spanY"    # I
    .param p7, "screenIndex"    # I

    .line 241
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V

    .line 242
    return-void
.end method

.method public deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "profileId"    # I

    .line 219
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V

    .line 220
    return-void
.end method

.method public deleteBookmarkShortcut(Ljava/lang/String;I)V
    .registers 4
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "profileId"    # I

    .line 230
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->deleteBookmarkShortcut(Ljava/lang/String;I)V

    .line 231
    return-void
.end method

.method public deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "profileId"    # I

    .line 246
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V

    .line 247
    return-void
.end method

.method public getActionDeviceOwnerChangedName()Ljava/lang/String;
    .registers 2

    .line 342
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getActionDeviceOwnerChangedName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getActionProfileOwnerChangedName()Ljava/lang/String;
    .registers 2

    .line 347
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getActionProfileOwnerChangedName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAddDeviceAdminComponentName()Ljava/lang/String;
    .registers 2

    .line 352
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getAddDeviceAdminComponentName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAirplaneModeCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mAirplaneMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;->getCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAirplaneModeGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 297
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mAirplaneMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/AirplaneModeAdapter;->getGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAvailableDisplayDensityValues()[I
    .registers 2

    .line 664
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisplayAndText:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->getAvailableDisplayDensityValues()[I

    move-result-object v0

    return-object v0
.end method

.method public getAvailableFontSizeValues()[Ljava/lang/String;
    .registers 2

    .line 669
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisplayAndText:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisplayAndTextAdapter;->getAvailableFontSizeValues()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBusinessEditionFlagCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 302
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mBusinessEditionFlag:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/BusinessEditionFlagAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/BusinessEditionFlagAdapter;->getCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCallAndMessageCustomPropertyName(I)Ljava/lang/String;
    .registers 3
    .param p1, "policy"    # I

    .line 697
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mCallAndMessage:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;->getCustomPropertyName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getClipboardProperty()Ljava/lang/String;
    .registers 2

    .line 559
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getClipboardProperty()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDefaultCell()I
    .registers 2

    .line 192
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->getDefaultCell()I

    move-result v0

    return v0
.end method

.method public getDefaultHotSeatIndex()I
    .registers 2

    .line 207
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->getDefaultHotSeatIndex()I

    move-result v0

    return v0
.end method

.method public getDefaultScreen()I
    .registers 2

    .line 202
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->getDefaultScreen()I

    move-result v0

    return v0
.end method

.method public getDefaultSpan()I
    .registers 2

    .line 187
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->getDefaultSpan()I

    move-result v0

    return v0
.end method

.method public getDesktopMaxScreenTimeoutPropertyName()Ljava/lang/String;
    .registers 2

    .line 519
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getDesktopMaxScreenTimeoutPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDesktopModePropertyName()Ljava/lang/String;
    .registers 2

    .line 529
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getDesktopModePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;
    .registers 2

    .line 392
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;
    .registers 2

    .line 417
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceOwnerUserId()I
    .registers 2

    .line 407
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDeviceOwnerUserId()I

    move-result v0

    return v0
.end method

.method public getDisableRecentAppsPropertyName()Ljava/lang/String;
    .registers 2

    .line 684
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisableRecentApps:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisableRecentAppsAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisableRecentAppsAdapter;->getPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisallowBatterySaverPropertyName()Ljava/lang/String;
    .registers 2

    .line 327
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisallowBatterySaver:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBatterySaverAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBatterySaverAdapter;->getDisallowBatterySaverPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisallowBluetoothSharingCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 317
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisallowBluetoothSharing:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;->getCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisallowBluetoothSharingGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 322
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDisallowBluetoothSharing:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;->getGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayPropertyName()Ljava/lang/String;
    .registers 2

    .line 494
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getDisplayPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDomainAccountsControlToastString()Ljava/lang/String;
    .registers 2

    .line 674
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDomainAccountsControl:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;->getToastString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDomesticDataRoamingProperty()Ljava/lang/String;
    .registers 2

    .line 712
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mEnhancedDataRoaming:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;->getDomesticDataRoamingProperty()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExemptPackages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 467
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFirewallByAppConnection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->getExemptPackages()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getFdrCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 447
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFdrProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->getCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFdrGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 452
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFdrProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->getGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFdrProtection()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFdrProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->getFdrProtection(Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;)Z

    move-result v0

    return v0
.end method

.method public getFileTransferPropertyName()Ljava/lang/String;
    .registers 2

    .line 504
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getFileTransferPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFotaProtection()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFotaProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->getFotaProtection()Z

    move-result v0

    return v0
.end method

.method public getGameModePropertyName()Ljava/lang/String;
    .registers 2

    .line 544
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getGameModePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getGlobalSettingInt(Ljava/lang/String;I)I
    .registers 4
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "defaultValue"    # I

    .line 147
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mGlobalMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Ljava/lang/String;

    .line 152
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mGlobalMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3
    .param p1, "property"    # Ljava/lang/String;

    .line 594
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mGlobalMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
    .registers 2

    .line 182
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v0

    return-object v0
.end method

.method public getHotspotSecuritySecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 172
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mHotspotSecurity:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HotspotSecurityAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HotspotSecurityAdapter;->getSecurePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInternationalDataRoamingProperty()Ljava/lang/String;
    .registers 2

    .line 717
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mEnhancedDataRoaming:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;->getInternationalDataRoamingProperty()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInvalidCell()I
    .registers 2

    .line 197
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->getInvalidCell()I

    move-result v0

    return v0
.end method

.method public getKeyRemappingSecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 177
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mKeyRemapping:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/KeyRemappingAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/KeyRemappingAdapter;->getSecurePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMajorVersion()J
    .registers 3

    .line 634
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mVersion:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;->getMajorVersion()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMinorVersion()J
    .registers 3

    .line 639
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mVersion:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;->getMinorVersion()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMirrorModePropertyName()Ljava/lang/String;
    .registers 2

    .line 554
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getMirrorModePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOptzChargControlPropertyName()Ljava/lang/String;
    .registers 2

    .line 312
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mChargingControl:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;->getOptzChargControlPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOverChargProtControlPropertyName()Ljava/lang/String;
    .registers 2

    .line 307
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mChargingControl:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;->getOverChargProtControlPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPatchVersion()J
    .registers 3

    .line 644
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mVersion:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/VersionAdapter;->getPatchVersion()J

    move-result-wide v0

    return-wide v0
.end method

.method public getPhishingDetectionCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 257
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPhishingDetection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PhishingDetectionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PhishingDetectionAdapter;->getCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPinScrambleSystemPropertyName()Ljava/lang/String;
    .registers 2

    .line 262
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPinScramble:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PinScrambleAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PinScrambleAdapter;->getSystemPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPolicyDisabledState()I
    .registers 2

    .line 332
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getPolicyDisabledState()I

    move-result v0

    return v0
.end method

.method public getPolicyEnabledState()I
    .registers 2

    .line 337
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getPolicyEnabledState()I

    move-result v0

    return v0
.end method

.method public getPowerOffCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 267
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPowerOff:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;->getCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPowerOffGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 272
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPowerOff:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;->getGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPowerSaveSecMaxPropertyName()Ljava/lang/String;
    .registers 2

    .line 514
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getPowerSaveSecMaxPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProfileOwner()Landroid/content/ComponentName;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 387
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getProfileOwner()Landroid/content/ComponentName;

    move-result-object v0

    return-object v0
.end method

.method public getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;
    .registers 3
    .param p1, "user"    # Landroid/os/UserHandle;

    .line 382
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object v0

    return-object v0
.end method

.method public getProtectedLockScreenSecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 282
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mProtectedLockScreen:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProtectedLockScreenAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProtectedLockScreenAdapter;->getSecurePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProtectedPackages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 287
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mProxyAutoConfig:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProxyAutoConfigAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ProxyAutoConfigAdapter;->getProtectedPackages()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getRDPPropertyName()Ljava/lang/String;
    .registers 2

    .line 499
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getRDPPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getReadyForAllProperty()Ljava/lang/String;
    .registers 2

    .line 564
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getReadyForAllProperty()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getReadyForCrossControlProperty()Ljava/lang/String;
    .registers 2

    .line 574
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getReadyForCrossControlProperty()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getReadyForPcLockProperty()Ljava/lang/String;
    .registers 2

    .line 569
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getReadyForPcLockProperty()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeModeCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 579
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSafeMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;->getCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeModeGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 584
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSafeMode:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SafeModeAdapter;->getGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3
    .param p1, "property"    # Ljava/lang/String;

    .line 589
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSecureMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getSerialNumber()Ljava/lang/String;
    .registers 2

    .line 167
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mHardware:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;->getSerialNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServiceProxyName()Ljava/lang/String;
    .registers 2

    .line 629
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mTrafficRedirection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;->getServiceProxyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getShareMobileDataPropertyName()Ljava/lang/String;
    .registers 2

    .line 509
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getShareMobileDataPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getStreamingPropertyName()Ljava/lang/String;
    .registers 2

    .line 524
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getStreamingPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSystemSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3
    .param p1, "property"    # Ljava/lang/String;

    .line 614
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSystemMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getTvModePropertyName()Ljava/lang/String;
    .registers 2

    .line 534
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getTvModePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVideoChatModePropertyName()Ljava/lang/String;
    .registers 2

    .line 539
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getVideoChatModePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getW365ModePropertyName()Ljava/lang/String;
    .registers 2

    .line 549
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getW365ModePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWebcamPropertyName()Ljava/lang/String;
    .registers 2

    .line 489
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->getWebcamPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWifiBlocklistGlobalPropertyName()Ljava/lang/String;
    .registers 2

    .line 649
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mWifiBlockList:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;->getGlobalPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWifiCallingTilesToBeHidden()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation

    .line 702
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mWifiCalling:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiCallingAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiCallingAdapter;->getWifiCallingTilesToBeHidden()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getWifiSecuritySecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 659
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mWifiSecurity:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiSecurityAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiSecurityAdapter;->getSecurePropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isDeviceManaged()Z
    .registers 2

    .line 412
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->isDeviceManaged()Z

    move-result v0

    return v0
.end method

.method public isDeviceOwnerApp(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 402
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->isDeviceOwnerApp(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isEnhancedDataRoamingEnabled()Z
    .registers 2

    .line 707
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mEnhancedDataRoaming:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;->isEnhancedDataRoamingEnabled()Z

    move-result v0

    return v0
.end method

.method public isOrganizationOwnedDeviceWithManagedProfile()Z
    .registers 2

    .line 377
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result v0

    return v0
.end method

.method public isProfileOwnerApp(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 397
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isSecureHardware()Z
    .registers 2

    .line 162
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mHardware:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/HardwareAdapter;->isSecureHardware()Z

    move-result v0

    return v0
.end method

.method public isSupported()Z
    .registers 2

    .line 484
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mReadyFor:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->isSupported()Z

    move-result v0

    return v0
.end method

.method public putGlobalSettingInt(Ljava/lang/String;I)V
    .registers 4
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 142
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mGlobalMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;->putInt(Ljava/lang/String;I)V

    .line 143
    return-void
.end method

.method public putGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 157
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mGlobalMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/GlobalMotorolaSettingsAdapter;->putString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public putSecureSettingInt(Ljava/lang/String;I)V
    .registers 4
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 604
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSecureMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->putInt(Ljava/lang/String;I)V

    .line 605
    return-void
.end method

.method public putSecureSettingIntForUser(Ljava/lang/String;II)V
    .registers 5
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # I
    .param p3, "userId"    # I

    .line 599
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSecureMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->putIntForUser(Ljava/lang/String;II)V

    .line 600
    return-void
.end method

.method public putSecureSettingString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 609
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSecureMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    return-void
.end method

.method public putSystemSettingIntForUser(Ljava/lang/String;II)V
    .registers 5
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # I
    .param p3, "userId"    # I

    .line 619
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mSystemMotorolaSettings:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SystemMotorolaSettingsAdapter;->putIntForUser(Ljava/lang/String;II)V

    .line 620
    return-void
.end method

.method public redirectTcpTraffic(ZLjava/lang/String;I[II)V
    .registers 12
    .param p1, "state"    # Z
    .param p2, "hostString"    # Ljava/lang/String;
    .param p3, "port"    # I
    .param p4, "uidList"    # [I
    .param p5, "userId"    # I

    .line 624
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mTrafficRedirection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/TrafficRedirectionAdapter;->redirectTcpTraffic(ZLjava/lang/String;I[II)V

    .line 625
    return-void
.end method

.method public resetMinimumRequiredWifiSecurityLevelByMotoDpms()V
    .registers 2

    .line 442
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->resetMinimumRequiredWifiSecurityLevelByMotoDpms()V

    .line 443
    return-void
.end method

.method public resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 3
    .param p1, "key"    # Ljava/lang/String;

    .line 372
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    .line 373
    return-void
.end method

.method public resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 3
    .param p1, "key"    # Ljava/lang/String;

    .line 367
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    .line 368
    return-void
.end method

.method public resetWifiSsidPolicyByMotoDpms()V
    .registers 2

    .line 432
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->resetWifiSsidPolicyByMotoDpms()V

    .line 433
    return-void
.end method

.method public setActiveAdmin(Landroid/content/ComponentName;ZI)V
    .registers 5
    .param p1, "policyReceiver"    # Landroid/content/ComponentName;
    .param p2, "refreshing"    # Z
    .param p3, "userHandle"    # I

    .line 422
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->setActiveAdmin(Landroid/content/ComponentName;ZI)V

    .line 423
    return-void
.end method

.method public setAppConnectionRestrictions(II[IZI)V
    .registers 12
    .param p1, "filterType"    # I
    .param p2, "connectionType"    # I
    .param p3, "uids"    # [I
    .param p4, "allApps"    # Z
    .param p5, "userId"    # I

    .line 478
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFirewallByAppConnection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->setAppConnectionRestrictions(II[IZI)V

    .line 480
    return-void
.end method

.method public setFdrProtection(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 457
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFdrProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->setFdrProtection(Z)V

    .line 458
    return-void
.end method

.method public setFotaProtection(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mFotaProtection:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->setFotaProtection(Z)V

    .line 133
    return-void
.end method

.method public setGridLayout(Ljava/lang/String;)V
    .registers 3
    .param p1, "gridName"    # Ljava/lang/String;

    .line 688
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->setGridLayout(Ljava/lang/String;)V

    .line 689
    return-void
.end method

.method public setHomeScreenLock(Z)V
    .registers 3
    .param p1, "state"    # Z

    .line 235
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->setHomeScreenLock(Z)V

    .line 236
    return-void
.end method

.method public setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V
    .registers 3
    .param p1, "level"    # I

    .line 437
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V

    .line 438
    return-void
.end method

.method public setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .param p3, "feature"    # Ljava/lang/String;

    .line 362
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 363
    return-void
.end method

.method public setPowerOff(Z)V
    .registers 3
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mPowerOff:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/PowerOffAdapter;->setPowerOff(Z)V

    .line 278
    return-void
.end method

.method public setProfileTabNamesInLauncher(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "profileTabNames"    # Landroid/os/Bundle;

    .line 679
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mLauncher:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->setProfileTabNames(Landroid/os/Bundle;)V

    .line 680
    return-void
.end method

.method public setUidBlockedOnUnsecureNetworks(IZ)V
    .registers 4
    .param p1, "uid"    # I
    .param p2, "isBlocked"    # Z

    .line 654
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mWifiBlockList:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;->setUidBlockedOnUnsecureNetworks(IZ)V

    .line 655
    return-void
.end method

.method public setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .param p3, "feature"    # Ljava/lang/String;

    .line 357
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 358
    return-void
.end method

.method public setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 3
    .param p1, "wifiPolicy"    # Landroid/app/admin/WifiSsidPolicy;

    .line 427
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;->mDevicePolicyManager:Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V

    .line 428
    return-void
.end method
