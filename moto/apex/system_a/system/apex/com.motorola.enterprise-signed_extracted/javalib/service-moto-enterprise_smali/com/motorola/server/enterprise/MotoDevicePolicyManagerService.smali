.class public Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;
.super Lcom/android/server/SystemService;
.source "MotoDevicePolicyManagerService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# static fields
.field public static final DEBUG_LOG:Z

.field private static final DEVICE_IDLE_SERVICE:Ljava/lang/String; = "deviceidle"

.field public static final LOG_TAG:Ljava/lang/String;

.field static final LOG_TAG_GLOBAL_RECEIVER:Ljava/lang/String;

.field static final LOG_TAG_RECEIVER:Ljava/lang/String;

.field private static final MAX_COMMON_INTENT_FILTER_PRIORITY:I = 0x3e7

.field private static final MOTO_DPMS_VERSION:Ljava/lang/String; = "moto_dpms_version.txt"

.field private static final PACKAGE_DATA_SCHEME:Ljava/lang/String; = "package"

.field public static final PACKAGE_INFO_FLAGS:I = 0x0

.field private static final TILES_SETTING:Ljava/lang/String; = "sysui_qs_tiles"


# instance fields
.field private mAddBrowserBookmarksUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;

.field private mAddContactsUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;

.field private final mAirplaneModePolicy:Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

.field private mAllFilesAccessPolicy:Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

.field private mAnalyticsDataBuilder:Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;

.field private final mAppAutoLaunchPolicy:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

.field private final mAppsControlPolicy:Lcom/motorola/server/enterprise/system/AppsControlPolicy;

.field private final mAscSoftwareUpdatePolicy:Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

.field private final mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

.field private final mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

.field private mBluetoothProfilePolicy:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

.field private mBrightnessPolicy:Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

.field private mCallAndMessageControlPolicy:Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;

.field private final mChargingControlPolicy:Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

.field private final mContext:Landroid/content/Context;

.field private mCurrentUser:I

.field private mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

.field private final mDateTimePolicy:Lcom/motorola/server/enterprise/system/DateTimePolicy;

.field private final mDeleteLauncherItemsPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

.field private mDeleteLauncherItemsUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;

.field private mDeviceAdminPolicy:Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

.field private final mDeviceIdleService:Landroid/os/IDeviceIdleController;

.field private mDisableSimCardsPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

.field private final mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

.field private mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

.field private final mDisplayAndTextCustomizationPolicy:Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;

.field private mDisplayOverTheOtherAppsPolicy:Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;

.field private mDomainAccountsControlPolicy:Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

.field private final mEmergencyDialerPolicy:Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

.field private mEsimOneProfilePolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

.field private mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

.field private final mFDRPolicy:Lcom/motorola/server/enterprise/system/FDRPolicy;

.field private final mFdrOnCopePolicy:Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

.field private final mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

.field private final mGeneralIntentFilter:Landroid/content/IntentFilter;

.field private final mGlobalIntentFilter:Landroid/content/IntentFilter;

.field private final mGlobalPackageIntentFilter:Landroid/content/IntentFilter;

.field private final mGlobalReceiver:Landroid/content/BroadcastReceiver;

.field private final mHomeScreenLockPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

.field private final mHotspotSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

.field private final mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

.field private final mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

.field private final mLockScreenPolicy:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

.field private mLockSimByCarrierPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

.field private mLogger:Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;

.field private final mMacAddressRandomizationPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

.field private final mMobileDataSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

.field private mModifySystemSettingsPolicy:Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

.field private mMotoRestrictionsHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

.field private mMotoSettings:Lcom/motorola/motosettings/MotoSettings;

.field private final mNetworkControlPolicy:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

.field private final mNfcPolicy:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mPhishingDetectionPolicy:Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;

.field private final mPinScramblePolicy:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

.field private final mPlayAllSoundsOnSpeaker:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

.field private mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

.field private mPolicyResetter:Lcom/motorola/server/enterprise/resetter/PolicyResetter;

.field private mPolicyStatus:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

.field private final mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

.field private final mPowerOffPolicy:Lcom/motorola/server/enterprise/system/PowerOffPolicy;

.field private final mProfileTabNamesPolicy:Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

.field private final mProtectedLockScreenPolicy:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

.field private final mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

.field private final mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private final mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

.field private final mSafeModePolicy:Lcom/motorola/server/enterprise/system/SafeModePolicy;

.field private final mService:Landroid/os/IBinder;

.field private mSetContactsPolicy:Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

.field private mSetShortcutsController:Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;

.field private mSettingsAccessControlPolicy:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

.field private final mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

.field private mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

.field private mSoundAndVibrationPolicy:Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

.field private mUsageAccessPolicy:Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

.field private final mUserManager:Landroid/os/UserManager;

.field private final mWallpaperPolicy:Lcom/motorola/server/enterprise/customization/WallpaperPolicy;

.field private final mWifiBlockListPolicy:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

.field private final mWifiPolicy:Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

.field private final mWifiSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAddBrowserBookmarksUseCase(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAddBrowserBookmarksUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAddContactsUseCase(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAddContactsUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAirplaneModePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAirplaneModePolicy:Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAllFilesAccessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAllFilesAccessPolicy:Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAnalyticsDataBuilder(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAnalyticsDataBuilder:Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppAutoLaunchPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAppAutoLaunchPolicy:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AppsControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAppsControlPolicy:Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAscSoftwareUpdatePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAscSoftwareUpdatePolicy:Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAutoRotationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryOptimizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatterySaverPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/BatterySaverPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBluetoothProfilePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBluetoothProfilePolicy:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBrightnessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBrightnessPolicy:Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallAndMessageControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCallAndMessageControlPolicy:Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChargingControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ChargingControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mChargingControlPolicy:Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentUser(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCurrentUser:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCustomizationFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDateTimePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DateTimePolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDateTimePolicy:Lcom/motorola/server/enterprise/system/DateTimePolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeleteLauncherItemsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeleteLauncherItemsPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeleteLauncherItemsUseCase(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeleteLauncherItemsUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceAdminPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeviceAdminPolicy:Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisableSimCardsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableSimCardsPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisableWifiQRCodeSharingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisplayAlwaysOnWhileChargingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisplayAndTextCustomizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayAndTextCustomizationPolicy:Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisplayOverTheOtherAppsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayOverTheOtherAppsPolicy:Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDomainAccountsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDomainAccountsControlPolicy:Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEmergencyDialerPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEmergencyDialerPolicy:Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEsimOneProfilePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEsimOneProfilePolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEsimOnlyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFDRPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/FDRPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFDRPolicy:Lcom/motorola/server/enterprise/system/FDRPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFdrOnCopePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFdrOnCopePolicy:Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFirewallSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHomeScreenLockPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mHomeScreenLockPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHotspotSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mHotspotSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLockScreenPolicy:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLockSimByCarrierPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLockSimByCarrierPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMacAddressRandomizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMacAddressRandomizationPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMobileDataSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMobileDataSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmModifySystemSettingsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mModifySystemSettingsPolicy:Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoRestrictionsHandler(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoRestrictionsHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/motosettings/MotoSettings;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoSettings:Lcom/motorola/motosettings/MotoSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mNetworkControlPolicy:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNfcPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/NfcPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mNfcPolicy:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/pm/PackageManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPhishingDetectionPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPhishingDetectionPolicy:Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPinScramblePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PinScramblePolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPinScramblePolicy:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlayAllSoundsOnSpeaker(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPlayAllSoundsOnSpeaker:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPolicyFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPolicyResetter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/resetter/PolicyResetter;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyResetter:Lcom/motorola/server/enterprise/resetter/PolicyResetter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPolicyStatus(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/debugtools/PolicyStatus;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyStatus:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerOffPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerOffPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPowerOffPolicy:Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProfileTabNamesPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProfileTabNamesPolicy:Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProtectedLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProtectedLockScreenPolicy:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProxyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReadyForPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSafeModePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/SafeModePolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSafeModePolicy:Lcom/motorola/server/enterprise/system/SafeModePolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSetContactsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSetContactsPolicy:Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSetShortcutsController(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSetShortcutsController:Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettingsAccessControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSettingsAccessControlPolicy:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSimUnlockAttemptsSinceCardPowerUp(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSingleSimSlotPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoundAndVibrationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSoundAndVibrationPolicy:Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsageAccessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/UsageAccessPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mUsageAccessPolicy:Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWallpaperPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/WallpaperPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWallpaperPolicy:Lcom/motorola/server/enterprise/customization/WallpaperPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiBlockListPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiBlockListPolicy:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiPolicy:Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->checkCallingGet()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreapplyRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->reapplyRemoteControlPolicy(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshPolicies(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->refreshPolicies(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartUserRestrictionMotoSupportIntent(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->startUserRestrictionMotoSupportIntent(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smslogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 188
    const-class v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    .line 189
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - Receiver"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG_RECEIVER:Ljava/lang/String;

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - Global Receiver"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG_GLOBAL_RECEIVER:Ljava/lang/String;

    .line 191
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 13

    .line 374
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 283
    iput v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCurrentUser:I

    .line 285
    new-instance v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$1;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 311
    new-instance v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGlobalReceiver:Landroid/content/BroadcastReceiver;

    .line 586
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSimUnlockAttemptsSinceCardPowerUp:Ljava/util/Map;

    .line 588
    new-instance v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mService:Landroid/os/IBinder;

    .line 376
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 378
    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    .line 379
    invoke-static {p1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v7

    iput-object v7, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mUserManager:Landroid/os/UserManager;

    .line 380
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 381
    new-instance v2, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    invoke-direct {v2, p1}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiPolicy:Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    .line 382
    const-string v2, "deviceidle"

    .line 383
    invoke-static {v2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 382
    invoke-static {v2}, Landroid/os/IDeviceIdleController$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IDeviceIdleController;

    move-result-object v2

    iput-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeviceIdleService:Landroid/os/IDeviceIdleController;

    .line 384
    new-instance v8, Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v8, p1, v7}, Lcom/motorola/server/enterprise/a11n/Authorizer;-><init>(Landroid/content/Context;Landroid/os/UserManager;)V

    iput-object v8, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 385
    new-instance v9, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v9, v8}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;-><init>(Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v9, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 386
    const-class v2, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iput-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    .line 387
    new-instance v2, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    invoke-direct {v2, p1, v8, v1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V

    iput-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    .line 388
    new-instance v1, Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-direct {v1, p1, v9}, Lcom/motorola/server/enterprise/controller/MotoProxyController;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    .line 389
    new-instance v2, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    invoke-direct {v2, p1, v8, v1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/controller/MotoProxyController;)V

    iput-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    .line 390
    new-instance v2, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    invoke-direct {v2, p1, v1, v8}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/controller/MotoProxyController;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    .line 391
    new-instance v1, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    invoke-direct {v1, p1, v8}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    .line 392
    new-instance v10, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-object v1, v10

    move-object v2, p1

    move-object v4, v9

    move-object v5, v8

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;-><init>(Landroid/content/Context;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/os/UserManager;)V

    iput-object v10, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    .line 393
    new-instance v1, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    .line 394
    new-instance v1, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    invoke-direct {v1, p1, v8}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    .line 395
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    invoke-direct {v1, p1, v9}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mNfcPolicy:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    .line 396
    new-instance v1, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;

    invoke-direct {v1, p1, v8, v9, p0}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 397
    new-instance v1, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;

    invoke-direct {v1, p1, p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 398
    new-instance v1, Lcom/motorola/server/enterprise/system/FDRPolicy;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/system/FDRPolicy;-><init>()V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFDRPolicy:Lcom/motorola/server/enterprise/system/FDRPolicy;

    .line 399
    new-instance v1, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    invoke-direct {v1, p1, v9}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFdrOnCopePolicy:Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    .line 400
    new-instance v1, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    invoke-direct {v1, v9}, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAscSoftwareUpdatePolicy:Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    .line 401
    new-instance v1, Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPowerOffPolicy:Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    .line 402
    new-instance v1, Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-direct {v1, p1, v9}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    .line 403
    new-instance v1, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    invoke-direct {v1, v9}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEmergencyDialerPolicy:Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    .line 404
    new-instance v1, Lcom/motorola/server/enterprise/system/SafeModePolicy;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/system/SafeModePolicy;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSafeModePolicy:Lcom/motorola/server/enterprise/system/SafeModePolicy;

    .line 405
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    invoke-direct {v1, p1, v7}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;-><init>(Landroid/content/Context;Landroid/os/UserManager;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAirplaneModePolicy:Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    .line 406
    new-instance v1, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWallpaperPolicy:Lcom/motorola/server/enterprise/customization/WallpaperPolicy;

    .line 407
    new-instance v1, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mHomeScreenLockPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

    .line 408
    new-instance v1, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

    invoke-direct {v1, p1, v9, v8}, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeleteLauncherItemsPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

    .line 409
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    invoke-direct {v1, p1, v9}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    .line 411
    new-instance v1, Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    invoke-direct {v1, p1, v9, v8}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAppsControlPolicy:Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    .line 412
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    invoke-direct {v1, p1, v9}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mNetworkControlPolicy:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    .line 414
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGeneralIntentFilter:Landroid/content/IntentFilter;

    const/16 v2, 0x3e7

    .line 415
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 416
    const-string v3, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 418
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    iput-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGlobalIntentFilter:Landroid/content/IntentFilter;

    .line 419
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 420
    const-string v3, "android.intent.action.USER_ADDED"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 421
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->hasMotoDevicePolicyAdapterService()Z

    move-result v3

    if-eqz v3, :cond_146

    .line 422
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getActionDeviceOwnerChangedName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 423
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getActionProfileOwnerChangedName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 425
    :cond_146
    const-string v0, "android.intent.action.MANAGED_PROFILE_REMOVED"

    invoke-virtual {v1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 427
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGlobalPackageIntentFilter:Landroid/content/IntentFilter;

    .line 428
    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 429
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 430
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 431
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 433
    new-instance v0, Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPinScramblePolicy:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    .line 435
    new-instance v0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProtectedLockScreenPolicy:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    .line 438
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMobileDataSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    .line 440
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    .line 441
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mHotspotSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    .line 442
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    invoke-direct {v0, p1, v9, v8}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiBlockListPolicy:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    .line 444
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSoundAndVibrationPolicy:Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    .line 445
    new-instance v0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLockScreenPolicy:Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    .line 446
    new-instance v0, Lcom/motorola/server/enterprise/system/DateTimePolicy;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/system/DateTimePolicy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDateTimePolicy:Lcom/motorola/server/enterprise/system/DateTimePolicy;

    .line 447
    new-instance v0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mChargingControlPolicy:Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    .line 448
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPhishingDetectionPolicy:Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;

    .line 449
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    invoke-direct {v0, p1, v9}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMacAddressRandomizationPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    .line 450
    new-instance v0, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPlayAllSoundsOnSpeaker:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    .line 452
    new-instance v0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/TextCustomizationImpl;-><init>(Landroid/content/Context;)V

    .line 453
    new-instance v1, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;-><init>(Landroid/content/Context;)V

    .line 454
    new-instance v2, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;

    invoke-direct {v2, p1, v9, v0, v1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;)V

    iput-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayAndTextCustomizationPolicy:Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;

    .line 456
    new-instance p1, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0, v9, v8}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAppAutoLaunchPolicy:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    .line 457
    new-instance p1, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    invoke-direct {p1, v9}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProfileTabNamesPolicy:Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    .line 458
    new-instance p1, Lcom/motorola/motosettings/MotoSettings;

    invoke-direct {p1}, Lcom/motorola/motosettings/MotoSettings;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoSettings:Lcom/motorola/motosettings/MotoSettings;

    return-void
.end method

.method private checkCallingGet()V
    .registers 1

    .line 3609
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    return-void
.end method

.method private createShowMotoAdminSupportIntent(Landroid/content/ComponentName;I)Landroid/content/Intent;
    .registers 5

    .line 3685
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SHOW_ADMIN_SUPPORT_DETAILS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3686
    const-string v1, "android.intent.extra.USER_ID"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3687
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAddDeviceAdminComponentName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/high16 p0, 0x10000000

    .line 3688
    invoke-virtual {v0, p0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    return-object v0
.end method

.method private getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 3619
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 370
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private reapplyRemoteControlPolicy(Landroid/content/Intent;)V
    .registers 3

    .line 3639
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->reapplyPolicy(Landroid/content/Intent;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private refreshPolicies(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 3632
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->refresh(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 3633
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->refresh()V

    .line 3634
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->refresh(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 3635
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDateTimePolicy:Lcom/motorola/server/enterprise/system/DateTimePolicy;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getTimeFormat()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->setTimeFormat(I)Z

    return-void
.end method

.method private saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 3628
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 3693
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 3694
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private startUserRestrictionMotoSupportIntent(ILjava/lang/String;)V
    .registers 5

    .line 3661
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 3662
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_19

    .line 3665
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object v1

    if-eqz v1, :cond_19

    .line 3667
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_19

    :catch_17
    move-exception p0

    goto :goto_2f

    :cond_19
    :goto_19
    if-nez v0, :cond_1c

    return-void

    .line 3675
    :cond_1c
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->createShowMotoAdminSupportIntent(Landroid/content/ComponentName;I)Landroid/content/Intent;

    move-result-object v0

    .line 3676
    const-string v1, "moto.app.extra.RESTRICTION"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3677
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2e} :catch_17

    goto :goto_38

    .line 3679
    :goto_2f
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_38
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_5

    goto :goto_13

    .line 566
    :cond_5
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    .line 567
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->start(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 568
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->start(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    :goto_13
    return-void
.end method

.method public onStart()V
    .registers 65

    move-object/from16 v0, p0

    .line 463
    const-string v1, "mot_device_policy"

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mService:Landroid/os/IBinder;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 465
    new-instance v1, Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;-><init>()V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLogger:Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;

    .line 466
    new-instance v1, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v5, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v6, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v7, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLogger:Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    .line 469
    iget-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGeneralIntentFilter:Landroid/content/IntentFilter;

    const/4 v4, 0x2

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 470
    iget-object v5, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGlobalReceiver:Landroid/content/BroadcastReceiver;

    iget-object v7, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGlobalIntentFilter:Landroid/content/IntentFilter;

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 472
    iget-object v11, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v12, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGlobalReceiver:Landroid/content/BroadcastReceiver;

    iget-object v13, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mGlobalPackageIntentFilter:Landroid/content/IntentFilter;

    const/4 v15, 0x0

    const/16 v16, 0x2

    const/4 v14, 0x0

    invoke-virtual/range {v11 .. v16}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 475
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    .line 476
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableSimCardsPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    .line 477
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    .line 478
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEsimOneProfilePolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    .line 479
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLockSimByCarrierPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    .line 482
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBluetoothProfilePolicy:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    .line 483
    new-instance v1, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSettingsAccessControlPolicy:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    .line 485
    new-instance v1, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeviceAdminPolicy:Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    .line 486
    new-instance v1, Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayOverTheOtherAppsPolicy:Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;

    .line 487
    new-instance v1, Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/system/UsageAccessPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mUsageAccessPolicy:Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    .line 488
    new-instance v1, Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAllFilesAccessPolicy:Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    .line 489
    new-instance v1, Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mModifySystemSettingsPolicy:Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    .line 490
    new-instance v1, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDomainAccountsControlPolicy:Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    .line 491
    new-instance v1, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBrightnessPolicy:Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

    .line 492
    new-instance v1, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    .line 493
    new-instance v1, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    .line 495
    new-instance v1, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSetShortcutsController:Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;

    .line 496
    new-instance v1, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeleteLauncherItemsUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;

    .line 498
    new-instance v1, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    .line 500
    new-instance v1, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v1, v2, v3, v4}, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSetContactsPolicy:Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

    .line 503
    new-instance v1, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAddContactsUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;

    .line 505
    new-instance v1, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    invoke-direct {v1, v2}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;-><init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAddBrowserBookmarksUseCase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;

    .line 507
    new-instance v1, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v5, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v6, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    iget-object v7, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v8, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLogger:Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAnalyticsDataBuilder:Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;

    .line 510
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-direct {v1, v2}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;-><init>(Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCallAndMessageControlPolicy:Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;

    .line 512
    new-instance v1, Lcom/motorola/server/enterprise/resetter/PolicyResetter;

    move-object v3, v1

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v5, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v6, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    iget-object v7, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    iget-object v8, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBluetoothProfilePolicy:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    iget-object v9, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    iget-object v10, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    iget-object v11, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    iget-object v12, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    iget-object v13, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    iget-object v14, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    iget-object v15, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    move-object/from16 v16, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFDRPolicy:Lcom/motorola/server/enterprise/system/FDRPolicy;

    move-object/from16 v17, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFdrOnCopePolicy:Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    move-object/from16 v18, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSettingsAccessControlPolicy:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    move-object/from16 v19, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPowerOffPolicy:Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    move-object/from16 v20, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAirplaneModePolicy:Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    move-object/from16 v21, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPinScramblePolicy:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    move-object/from16 v22, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mProtectedLockScreenPolicy:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    move-object/from16 v23, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMobileDataSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    move-object/from16 v24, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    move-object/from16 v25, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mHotspotSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    move-object/from16 v26, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiBlockListPolicy:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    move-object/from16 v27, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAscSoftwareUpdatePolicy:Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    move-object/from16 v28, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEmergencyDialerPolicy:Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    move-object/from16 v29, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSafeModePolicy:Lcom/motorola/server/enterprise/system/SafeModePolicy;

    move-object/from16 v30, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mChargingControlPolicy:Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    move-object/from16 v31, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMacAddressRandomizationPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    move-object/from16 v32, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mWifiPolicy:Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    move-object/from16 v33, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mHomeScreenLockPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

    move-object/from16 v34, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDeleteLauncherItemsPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

    move-object/from16 v35, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableSimCardsPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    move-object/from16 v36, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    move-object/from16 v37, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAppAutoLaunchPolicy:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    move-object/from16 v38, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    move-object/from16 v39, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    move-object/from16 v40, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mNetworkControlPolicy:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-object/from16 v41, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    move-object/from16 v42, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEsimOneProfilePolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    move-object/from16 v43, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    move-object/from16 v44, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mSetContactsPolicy:Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

    move-object/from16 v45, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPlayAllSoundsOnSpeaker:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    move-object/from16 v46, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLockSimByCarrierPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    move-object/from16 v47, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAllFilesAccessPolicy:Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    move-object/from16 v48, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mUsageAccessPolicy:Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    move-object/from16 v49, v2

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mModifySystemSettingsPolicy:Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    move-object/from16 v50, v2

    invoke-direct/range {v3 .. v50}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;Lcom/motorola/server/enterprise/controller/MotoProxyController;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;Lcom/motorola/server/enterprise/system/FDRPolicy;Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;Lcom/motorola/server/enterprise/system/PowerOffPolicy;Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;Lcom/motorola/server/enterprise/system/PinScramblePolicy;Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;Lcom/motorola/server/enterprise/system/SafeModePolicy;Lcom/motorola/server/enterprise/system/ChargingControlPolicy;Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;Lcom/motorola/server/enterprise/connectivity/WifiPolicy;Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;Lcom/motorola/server/enterprise/system/PowerControlPolicy;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;Lcom/motorola/server/enterprise/system/UsageAccessPolicy;Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyResetter:Lcom/motorola/server/enterprise/resetter/PolicyResetter;

    .line 528
    new-instance v1, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mService:Landroid/os/IBinder;

    .line 529
    invoke-static {v3}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v52

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableSimCardsPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    iget-object v5, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    iget-object v6, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    iget-object v7, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    iget-object v8, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    iget-object v9, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAppsControlPolicy:Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    iget-object v10, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    iget-object v11, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    iget-object v12, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    iget-object v13, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    move-object/from16 v50, v1

    move-object/from16 v51, v2

    move-object/from16 v53, v3

    move-object/from16 v54, v4

    move-object/from16 v55, v5

    move-object/from16 v56, v6

    move-object/from16 v57, v7

    move-object/from16 v58, v8

    move-object/from16 v59, v9

    move-object/from16 v60, v10

    move-object/from16 v61, v11

    move-object/from16 v62, v12

    move-object/from16 v63, v13

    invoke-direct/range {v50 .. v63}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;Lcom/motorola/server/enterprise/system/AppsControlPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoRestrictionsHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    .line 536
    new-instance v1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    iget-object v15, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mContext:Landroid/content/Context;

    iget-object v2, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v3, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v4, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v5, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mLogger:Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;

    iget-object v6, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mUserManager:Landroid/os/UserManager;

    iget-object v7, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mService:Landroid/os/IBinder;

    iget-object v8, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mMotoRestrictionsHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    move-object v14, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    move-object/from16 v22, v8

    invoke-direct/range {v14 .. v22}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;Landroid/os/UserManager;Landroid/os/IBinder;Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;)V

    iput-object v1, v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyStatus:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    return-void
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 7

    .line 543
    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v0

    .line 544
    iput v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mCurrentUser:I

    .line 545
    sget-boolean v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v1, :cond_20

    .line 546
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "User switched. SendingUserId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    :cond_20
    new-instance v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;

    invoke-direct {v1, p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;I)V

    .line 559
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 560
    invoke-super {p0, p1, p2}, Lcom/android/server/SystemService;->onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V

    return-void
.end method

.method public resetPolicies()V
    .registers 1

    .line 3647
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyResetter:Lcom/motorola/server/enterprise/resetter/PolicyResetter;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->reset()V

    return-void
.end method

.method public resetPolicies(I)V
    .registers 2

    .line 3643
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->mPolicyResetter:Lcom/motorola/server/enterprise/resetter/PolicyResetter;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->reset(I)V

    return-void
.end method
