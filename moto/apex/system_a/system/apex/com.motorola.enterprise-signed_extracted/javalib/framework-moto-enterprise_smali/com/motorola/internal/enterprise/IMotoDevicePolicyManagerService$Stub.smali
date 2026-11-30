.class public abstract Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;
.super Landroid/os/Binder;
.source "IMotoDevicePolicyManagerService.java"

# interfaces
.implements Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addFoldersToAppTray:I = 0xce

.field static final blacklist TRANSACTION_applySimPinLockPolicy:I = 0x31

.field static final blacklist TRANSACTION_canStopService:I = 0xa1

.field static final blacklist TRANSACTION_clearLicensedPackageName:I = 0x8

.field static final blacklist TRANSACTION_createMotoAdminSupportIntent:I = 0xe

.field static final blacklist TRANSACTION_deleteLauncherItems:I = 0x32

.field static final blacklist TRANSACTION_deleteLauncherItemsByCustomization:I = 0x33

.field static final blacklist TRANSACTION_disableMacAddressRandomization:I = 0x92

.field static final blacklist TRANSACTION_disableSimCards:I = 0x9a

.field static final blacklist TRANSACTION_disallowClearCacheForPackages:I = 0xa3

.field static final blacklist TRANSACTION_disallowClearDataForPackages:I = 0xa2

.field static final blacklist TRANSACTION_disallowDeviceSettingsChange:I = 0x57

.field static final blacklist TRANSACTION_disallowLockScreenCustomization:I = 0x7d

.field static final blacklist TRANSACTION_disallowQuickSettingsOnLockScreen:I = 0x7f

.field static final blacklist TRANSACTION_disallowRecentApps:I = 0xcb

.field static final blacklist TRANSACTION_doEnterpriseDoublePressAction:I = 0x44

.field static final blacklist TRANSACTION_doEnterpriseDoublePressRedKeyAction:I = 0x69

.field static final blacklist TRANSACTION_doEnterpriseLongPressAction:I = 0x45

.field static final blacklist TRANSACTION_doEnterpriseLongPressRedKeyAction:I = 0x68

.field static final blacklist TRANSACTION_doEnterpriseSideKeyAction:I = 0x46

.field static final blacklist TRANSACTION_doEnterpriseSinglePressRedKeyAction:I = 0x67

.field static final blacklist TRANSACTION_enforceLicense:I = 0x6

.field static final blacklist TRANSACTION_enroll:I = 0x5

.field static final blacklist TRANSACTION_getAutoRotationPolicyType:I = 0xb6

.field static final blacklist TRANSACTION_getBlockedBtProfiles:I = 0x3c

.field static final blacklist TRANSACTION_getBrightnessLevel:I = 0x77

.field static final blacklist TRANSACTION_getBrightnessPriority:I = 0x76

.field static final blacklist TRANSACTION_getChargingControl:I = 0x87

.field static final blacklist TRANSACTION_getCustomShutdownLogoFilePath:I = 0x43

.field static final blacklist TRANSACTION_getFDRPreventionState:I = 0x9

.field static final blacklist TRANSACTION_getFOTAPreventionState:I = 0x1b

.field static final blacklist TRANSACTION_getGlobalProxyType:I = 0x5e

.field static final blacklist TRANSACTION_getInterceptionIntentIfHasRestriction:I = 0xca

.field static final blacklist TRANSACTION_getLockScreenFeatureCustomizationStatus:I = 0x82

.field static final blacklist TRANSACTION_getLongPressPowerKeyCustomAction:I = 0xd2

.field static final blacklist TRANSACTION_getMajor:I = 0x2

.field static final blacklist TRANSACTION_getMinor:I = 0x3

.field static final blacklist TRANSACTION_getNFCState:I = 0xb

.field static final blacklist TRANSACTION_getNonBatteryOptimizedAppList:I = 0x19

.field static final blacklist TRANSACTION_getPersonalProfileTabName:I = 0xaa

.field static final blacklist TRANSACTION_getPoliciesAnalyticsValue:I = 0xcf

.field static final blacklist TRANSACTION_getProvisioningType:I = 0x2a

.field static final blacklist TRANSACTION_getQuickSettingsTilesListToBeHidden:I = 0x53

.field static final blacklist TRANSACTION_getQuickSettingsTilesListToBeShown:I = 0x54

.field static final blacklist TRANSACTION_getReadyForScreenTimeout:I = 0x1e

.field static final blacklist TRANSACTION_getRestriction:I = 0x2d

.field static final blacklist TRANSACTION_getRevision:I = 0x4

.field static final blacklist TRANSACTION_getSerialNumber:I = 0x8c

.field static final blacklist TRANSACTION_getSettingsString:I = 0x94

.field static final blacklist TRANSACTION_getThinkshieldMobileVersion:I = 0x29

.field static final blacklist TRANSACTION_getVersion:I = 0x1

.field static final blacklist TRANSACTION_getWorkProfileTabName:I = 0xab

.field static final blacklist TRANSACTION_hasUserRestriction:I = 0xd

.field static final blacklist TRANSACTION_injectKeyEvent:I = 0x25

.field static final blacklist TRANSACTION_injectKeyInput:I = 0x26

.field static final blacklist TRANSACTION_injectKeyMotion:I = 0x27

.field static final blacklist TRANSACTION_isAirplaneModeDisallowed:I = 0x62

.field static final blacklist TRANSACTION_isAllFilesAccessPolicyEnabledForComponent:I = 0xbc

.field static final blacklist TRANSACTION_isApnPolicyEnforced:I = 0x40

.field static final blacklist TRANSACTION_isAutoBootOnChargeEnforced:I = 0xb3

.field static final blacklist TRANSACTION_isAutoPowerOffEnabled:I = 0xb1

.field static final blacklist TRANSACTION_isAutoRotationPolicyEnforced:I = 0xb5

.field static final blacklist TRANSACTION_isBatterySaverDisallowed:I = 0x51

.field static final blacklist TRANSACTION_isBrightnessUserRestricted:I = 0x75

.field static final blacklist TRANSACTION_isDeviceAdminPolicyEnabled:I = 0x5a

.field static final blacklist TRANSACTION_isDeviceAdminPolicyEnabledForComponent:I = 0x5b

.field static final blacklist TRANSACTION_isDeviceSettingsChangeDisabled:I = 0x58

.field static final blacklist TRANSACTION_isDisableWifiQRCodeSharingEnforced:I = 0x9d

.field static final blacklist TRANSACTION_isDisallowedQuickSettingsOnLockScreen:I = 0x80

.field static final blacklist TRANSACTION_isDisplayAlwaysOnWhileChargingPolicyEnabled:I = 0xc1

.field static final blacklist TRANSACTION_isDisplayOverTheOtherAppsPolicyEnabled:I = 0x90

.field static final blacklist TRANSACTION_isDisplayOverTheOtherAppsPolicyEnabledForComponent:I = 0x91

.field static final blacklist TRANSACTION_isDndControlUserRestricted:I = 0x7b

.field static final blacklist TRANSACTION_isEmergencyDialerDisabled:I = 0x15

.field static final blacklist TRANSACTION_isEsimOneProfileEnforced:I = 0xbf

.field static final blacklist TRANSACTION_isEsimOnlyEnforced:I = 0xad

.field static final blacklist TRANSACTION_isEsimOnlyRestrictionEnabledForSlot:I = 0xae

.field static final blacklist TRANSACTION_isFdrOnCopePolicyEnabled:I = 0x85

.field static final blacklist TRANSACTION_isFotaAutoUpdateOverAnyDataNetworkEnabled:I = 0x22

.field static final blacklist TRANSACTION_isHotspotSecurityPolicyEnabled:I = 0x71

.field static final blacklist TRANSACTION_isMacAddressRandomizationDisabledForNetwork:I = 0x93

.field static final blacklist TRANSACTION_isMobileDataAlwaysOffEnabled:I = 0x4d

.field static final blacklist TRANSACTION_isMobileDataAlwaysOnEnabled:I = 0x4c

.field static final blacklist TRANSACTION_isMobileDataRestrictionEnabled:I = 0x4a

.field static final blacklist TRANSACTION_isMobileDataSecurityPolicyEnabled:I = 0x6d

.field static final blacklist TRANSACTION_isModifySystemSettingsPolicyEnabledForComponent:I = 0xb8

.field static final blacklist TRANSACTION_isOtaUpdateDisabled:I = 0x20

.field static final blacklist TRANSACTION_isPermissionStateLockedForPackage:I = 0xbd

.field static final blacklist TRANSACTION_isPersonalProfileTabNameEnforced:I = 0xa8

.field static final blacklist TRANSACTION_isPhishingDetectionEnforced:I = 0x8e

.field static final blacklist TRANSACTION_isPinScramblePolicyEnabled:I = 0x64

.field static final blacklist TRANSACTION_isPlayAllSoundsOnSpeakerEnforced:I = 0xc5

.field static final blacklist TRANSACTION_isPowerOffDisabled:I = 0x13

.field static final blacklist TRANSACTION_isProtectedLockScreenPolicyEnabled:I = 0x66

.field static final blacklist TRANSACTION_isProtectedPackage:I = 0x60

.field static final blacklist TRANSACTION_isQuickSettingsAllowUserEditEnabled:I = 0x56

.field static final blacklist TRANSACTION_isQuickSettingsTilesPolicyEnabled:I = 0x55

.field static final blacklist TRANSACTION_isReadyForSupported:I = 0x88

.field static final blacklist TRANSACTION_isRedKeyDisabled:I = 0x6b

.field static final blacklist TRANSACTION_isSafeModeDisabled:I = 0x17

.field static final blacklist TRANSACTION_isSecureHardware:I = 0x8b

.field static final blacklist TRANSACTION_isSimCardsRestrictionEnabled:I = 0x9b

.field static final blacklist TRANSACTION_isSimDisableForSlot:I = 0xc7

.field static final blacklist TRANSACTION_isSoundControlUserRestricted:I = 0x79

.field static final blacklist TRANSACTION_isSubscriptionLockedByEnterprise:I = 0xc8

.field static final blacklist TRANSACTION_isUnderCallAndMessagePolicy:I = 0xd0

.field static final blacklist TRANSACTION_isUnderSingleSimSlotPolicy:I = 0x39

.field static final blacklist TRANSACTION_isUnderSingleSimSlotPolicyForSlot:I = 0x3a

.field static final blacklist TRANSACTION_isUnsecureNetworksAllowed:I = 0x11

.field static final blacklist TRANSACTION_isUsageAccessPolicyEnabledForComponent:I = 0xba

.field static final blacklist TRANSACTION_isUserDisallowedToChangeLockScreen:I = 0x7e

.field static final blacklist TRANSACTION_isUserDisallowedToClearCache:I = 0xa4

.field static final blacklist TRANSACTION_isUserDisallowedToClearData:I = 0xa5

.field static final blacklist TRANSACTION_isVibrationControlUserRestricted:I = 0x7a

.field static final blacklist TRANSACTION_isWifiAlwaysOffEnabled:I = 0x4f

.field static final blacklist TRANSACTION_isWifiAlwaysOnEnabled:I = 0x4e

.field static final blacklist TRANSACTION_isWifiBlocklistPolicyEnabled:I = 0x73

.field static final blacklist TRANSACTION_isWifiRestrictionEnabled:I = 0x4b

.field static final blacklist TRANSACTION_isWifiSecurityPolicyEnabled:I = 0x6f

.field static final blacklist TRANSACTION_isWorkProfileTabNameEnforced:I = 0xa9

.field static final blacklist TRANSACTION_manageApps:I = 0x96

.field static final blacklist TRANSACTION_putSettingsString:I = 0x95

.field static final blacklist TRANSACTION_remoteControlServiceBindCheck:I = 0x28

.field static final blacklist TRANSACTION_removePreloadedPackage:I = 0x97

.field static final blacklist TRANSACTION_removeShortcuts:I = 0x37

.field static final blacklist TRANSACTION_setAllFilesAccess:I = 0xbb

.field static final blacklist TRANSACTION_setApnPolicyEnforced:I = 0x3f

.field static final blacklist TRANSACTION_setApnRestrictions:I = 0x3d

.field static final blacklist TRANSACTION_setAppAutoLaunchPolicy:I = 0xa6

.field static final blacklist TRANSACTION_setAutoBootOnCharge:I = 0xb2

.field static final blacklist TRANSACTION_setAutoPowerOff:I = 0xb0

.field static final blacklist TRANSACTION_setAutoRotationPolicy:I = 0xb4

.field static final blacklist TRANSACTION_setBlockedBtProfiles:I = 0x3b

.field static final blacklist TRANSACTION_setBookmarks:I = 0xc9

.field static final blacklist TRANSACTION_setBrightnessState:I = 0x74

.field static final blacklist TRANSACTION_setChargingControl:I = 0x86

.field static final blacklist TRANSACTION_setContacts:I = 0xc2

.field static final blacklist TRANSACTION_setContactsByCustomization:I = 0xc3

.field static final blacklist TRANSACTION_setCustomLogo:I = 0x41

.field static final blacklist TRANSACTION_setCustomLogoByCustomization:I = 0x42

.field static final blacklist TRANSACTION_setDeviceAdmin:I = 0x59

.field static final blacklist TRANSACTION_setDeviceLanguage:I = 0x2b

.field static final blacklist TRANSACTION_setDisableWifiQRCodeSharing:I = 0x9c

.field static final blacklist TRANSACTION_setDisallowAirplaneMode:I = 0x61

.field static final blacklist TRANSACTION_setDisallowBatterySaver:I = 0x50

.field static final blacklist TRANSACTION_setDisallowUnsecureNetworks:I = 0x10

.field static final blacklist TRANSACTION_setDisplayAlwaysOnWhileCharging:I = 0xc0

.field static final blacklist TRANSACTION_setDisplayAndText:I = 0x99

.field static final blacklist TRANSACTION_setDisplayOverTheOtherApps:I = 0x8f

.field static final blacklist TRANSACTION_setDomainAccountsControl:I = 0x9e

.field static final blacklist TRANSACTION_setDumpsysState:I = 0xcd

.field static final blacklist TRANSACTION_setEmergencyDialerDisabled:I = 0x14

.field static final blacklist TRANSACTION_setEnterpriseKeyRemapping:I = 0x47

.field static final blacklist TRANSACTION_setEsimOneProfile:I = 0xbe

.field static final blacklist TRANSACTION_setEsimOnly:I = 0xac

.field static final blacklist TRANSACTION_setFDRPreventionState:I = 0xa

.field static final blacklist TRANSACTION_setFOTAPreventionState:I = 0x1c

.field static final blacklist TRANSACTION_setFirewallByAppConnection:I = 0x1a

.field static final blacklist TRANSACTION_setFirewallByUrl:I = 0x5c

.field static final blacklist TRANSACTION_setFirewallByUrlByApp:I = 0x5f

.field static final blacklist TRANSACTION_setForceStopControlPolicy:I = 0xa0

.field static final blacklist TRANSACTION_setFotaAutoUpdateOverAnyDataNetworkEnabled:I = 0x21

.field static final blacklist TRANSACTION_setGlobalProxy:I = 0x5d

.field static final blacklist TRANSACTION_setGridLayout:I = 0xcc

.field static final blacklist TRANSACTION_setHomeScreenLock:I = 0x34

.field static final blacklist TRANSACTION_setHotspotSecurityPolicy:I = 0x70

.field static final blacklist TRANSACTION_setLockScreenCustomization:I = 0x81

.field static final blacklist TRANSACTION_setLockSimByCarrier:I = 0xc6

.field static final blacklist TRANSACTION_setMobileDataSecurityPolicy:I = 0x6c

.field static final blacklist TRANSACTION_setMobileDataState:I = 0x48

.field static final blacklist TRANSACTION_setModifySystemSettings:I = 0xb7

.field static final blacklist TRANSACTION_setNFCState:I = 0xc

.field static final blacklist TRANSACTION_setNavigationModePolicy:I = 0x7c

.field static final blacklist TRANSACTION_setNonBatteryOptimizedAppList:I = 0x18

.field static final blacklist TRANSACTION_setOtaUpdateDisabled:I = 0x1f

.field static final blacklist TRANSACTION_setPhishingDetectionState:I = 0x8d

.field static final blacklist TRANSACTION_setPinScramblePolicy:I = 0x63

.field static final blacklist TRANSACTION_setPlayAllSoundsOnSpeakerState:I = 0xc4

.field static final blacklist TRANSACTION_setPolicy:I = 0xd1

.field static final blacklist TRANSACTION_setPowerOffDisabled:I = 0x12

.field static final blacklist TRANSACTION_setPreferredApn:I = 0x3e

.field static final blacklist TRANSACTION_setProfileTabNames:I = 0xa7

.field static final blacklist TRANSACTION_setProtectedLockScreenPolicy:I = 0x65

.field static final blacklist TRANSACTION_setProtectedPackages:I = 0x98

.field static final blacklist TRANSACTION_setQuickSettingsTilesPolicy:I = 0x52

.field static final blacklist TRANSACTION_setReadyForScreenTimeout:I = 0x1d

.field static final blacklist TRANSACTION_setRedKeyDisabled:I = 0x6a

.field static final blacklist TRANSACTION_setRemoteControl:I = 0x24

.field static final blacklist TRANSACTION_setRestriction:I = 0x2c

.field static final blacklist TRANSACTION_setRestrictionState:I = 0x2e

.field static final blacklist TRANSACTION_setSafeModeDisabled:I = 0x16

.field static final blacklist TRANSACTION_setShortcuts:I = 0x35

.field static final blacklist TRANSACTION_setShortcutsByCustomization:I = 0x36

.field static final blacklist TRANSACTION_setSimPinLock:I = 0x2f

.field static final blacklist TRANSACTION_setSimPinUnlock:I = 0x30

.field static final blacklist TRANSACTION_setSingleSimSlot:I = 0x38

.field static final blacklist TRANSACTION_setSoftwareUpdatePreventionForAsc:I = 0x23

.field static final blacklist TRANSACTION_setSoundAndVibration:I = 0x78

.field static final blacklist TRANSACTION_setTimeFormat:I = 0x84

.field static final blacklist TRANSACTION_setTimeZone:I = 0x83

.field static final blacklist TRANSACTION_setUsageAccess:I = 0xb9

.field static final blacklist TRANSACTION_setWallpaper:I = 0x89

.field static final blacklist TRANSACTION_setWallpaperByCustomization:I = 0x8a

.field static final blacklist TRANSACTION_setWifiBlocklistPolicy:I = 0x72

.field static final blacklist TRANSACTION_setWifiRestrictionBySsid:I = 0xf

.field static final blacklist TRANSACTION_setWifiSecurityPolicy:I = 0x6e

.field static final blacklist TRANSACTION_setWifiState:I = 0x49

.field static final blacklist TRANSACTION_shutdown:I = 0xaf

.field static final blacklist TRANSACTION_storeLicensedPackageName:I = 0x7

.field static final blacklist TRANSACTION_verifyThinkShieldDomainControl:I = 0x9f


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 765
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 766
    const-string v0, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static whitelist asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 777
    :cond_4
    const-string v0, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 778
    instance-of v1, v0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    if-eqz v1, :cond_13

    .line 779
    check-cast v0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    return-object v0

    .line 781
    :cond_13
    new-instance v0, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_27c

    const/4 p0, 0x0

    return-object p0

    .line 1630
    :pswitch_5
    const-string p0, "getLongPressPowerKeyCustomAction"

    return-object p0

    .line 1626
    :pswitch_8
    const-string p0, "setPolicy"

    return-object p0

    .line 1622
    :pswitch_b
    const-string p0, "isUnderCallAndMessagePolicy"

    return-object p0

    .line 1618
    :pswitch_e
    const-string p0, "getPoliciesAnalyticsValue"

    return-object p0

    .line 1614
    :pswitch_11
    const-string p0, "addFoldersToAppTray"

    return-object p0

    .line 1610
    :pswitch_14
    const-string p0, "setDumpsysState"

    return-object p0

    .line 1606
    :pswitch_17
    const-string p0, "setGridLayout"

    return-object p0

    .line 1602
    :pswitch_1a
    const-string p0, "disallowRecentApps"

    return-object p0

    .line 1598
    :pswitch_1d
    const-string p0, "getInterceptionIntentIfHasRestriction"

    return-object p0

    .line 1594
    :pswitch_20
    const-string p0, "setBookmarks"

    return-object p0

    .line 1590
    :pswitch_23
    const-string p0, "isSubscriptionLockedByEnterprise"

    return-object p0

    .line 1586
    :pswitch_26
    const-string p0, "isSimDisableForSlot"

    return-object p0

    .line 1582
    :pswitch_29
    const-string p0, "setLockSimByCarrier"

    return-object p0

    .line 1578
    :pswitch_2c
    const-string p0, "isPlayAllSoundsOnSpeakerEnforced"

    return-object p0

    .line 1574
    :pswitch_2f
    const-string p0, "setPlayAllSoundsOnSpeakerState"

    return-object p0

    .line 1570
    :pswitch_32
    const-string p0, "setContactsByCustomization"

    return-object p0

    .line 1566
    :pswitch_35
    const-string p0, "setContacts"

    return-object p0

    .line 1562
    :pswitch_38
    const-string p0, "isDisplayAlwaysOnWhileChargingPolicyEnabled"

    return-object p0

    .line 1558
    :pswitch_3b
    const-string p0, "setDisplayAlwaysOnWhileCharging"

    return-object p0

    .line 1554
    :pswitch_3e
    const-string p0, "isEsimOneProfileEnforced"

    return-object p0

    .line 1550
    :pswitch_41
    const-string p0, "setEsimOneProfile"

    return-object p0

    .line 1546
    :pswitch_44
    const-string p0, "isPermissionStateLockedForPackage"

    return-object p0

    .line 1542
    :pswitch_47
    const-string p0, "isAllFilesAccessPolicyEnabledForComponent"

    return-object p0

    .line 1538
    :pswitch_4a
    const-string p0, "setAllFilesAccess"

    return-object p0

    .line 1534
    :pswitch_4d
    const-string p0, "isUsageAccessPolicyEnabledForComponent"

    return-object p0

    .line 1530
    :pswitch_50
    const-string p0, "setUsageAccess"

    return-object p0

    .line 1526
    :pswitch_53
    const-string p0, "isModifySystemSettingsPolicyEnabledForComponent"

    return-object p0

    .line 1522
    :pswitch_56
    const-string p0, "setModifySystemSettings"

    return-object p0

    .line 1518
    :pswitch_59
    const-string p0, "getAutoRotationPolicyType"

    return-object p0

    .line 1514
    :pswitch_5c
    const-string p0, "isAutoRotationPolicyEnforced"

    return-object p0

    .line 1510
    :pswitch_5f
    const-string p0, "setAutoRotationPolicy"

    return-object p0

    .line 1506
    :pswitch_62
    const-string p0, "isAutoBootOnChargeEnforced"

    return-object p0

    .line 1502
    :pswitch_65
    const-string p0, "setAutoBootOnCharge"

    return-object p0

    .line 1498
    :pswitch_68
    const-string p0, "isAutoPowerOffEnabled"

    return-object p0

    .line 1494
    :pswitch_6b
    const-string p0, "setAutoPowerOff"

    return-object p0

    .line 1490
    :pswitch_6e
    const-string p0, "shutdown"

    return-object p0

    .line 1486
    :pswitch_71
    const-string p0, "isEsimOnlyRestrictionEnabledForSlot"

    return-object p0

    .line 1482
    :pswitch_74
    const-string p0, "isEsimOnlyEnforced"

    return-object p0

    .line 1478
    :pswitch_77
    const-string p0, "setEsimOnly"

    return-object p0

    .line 1474
    :pswitch_7a
    const-string p0, "getWorkProfileTabName"

    return-object p0

    .line 1470
    :pswitch_7d
    const-string p0, "getPersonalProfileTabName"

    return-object p0

    .line 1466
    :pswitch_80
    const-string p0, "isWorkProfileTabNameEnforced"

    return-object p0

    .line 1462
    :pswitch_83
    const-string p0, "isPersonalProfileTabNameEnforced"

    return-object p0

    .line 1458
    :pswitch_86
    const-string p0, "setProfileTabNames"

    return-object p0

    .line 1454
    :pswitch_89
    const-string p0, "setAppAutoLaunchPolicy"

    return-object p0

    .line 1450
    :pswitch_8c
    const-string p0, "isUserDisallowedToClearData"

    return-object p0

    .line 1446
    :pswitch_8f
    const-string p0, "isUserDisallowedToClearCache"

    return-object p0

    .line 1442
    :pswitch_92
    const-string p0, "disallowClearCacheForPackages"

    return-object p0

    .line 1438
    :pswitch_95
    const-string p0, "disallowClearDataForPackages"

    return-object p0

    .line 1434
    :pswitch_98
    const-string p0, "canStopService"

    return-object p0

    .line 1430
    :pswitch_9b
    const-string p0, "setForceStopControlPolicy"

    return-object p0

    .line 1426
    :pswitch_9e
    const-string p0, "verifyThinkShieldDomainControl"

    return-object p0

    .line 1422
    :pswitch_a1
    const-string p0, "setDomainAccountsControl"

    return-object p0

    .line 1418
    :pswitch_a4
    const-string p0, "isDisableWifiQRCodeSharingEnforced"

    return-object p0

    .line 1414
    :pswitch_a7
    const-string p0, "setDisableWifiQRCodeSharing"

    return-object p0

    .line 1410
    :pswitch_aa
    const-string p0, "isSimCardsRestrictionEnabled"

    return-object p0

    .line 1406
    :pswitch_ad
    const-string p0, "disableSimCards"

    return-object p0

    .line 1402
    :pswitch_b0
    const-string p0, "setDisplayAndText"

    return-object p0

    .line 1398
    :pswitch_b3
    const-string p0, "setProtectedPackages"

    return-object p0

    .line 1394
    :pswitch_b6
    const-string p0, "removePreloadedPackage"

    return-object p0

    .line 1390
    :pswitch_b9
    const-string p0, "manageApps"

    return-object p0

    .line 1386
    :pswitch_bc
    const-string p0, "putSettingsString"

    return-object p0

    .line 1382
    :pswitch_bf
    const-string p0, "getSettingsString"

    return-object p0

    .line 1378
    :pswitch_c2
    const-string p0, "isMacAddressRandomizationDisabledForNetwork"

    return-object p0

    .line 1374
    :pswitch_c5
    const-string p0, "disableMacAddressRandomization"

    return-object p0

    .line 1370
    :pswitch_c8
    const-string p0, "isDisplayOverTheOtherAppsPolicyEnabledForComponent"

    return-object p0

    .line 1366
    :pswitch_cb
    const-string p0, "isDisplayOverTheOtherAppsPolicyEnabled"

    return-object p0

    .line 1362
    :pswitch_ce
    const-string p0, "setDisplayOverTheOtherApps"

    return-object p0

    .line 1358
    :pswitch_d1
    const-string p0, "isPhishingDetectionEnforced"

    return-object p0

    .line 1354
    :pswitch_d4
    const-string p0, "setPhishingDetectionState"

    return-object p0

    .line 1350
    :pswitch_d7
    const-string p0, "getSerialNumber"

    return-object p0

    .line 1346
    :pswitch_da
    const-string p0, "isSecureHardware"

    return-object p0

    .line 1342
    :pswitch_dd
    const-string p0, "setWallpaperByCustomization"

    return-object p0

    .line 1338
    :pswitch_e0
    const-string p0, "setWallpaper"

    return-object p0

    .line 1334
    :pswitch_e3
    const-string p0, "isReadyForSupported"

    return-object p0

    .line 1330
    :pswitch_e6
    const-string p0, "getChargingControl"

    return-object p0

    .line 1326
    :pswitch_e9
    const-string p0, "setChargingControl"

    return-object p0

    .line 1322
    :pswitch_ec
    const-string p0, "isFdrOnCopePolicyEnabled"

    return-object p0

    .line 1318
    :pswitch_ef
    const-string p0, "setTimeFormat"

    return-object p0

    .line 1314
    :pswitch_f2
    const-string p0, "setTimeZone"

    return-object p0

    .line 1310
    :pswitch_f5
    const-string p0, "getLockScreenFeatureCustomizationStatus"

    return-object p0

    .line 1306
    :pswitch_f8
    const-string p0, "setLockScreenCustomization"

    return-object p0

    .line 1302
    :pswitch_fb
    const-string p0, "isDisallowedQuickSettingsOnLockScreen"

    return-object p0

    .line 1298
    :pswitch_fe
    const-string p0, "disallowQuickSettingsOnLockScreen"

    return-object p0

    .line 1294
    :pswitch_101
    const-string p0, "isUserDisallowedToChangeLockScreen"

    return-object p0

    .line 1290
    :pswitch_104
    const-string p0, "disallowLockScreenCustomization"

    return-object p0

    .line 1286
    :pswitch_107
    const-string p0, "setNavigationModePolicy"

    return-object p0

    .line 1282
    :pswitch_10a
    const-string p0, "isDndControlUserRestricted"

    return-object p0

    .line 1278
    :pswitch_10d
    const-string p0, "isVibrationControlUserRestricted"

    return-object p0

    .line 1274
    :pswitch_110
    const-string p0, "isSoundControlUserRestricted"

    return-object p0

    .line 1270
    :pswitch_113
    const-string p0, "setSoundAndVibration"

    return-object p0

    .line 1266
    :pswitch_116
    const-string p0, "getBrightnessLevel"

    return-object p0

    .line 1262
    :pswitch_119
    const-string p0, "getBrightnessPriority"

    return-object p0

    .line 1258
    :pswitch_11c
    const-string p0, "isBrightnessUserRestricted"

    return-object p0

    .line 1254
    :pswitch_11f
    const-string p0, "setBrightnessState"

    return-object p0

    .line 1250
    :pswitch_122
    const-string p0, "isWifiBlocklistPolicyEnabled"

    return-object p0

    .line 1246
    :pswitch_125
    const-string p0, "setWifiBlocklistPolicy"

    return-object p0

    .line 1242
    :pswitch_128
    const-string p0, "isHotspotSecurityPolicyEnabled"

    return-object p0

    .line 1238
    :pswitch_12b
    const-string p0, "setHotspotSecurityPolicy"

    return-object p0

    .line 1234
    :pswitch_12e
    const-string p0, "isWifiSecurityPolicyEnabled"

    return-object p0

    .line 1230
    :pswitch_131
    const-string p0, "setWifiSecurityPolicy"

    return-object p0

    .line 1226
    :pswitch_134
    const-string p0, "isMobileDataSecurityPolicyEnabled"

    return-object p0

    .line 1222
    :pswitch_137
    const-string p0, "setMobileDataSecurityPolicy"

    return-object p0

    .line 1218
    :pswitch_13a
    const-string p0, "isRedKeyDisabled"

    return-object p0

    .line 1214
    :pswitch_13d
    const-string p0, "setRedKeyDisabled"

    return-object p0

    .line 1210
    :pswitch_140
    const-string p0, "doEnterpriseDoublePressRedKeyAction"

    return-object p0

    .line 1206
    :pswitch_143
    const-string p0, "doEnterpriseLongPressRedKeyAction"

    return-object p0

    .line 1202
    :pswitch_146
    const-string p0, "doEnterpriseSinglePressRedKeyAction"

    return-object p0

    .line 1198
    :pswitch_149
    const-string p0, "isProtectedLockScreenPolicyEnabled"

    return-object p0

    .line 1194
    :pswitch_14c
    const-string p0, "setProtectedLockScreenPolicy"

    return-object p0

    .line 1190
    :pswitch_14f
    const-string p0, "isPinScramblePolicyEnabled"

    return-object p0

    .line 1186
    :pswitch_152
    const-string p0, "setPinScramblePolicy"

    return-object p0

    .line 1182
    :pswitch_155
    const-string p0, "isAirplaneModeDisallowed"

    return-object p0

    .line 1178
    :pswitch_158
    const-string p0, "setDisallowAirplaneMode"

    return-object p0

    .line 1174
    :pswitch_15b
    const-string p0, "isProtectedPackage"

    return-object p0

    .line 1170
    :pswitch_15e
    const-string p0, "setFirewallByUrlByApp"

    return-object p0

    .line 1166
    :pswitch_161
    const-string p0, "getGlobalProxyType"

    return-object p0

    .line 1162
    :pswitch_164
    const-string p0, "setGlobalProxy"

    return-object p0

    .line 1158
    :pswitch_167
    const-string p0, "setFirewallByUrl"

    return-object p0

    .line 1154
    :pswitch_16a
    const-string p0, "isDeviceAdminPolicyEnabledForComponent"

    return-object p0

    .line 1150
    :pswitch_16d
    const-string p0, "isDeviceAdminPolicyEnabled"

    return-object p0

    .line 1146
    :pswitch_170
    const-string p0, "setDeviceAdmin"

    return-object p0

    .line 1142
    :pswitch_173
    const-string p0, "isDeviceSettingsChangeDisabled"

    return-object p0

    .line 1138
    :pswitch_176
    const-string p0, "disallowDeviceSettingsChange"

    return-object p0

    .line 1134
    :pswitch_179
    const-string p0, "isQuickSettingsAllowUserEditEnabled"

    return-object p0

    .line 1130
    :pswitch_17c
    const-string p0, "isQuickSettingsTilesPolicyEnabled"

    return-object p0

    .line 1126
    :pswitch_17f
    const-string p0, "getQuickSettingsTilesListToBeShown"

    return-object p0

    .line 1122
    :pswitch_182
    const-string p0, "getQuickSettingsTilesListToBeHidden"

    return-object p0

    .line 1118
    :pswitch_185
    const-string p0, "setQuickSettingsTilesPolicy"

    return-object p0

    .line 1114
    :pswitch_188
    const-string p0, "isBatterySaverDisallowed"

    return-object p0

    .line 1110
    :pswitch_18b
    const-string p0, "setDisallowBatterySaver"

    return-object p0

    .line 1106
    :pswitch_18e
    const-string p0, "isWifiAlwaysOffEnabled"

    return-object p0

    .line 1102
    :pswitch_191
    const-string p0, "isWifiAlwaysOnEnabled"

    return-object p0

    .line 1098
    :pswitch_194
    const-string p0, "isMobileDataAlwaysOffEnabled"

    return-object p0

    .line 1094
    :pswitch_197
    const-string p0, "isMobileDataAlwaysOnEnabled"

    return-object p0

    .line 1090
    :pswitch_19a
    const-string p0, "isWifiRestrictionEnabled"

    return-object p0

    .line 1086
    :pswitch_19d
    const-string p0, "isMobileDataRestrictionEnabled"

    return-object p0

    .line 1082
    :pswitch_1a0
    const-string p0, "setWifiState"

    return-object p0

    .line 1078
    :pswitch_1a3
    const-string p0, "setMobileDataState"

    return-object p0

    .line 1074
    :pswitch_1a6
    const-string p0, "setEnterpriseKeyRemapping"

    return-object p0

    .line 1070
    :pswitch_1a9
    const-string p0, "doEnterpriseSideKeyAction"

    return-object p0

    .line 1066
    :pswitch_1ac
    const-string p0, "doEnterpriseLongPressAction"

    return-object p0

    .line 1062
    :pswitch_1af
    const-string p0, "doEnterpriseDoublePressAction"

    return-object p0

    .line 1058
    :pswitch_1b2
    const-string p0, "getCustomShutdownLogoFilePath"

    return-object p0

    .line 1054
    :pswitch_1b5
    const-string p0, "setCustomLogoByCustomization"

    return-object p0

    .line 1050
    :pswitch_1b8
    const-string p0, "setCustomLogo"

    return-object p0

    .line 1046
    :pswitch_1bb
    const-string p0, "isApnPolicyEnforced"

    return-object p0

    .line 1042
    :pswitch_1be
    const-string p0, "setApnPolicyEnforced"

    return-object p0

    .line 1038
    :pswitch_1c1
    const-string p0, "setPreferredApn"

    return-object p0

    .line 1034
    :pswitch_1c4
    const-string p0, "setApnRestrictions"

    return-object p0

    .line 1030
    :pswitch_1c7
    const-string p0, "getBlockedBtProfiles"

    return-object p0

    .line 1026
    :pswitch_1ca
    const-string p0, "setBlockedBtProfiles"

    return-object p0

    .line 1022
    :pswitch_1cd
    const-string p0, "isUnderSingleSimSlotPolicyForSlot"

    return-object p0

    .line 1018
    :pswitch_1d0
    const-string p0, "isUnderSingleSimSlotPolicy"

    return-object p0

    .line 1014
    :pswitch_1d3
    const-string p0, "setSingleSimSlot"

    return-object p0

    .line 1010
    :pswitch_1d6
    const-string p0, "removeShortcuts"

    return-object p0

    .line 1006
    :pswitch_1d9
    const-string p0, "setShortcutsByCustomization"

    return-object p0

    .line 1002
    :pswitch_1dc
    const-string p0, "setShortcuts"

    return-object p0

    .line 998
    :pswitch_1df
    const-string p0, "setHomeScreenLock"

    return-object p0

    .line 994
    :pswitch_1e2
    const-string p0, "deleteLauncherItemsByCustomization"

    return-object p0

    .line 990
    :pswitch_1e5
    const-string p0, "deleteLauncherItems"

    return-object p0

    .line 986
    :pswitch_1e8
    const-string p0, "applySimPinLockPolicy"

    return-object p0

    .line 982
    :pswitch_1eb
    const-string p0, "setSimPinUnlock"

    return-object p0

    .line 978
    :pswitch_1ee
    const-string p0, "setSimPinLock"

    return-object p0

    .line 974
    :pswitch_1f1
    const-string p0, "setRestrictionState"

    return-object p0

    .line 970
    :pswitch_1f4
    const-string p0, "getRestriction"

    return-object p0

    .line 966
    :pswitch_1f7
    const-string p0, "setRestriction"

    return-object p0

    .line 962
    :pswitch_1fa
    const-string p0, "setDeviceLanguage"

    return-object p0

    .line 958
    :pswitch_1fd
    const-string p0, "getProvisioningType"

    return-object p0

    .line 954
    :pswitch_200
    const-string p0, "getThinkshieldMobileVersion"

    return-object p0

    .line 950
    :pswitch_203
    const-string p0, "remoteControlServiceBindCheck"

    return-object p0

    .line 946
    :pswitch_206
    const-string p0, "injectKeyMotion"

    return-object p0

    .line 942
    :pswitch_209
    const-string p0, "injectKeyInput"

    return-object p0

    .line 938
    :pswitch_20c
    const-string p0, "injectKeyEvent"

    return-object p0

    .line 934
    :pswitch_20f
    const-string p0, "setRemoteControl"

    return-object p0

    .line 930
    :pswitch_212
    const-string p0, "setSoftwareUpdatePreventionForAsc"

    return-object p0

    .line 926
    :pswitch_215
    const-string p0, "isFotaAutoUpdateOverAnyDataNetworkEnabled"

    return-object p0

    .line 922
    :pswitch_218
    const-string p0, "setFotaAutoUpdateOverAnyDataNetworkEnabled"

    return-object p0

    .line 918
    :pswitch_21b
    const-string p0, "isOtaUpdateDisabled"

    return-object p0

    .line 914
    :pswitch_21e
    const-string p0, "setOtaUpdateDisabled"

    return-object p0

    .line 910
    :pswitch_221
    const-string p0, "getReadyForScreenTimeout"

    return-object p0

    .line 906
    :pswitch_224
    const-string p0, "setReadyForScreenTimeout"

    return-object p0

    .line 902
    :pswitch_227
    const-string p0, "setFOTAPreventionState"

    return-object p0

    .line 898
    :pswitch_22a
    const-string p0, "getFOTAPreventionState"

    return-object p0

    .line 894
    :pswitch_22d
    const-string p0, "setFirewallByAppConnection"

    return-object p0

    .line 890
    :pswitch_230
    const-string p0, "getNonBatteryOptimizedAppList"

    return-object p0

    .line 886
    :pswitch_233
    const-string p0, "setNonBatteryOptimizedAppList"

    return-object p0

    .line 882
    :pswitch_236
    const-string p0, "isSafeModeDisabled"

    return-object p0

    .line 878
    :pswitch_239
    const-string p0, "setSafeModeDisabled"

    return-object p0

    .line 874
    :pswitch_23c
    const-string p0, "isEmergencyDialerDisabled"

    return-object p0

    .line 870
    :pswitch_23f
    const-string p0, "setEmergencyDialerDisabled"

    return-object p0

    .line 866
    :pswitch_242
    const-string p0, "isPowerOffDisabled"

    return-object p0

    .line 862
    :pswitch_245
    const-string p0, "setPowerOffDisabled"

    return-object p0

    .line 858
    :pswitch_248
    const-string p0, "isUnsecureNetworksAllowed"

    return-object p0

    .line 854
    :pswitch_24b
    const-string p0, "setDisallowUnsecureNetworks"

    return-object p0

    .line 850
    :pswitch_24e
    const-string p0, "setWifiRestrictionBySsid"

    return-object p0

    .line 846
    :pswitch_251
    const-string p0, "createMotoAdminSupportIntent"

    return-object p0

    .line 842
    :pswitch_254
    const-string p0, "hasUserRestriction"

    return-object p0

    .line 838
    :pswitch_257
    const-string p0, "setNFCState"

    return-object p0

    .line 834
    :pswitch_25a
    const-string p0, "getNFCState"

    return-object p0

    .line 830
    :pswitch_25d
    const-string p0, "setFDRPreventionState"

    return-object p0

    .line 826
    :pswitch_260
    const-string p0, "getFDRPreventionState"

    return-object p0

    .line 822
    :pswitch_263
    const-string p0, "clearLicensedPackageName"

    return-object p0

    .line 818
    :pswitch_266
    const-string p0, "storeLicensedPackageName"

    return-object p0

    .line 814
    :pswitch_269
    const-string p0, "enforceLicense"

    return-object p0

    .line 810
    :pswitch_26c
    const-string p0, "enroll"

    return-object p0

    .line 806
    :pswitch_26f
    const-string p0, "getRevision"

    return-object p0

    .line 802
    :pswitch_272
    const-string p0, "getMinor"

    return-object p0

    .line 798
    :pswitch_275
    const-string p0, "getMajor"

    return-object p0

    .line 794
    :pswitch_278
    const-string p0, "getVersion"

    return-object p0

    nop

    :pswitch_data_27c
    .packed-switch 0x1
        :pswitch_278
        :pswitch_275
        :pswitch_272
        :pswitch_26f
        :pswitch_26c
        :pswitch_269
        :pswitch_266
        :pswitch_263
        :pswitch_260
        :pswitch_25d
        :pswitch_25a
        :pswitch_257
        :pswitch_254
        :pswitch_251
        :pswitch_24e
        :pswitch_24b
        :pswitch_248
        :pswitch_245
        :pswitch_242
        :pswitch_23f
        :pswitch_23c
        :pswitch_239
        :pswitch_236
        :pswitch_233
        :pswitch_230
        :pswitch_22d
        :pswitch_22a
        :pswitch_227
        :pswitch_224
        :pswitch_221
        :pswitch_21e
        :pswitch_21b
        :pswitch_218
        :pswitch_215
        :pswitch_212
        :pswitch_20f
        :pswitch_20c
        :pswitch_209
        :pswitch_206
        :pswitch_203
        :pswitch_200
        :pswitch_1fd
        :pswitch_1fa
        :pswitch_1f7
        :pswitch_1f4
        :pswitch_1f1
        :pswitch_1ee
        :pswitch_1eb
        :pswitch_1e8
        :pswitch_1e5
        :pswitch_1e2
        :pswitch_1df
        :pswitch_1dc
        :pswitch_1d9
        :pswitch_1d6
        :pswitch_1d3
        :pswitch_1d0
        :pswitch_1cd
        :pswitch_1ca
        :pswitch_1c7
        :pswitch_1c4
        :pswitch_1c1
        :pswitch_1be
        :pswitch_1bb
        :pswitch_1b8
        :pswitch_1b5
        :pswitch_1b2
        :pswitch_1af
        :pswitch_1ac
        :pswitch_1a9
        :pswitch_1a6
        :pswitch_1a3
        :pswitch_1a0
        :pswitch_19d
        :pswitch_19a
        :pswitch_197
        :pswitch_194
        :pswitch_191
        :pswitch_18e
        :pswitch_18b
        :pswitch_188
        :pswitch_185
        :pswitch_182
        :pswitch_17f
        :pswitch_17c
        :pswitch_179
        :pswitch_176
        :pswitch_173
        :pswitch_170
        :pswitch_16d
        :pswitch_16a
        :pswitch_167
        :pswitch_164
        :pswitch_161
        :pswitch_15e
        :pswitch_15b
        :pswitch_158
        :pswitch_155
        :pswitch_152
        :pswitch_14f
        :pswitch_14c
        :pswitch_149
        :pswitch_146
        :pswitch_143
        :pswitch_140
        :pswitch_13d
        :pswitch_13a
        :pswitch_137
        :pswitch_134
        :pswitch_131
        :pswitch_12e
        :pswitch_12b
        :pswitch_128
        :pswitch_125
        :pswitch_122
        :pswitch_11f
        :pswitch_11c
        :pswitch_119
        :pswitch_116
        :pswitch_113
        :pswitch_110
        :pswitch_10d
        :pswitch_10a
        :pswitch_107
        :pswitch_104
        :pswitch_101
        :pswitch_fe
        :pswitch_fb
        :pswitch_f8
        :pswitch_f5
        :pswitch_f2
        :pswitch_ef
        :pswitch_ec
        :pswitch_e9
        :pswitch_e6
        :pswitch_e3
        :pswitch_e0
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
        :pswitch_bc
        :pswitch_b9
        :pswitch_b6
        :pswitch_b3
        :pswitch_b0
        :pswitch_ad
        :pswitch_aa
        :pswitch_a7
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
        :pswitch_95
        :pswitch_92
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 1

    .line 0
    const/16 p0, 0xd1

    return p0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 1641
    invoke-static {p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1646
    const-string v0, "com.motorola.internal.enterprise.IMotoDevicePolicyManagerService"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 1647
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 1650
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    packed-switch p1, :pswitch_data_d28

    .line 3507
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 3500
    :pswitch_1e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getLongPressPowerKeyCustomAction()Ljava/lang/String;

    move-result-object p0

    .line 3501
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3502
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_d27

    .line 3492
    :pswitch_2a
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 3493
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3494
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPolicy(Landroid/os/Bundle;)V

    .line 3495
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3480
    :pswitch_3d
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p1

    .line 3482
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3483
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3484
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z

    move-result-object p0

    .line 3485
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3486
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    goto/16 :goto_d27

    .line 3472
    :pswitch_54
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getPoliciesAnalyticsValue()Landroid/os/Bundle;

    move-result-object p0

    .line 3473
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3474
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_d27

    .line 3464
    :pswitch_60
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 3465
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3466
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->addFoldersToAppTray([Landroid/os/Bundle;)V

    .line 3467
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3455
    :pswitch_73
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3456
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3457
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDumpsysState(Z)V

    .line 3458
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3446
    :pswitch_82
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 3447
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3448
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setGridLayout(Ljava/lang/String;)V

    .line 3449
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3437
    :pswitch_91
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3438
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3439
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowRecentApps(Z)V

    .line 3440
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3427
    :pswitch_a0
    sget-object p1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 3428
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3429
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getInterceptionIntentIfHasRestriction(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p0

    .line 3430
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3431
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_d27

    .line 3418
    :pswitch_b7
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 3419
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3420
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setBookmarks(Landroid/os/Bundle;)V

    .line 3421
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3408
    :pswitch_ca
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 3409
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3410
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSubscriptionLockedByEnterprise(I)Z

    move-result p0

    .line 3411
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3412
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3398
    :pswitch_dd
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 3399
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3400
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSimDisableForSlot(I)Z

    move-result p0

    .line 3401
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3402
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3389
    :pswitch_f0
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 3390
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3391
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setLockSimByCarrier(Landroid/os/Bundle;)V

    .line 3392
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3381
    :pswitch_103
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPlayAllSoundsOnSpeakerEnforced()Z

    move-result p0

    .line 3382
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3383
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3373
    :pswitch_10f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3374
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3375
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPlayAllSoundsOnSpeakerState(Z)V

    .line 3376
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3364
    :pswitch_11e
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 3365
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3366
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setContactsByCustomization([Landroid/os/Bundle;)V

    .line 3367
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3355
    :pswitch_131
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 3356
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3357
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setContacts([Landroid/os/Bundle;)V

    .line 3358
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3347
    :pswitch_144
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisplayAlwaysOnWhileChargingPolicyEnabled()Z

    move-result p0

    .line 3348
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3349
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3339
    :pswitch_150
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3340
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3341
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisplayAlwaysOnWhileCharging(Z)V

    .line 3342
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3331
    :pswitch_15f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEsimOneProfileEnforced()Z

    move-result p0

    .line 3332
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3333
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3323
    :pswitch_16b
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3324
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3325
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setEsimOneProfile(Z)V

    .line 3326
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3307
    :pswitch_17a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 3309
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3311
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 3313
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3314
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3315
    invoke-interface {p0, p1, p4, v0, v2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPermissionStateLockedForPackage(IILjava/lang/String;I)Z

    move-result p0

    .line 3316
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3317
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3295
    :pswitch_199
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 3297
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3298
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3299
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAllFilesAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 3300
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3301
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3286
    :pswitch_1b0
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 3287
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3288
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAllFilesAccess([Landroid/os/Bundle;)V

    .line 3289
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3274
    :pswitch_1c3
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 3276
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3277
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3278
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUsageAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 3279
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3280
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3265
    :pswitch_1da
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 3266
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3267
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setUsageAccess([Landroid/os/Bundle;)V

    .line 3268
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3253
    :pswitch_1ed
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 3255
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3256
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3257
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isModifySystemSettingsPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 3258
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3259
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3244
    :pswitch_204
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 3245
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3246
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setModifySystemSettings([Landroid/os/Bundle;)V

    .line 3247
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3236
    :pswitch_217
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getAutoRotationPolicyType()I

    move-result p0

    .line 3237
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3238
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 3229
    :pswitch_223
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAutoRotationPolicyEnforced()Z

    move-result p0

    .line 3230
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3231
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3221
    :pswitch_22f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 3222
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3223
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAutoRotationPolicy(I)V

    .line 3224
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3213
    :pswitch_23e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAutoBootOnChargeEnforced()Z

    move-result p0

    .line 3214
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3215
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3205
    :pswitch_24a
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3206
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3207
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAutoBootOnCharge(Z)V

    .line 3208
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3197
    :pswitch_259
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAutoPowerOffEnabled()Z

    move-result p0

    .line 3198
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3199
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3189
    :pswitch_265
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3190
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3191
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAutoPowerOff(Z)V

    .line 3192
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3182
    :pswitch_274
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->shutdown()V

    .line 3183
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3173
    :pswitch_27c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 3174
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3175
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEsimOnlyRestrictionEnabledForSlot(I)Z

    move-result p0

    .line 3176
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3177
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3165
    :pswitch_28f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEsimOnlyEnforced()Z

    move-result p0

    .line 3166
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3167
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3157
    :pswitch_29b
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3158
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3159
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setEsimOnly(Z)V

    .line 3160
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3149
    :pswitch_2aa
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object p0

    .line 3150
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3151
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_d27

    .line 3142
    :pswitch_2b6
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getPersonalProfileTabName()Ljava/lang/String;

    move-result-object p0

    .line 3143
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3144
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_d27

    .line 3135
    :pswitch_2c2
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWorkProfileTabNameEnforced()Z

    move-result p0

    .line 3136
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3137
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3128
    :pswitch_2ce
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPersonalProfileTabNameEnforced()Z

    move-result p0

    .line 3129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3130
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3120
    :pswitch_2da
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 3121
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3122
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setProfileTabNames(Landroid/os/Bundle;)V

    .line 3123
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3111
    :pswitch_2ed
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 3112
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3113
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAppAutoLaunchPolicy(Landroid/os/Bundle;)V

    .line 3114
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3099
    :pswitch_300
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 3101
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3102
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3103
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUserDisallowedToClearData(Ljava/lang/String;I)Z

    move-result p0

    .line 3104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3105
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3087
    :pswitch_317
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 3089
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3090
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3091
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUserDisallowedToClearCache(Ljava/lang/String;I)Z

    move-result p0

    .line 3092
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3093
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3078
    :pswitch_32e
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 3079
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3080
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowClearCacheForPackages(Landroid/os/Bundle;)V

    .line 3081
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3069
    :pswitch_341
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 3070
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3071
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowClearDataForPackages(Landroid/os/Bundle;)V

    .line 3072
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3057
    :pswitch_354
    sget-object p1, Landroid/content/pm/ApplicationInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    .line 3059
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 3060
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3061
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->canStopService(Landroid/content/pm/ApplicationInfo;I)Z

    move-result p0

    .line 3062
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3063
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3048
    :pswitch_36f
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p1

    .line 3049
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3050
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setForceStopControlPolicy(Ljava/util/List;)V

    .line 3051
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3038
    :pswitch_37e
    sget-object p1, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/accounts/Account;

    .line 3039
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3040
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->verifyThinkShieldDomainControl(Landroid/accounts/Account;)Z

    move-result p0

    .line 3041
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3042
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3027
    :pswitch_395
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 3029
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p4

    .line 3030
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3031
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDomainAccountsControl(ILjava/util/List;)V

    .line 3032
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3019
    :pswitch_3a8
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisableWifiQRCodeSharingEnforced()Z

    move-result p0

    .line 3020
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3021
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 3011
    :pswitch_3b4
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 3012
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3013
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisableWifiQRCodeSharing(Z)V

    .line 3014
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 3003
    :pswitch_3c3
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSimCardsRestrictionEnabled()Z

    move-result p0

    .line 3004
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3005
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2995
    :pswitch_3cf
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2996
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2997
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disableSimCards(Z)V

    .line 2998
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2986
    :pswitch_3de
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 2987
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2988
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisplayAndText(Landroid/os/Bundle;)V

    .line 2989
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2976
    :pswitch_3f1
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2977
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2978
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setProtectedPackages([Landroid/os/Bundle;)Z

    move-result p0

    .line 2979
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2980
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2966
    :pswitch_408
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2967
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2968
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->removePreloadedPackage(Ljava/lang/String;)Z

    move-result p0

    .line 2969
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2970
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2955
    :pswitch_41b
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2957
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2958
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2959
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->manageApps([Landroid/os/Bundle;I)V

    .line 2960
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2943
    :pswitch_432
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2945
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2946
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2947
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->putSettingsString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 2948
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2949
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2933
    :pswitch_449
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2934
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2935
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getSettingsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2936
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2937
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_d27

    .line 2923
    :pswitch_45c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2924
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2925
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z

    move-result p0

    .line 2926
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2927
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2914
    :pswitch_46f
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2915
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2916
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disableMacAddressRandomization([Landroid/os/Bundle;)V

    .line 2917
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2902
    :pswitch_482
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2904
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2905
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2906
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisplayOverTheOtherAppsPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 2907
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2908
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2894
    :pswitch_499
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisplayOverTheOtherAppsPolicyEnabled()Z

    move-result p0

    .line 2895
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2896
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2886
    :pswitch_4a5
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p1

    .line 2887
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2888
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisplayOverTheOtherApps(Ljava/util/List;)V

    .line 2889
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2878
    :pswitch_4b4
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPhishingDetectionEnforced()Z

    move-result p0

    .line 2879
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2880
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2870
    :pswitch_4c0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2871
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2872
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPhishingDetectionState(I)V

    .line 2873
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2862
    :pswitch_4cf
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getSerialNumber()Ljava/lang/String;

    move-result-object p0

    .line 2863
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2864
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_d27

    .line 2855
    :pswitch_4db
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSecureHardware()Z

    move-result p0

    .line 2856
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2857
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2844
    :pswitch_4e7
    sget-object p1, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    .line 2846
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2847
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2848
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWallpaperByCustomization(Landroid/net/Uri;I)I

    move-result p0

    .line 2849
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2850
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2833
    :pswitch_502
    sget-object p1, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    .line 2835
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2836
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2837
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWallpaper(Landroid/net/Uri;I)V

    .line 2838
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2825
    :pswitch_519
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isReadyForSupported()Z

    move-result p0

    .line 2826
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2827
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2816
    :pswitch_525
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2817
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2818
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getChargingControl(I)I

    move-result p0

    .line 2819
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2820
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2805
    :pswitch_538
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2807
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2808
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2809
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setChargingControl(II)V

    .line 2810
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2797
    :pswitch_54b
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isFdrOnCopePolicyEnabled()Z

    move-result p0

    .line 2798
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2799
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2789
    :pswitch_557
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2790
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2791
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setTimeFormat(I)V

    .line 2792
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2780
    :pswitch_566
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2781
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2782
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setTimeZone(Ljava/lang/String;)V

    .line 2783
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2770
    :pswitch_575
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2771
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2772
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getLockScreenFeatureCustomizationStatus(I)I

    move-result p0

    .line 2773
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2774
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2759
    :pswitch_588
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2761
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2762
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2763
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setLockScreenCustomization(II)V

    .line 2764
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2751
    :pswitch_59b
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisallowedQuickSettingsOnLockScreen()Z

    move-result p0

    .line 2752
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2753
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2743
    :pswitch_5a7
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2744
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2745
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowQuickSettingsOnLockScreen(Z)V

    .line 2746
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2735
    :pswitch_5b6
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUserDisallowedToChangeLockScreen()Z

    move-result p0

    .line 2736
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2737
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2727
    :pswitch_5c2
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2728
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2729
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowLockScreenCustomization(Z)V

    .line 2730
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2718
    :pswitch_5d1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2719
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2720
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setNavigationModePolicy(I)V

    .line 2721
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2710
    :pswitch_5e0
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDndControlUserRestricted()Z

    move-result p0

    .line 2711
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2712
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2703
    :pswitch_5ec
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isVibrationControlUserRestricted()Z

    move-result p0

    .line 2704
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2705
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2696
    :pswitch_5f8
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSoundControlUserRestricted()Z

    move-result p0

    .line 2697
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2698
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2688
    :pswitch_604
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 2689
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2690
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSoundAndVibration(Landroid/os/Bundle;)V

    .line 2691
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2680
    :pswitch_617
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getBrightnessLevel()I

    move-result p0

    .line 2681
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2682
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2673
    :pswitch_623
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getBrightnessPriority()I

    move-result p0

    .line 2674
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2675
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2666
    :pswitch_62f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isBrightnessUserRestricted()Z

    move-result p0

    .line 2667
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2668
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2658
    :pswitch_63b
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 2659
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2660
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setBrightnessState(Landroid/os/Bundle;)V

    .line 2661
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2650
    :pswitch_64e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiBlocklistPolicyEnabled()Z

    move-result p0

    .line 2651
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2652
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2640
    :pswitch_65a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2642
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p4

    .line 2643
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2644
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiBlocklistPolicy(I[Ljava/lang/String;)V

    .line 2645
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2632
    :pswitch_66d
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isHotspotSecurityPolicyEnabled()Z

    move-result p0

    .line 2633
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2634
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2624
    :pswitch_679
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2625
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2626
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setHotspotSecurityPolicy(I)V

    .line 2627
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2616
    :pswitch_688
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiSecurityPolicyEnabled()Z

    move-result p0

    .line 2617
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2618
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2608
    :pswitch_694
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2609
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2610
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiSecurityPolicy(I)V

    .line 2611
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2600
    :pswitch_6a3
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataSecurityPolicyEnabled()Z

    move-result p0

    .line 2601
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2602
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2592
    :pswitch_6af
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2593
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2594
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setMobileDataSecurityPolicy(I)V

    .line 2595
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2584
    :pswitch_6be
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isRedKeyDisabled()Z

    move-result p0

    .line 2585
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2586
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2576
    :pswitch_6ca
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2577
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2578
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRedKeyDisabled(Z)V

    .line 2579
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2569
    :pswitch_6d9
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseDoublePressRedKeyAction()V

    .line 2570
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2563
    :pswitch_6e1
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseLongPressRedKeyAction()V

    .line 2564
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2557
    :pswitch_6e9
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseSinglePressRedKeyAction()V

    .line 2558
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2550
    :pswitch_6f1
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isProtectedLockScreenPolicyEnabled()Z

    move-result p0

    .line 2551
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2552
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2542
    :pswitch_6fd
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2543
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2544
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setProtectedLockScreenPolicy(I)V

    .line 2545
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2534
    :pswitch_70c
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPinScramblePolicyEnabled()Z

    move-result p0

    .line 2535
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2536
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2526
    :pswitch_718
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2527
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2528
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPinScramblePolicy(I)V

    .line 2529
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2518
    :pswitch_727
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAirplaneModeDisallowed()Z

    move-result p0

    .line 2519
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2520
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2510
    :pswitch_733
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2511
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2512
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisallowAirplaneMode(Z)V

    .line 2513
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2498
    :pswitch_742
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2500
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2501
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2502
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isProtectedPackage(Ljava/lang/String;I)Z

    move-result p0

    .line 2503
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2504
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2489
    :pswitch_759
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2490
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2491
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFirewallByUrlByApp([Landroid/os/Bundle;)V

    .line 2492
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2481
    :pswitch_76c
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getGlobalProxyType()I

    move-result p0

    .line 2482
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2483
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2467
    :pswitch_778
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2469
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2471
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2473
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2474
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2475
    invoke-interface {p0, p1, p4, v0, v2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setGlobalProxy(ILjava/lang/String;ILjava/lang/String;)V

    .line 2476
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2456
    :pswitch_793
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2458
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p4

    .line 2459
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2460
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFirewallByUrl(ILjava/util/List;)V

    .line 2461
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2444
    :pswitch_7a6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2446
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2447
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2448
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDeviceAdminPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 2449
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2450
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2436
    :pswitch_7bd
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDeviceAdminPolicyEnabled()Z

    move-result p0

    .line 2437
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2438
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2428
    :pswitch_7c9
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p1

    .line 2429
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2430
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDeviceAdmin([Ljava/lang/String;)V

    .line 2431
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2420
    :pswitch_7d8
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDeviceSettingsChangeDisabled()Z

    move-result p0

    .line 2421
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2422
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2412
    :pswitch_7e4
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2413
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2414
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowDeviceSettingsChange(Z)V

    .line 2415
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2404
    :pswitch_7f3
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isQuickSettingsAllowUserEditEnabled()Z

    move-result p0

    .line 2405
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2406
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2397
    :pswitch_7ff
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isQuickSettingsTilesPolicyEnabled()Z

    move-result p0

    .line 2398
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2399
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2390
    :pswitch_80b
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getQuickSettingsTilesListToBeShown()Ljava/util/List;

    move-result-object p0

    .line 2391
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2392
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    goto/16 :goto_d27

    .line 2383
    :pswitch_817
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getQuickSettingsTilesListToBeHidden()Ljava/util/List;

    move-result-object p0

    .line 2384
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2385
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    goto/16 :goto_d27

    .line 2369
    :pswitch_823
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2371
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p4

    .line 2373
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 2375
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2376
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2377
    invoke-interface {p0, p1, p4, v0, v2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V

    .line 2378
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2361
    :pswitch_83e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isBatterySaverDisallowed()Z

    move-result p0

    .line 2362
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2363
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2353
    :pswitch_84a
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2354
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2355
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisallowBatterySaver(Z)V

    .line 2356
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2345
    :pswitch_859
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiAlwaysOffEnabled()Z

    move-result p0

    .line 2346
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2347
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2338
    :pswitch_865
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiAlwaysOnEnabled()Z

    move-result p0

    .line 2339
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2340
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2331
    :pswitch_871
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataAlwaysOffEnabled()Z

    move-result p0

    .line 2332
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2333
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2324
    :pswitch_87d
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataAlwaysOnEnabled()Z

    move-result p0

    .line 2325
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2326
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2317
    :pswitch_889
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiRestrictionEnabled()Z

    move-result p0

    .line 2318
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2319
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2310
    :pswitch_895
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataRestrictionEnabled()Z

    move-result p0

    .line 2311
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2312
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2302
    :pswitch_8a1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2303
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2304
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiState(I)V

    .line 2305
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2293
    :pswitch_8b0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2294
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2295
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setMobileDataState(I)V

    .line 2296
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2276
    :pswitch_8bf
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 2278
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 2280
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 2282
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 2284
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 2285
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 2286
    invoke-interface/range {v2 .. v7}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setEnterpriseKeyRemapping(IILjava/lang/String;Ljava/lang/String;I)V

    .line 2287
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2269
    :pswitch_8df
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseSideKeyAction()V

    .line 2270
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2263
    :pswitch_8e7
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseLongPressAction()V

    .line 2264
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2257
    :pswitch_8ef
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseDoublePressAction()V

    .line 2258
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2250
    :pswitch_8f7
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getCustomShutdownLogoFilePath()Ljava/lang/String;

    move-result-object p0

    .line 2251
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2252
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_d27

    .line 2239
    :pswitch_903
    sget-object p1, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    .line 2241
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2242
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2243
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setCustomLogoByCustomization(Landroid/net/Uri;I)Z

    move-result p0

    .line 2244
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2245
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2228
    :pswitch_91e
    sget-object p1, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    .line 2230
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2231
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2232
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setCustomLogo(Landroid/net/Uri;I)V

    .line 2233
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2220
    :pswitch_935
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isApnPolicyEnforced()Z

    move-result p0

    .line 2221
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2222
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2212
    :pswitch_941
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2213
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2214
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setApnPolicyEnforced(Z)V

    .line 2215
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2201
    :pswitch_950
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2203
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2204
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2205
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPreferredApn(Ljava/lang/String;I)V

    .line 2206
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2192
    :pswitch_963
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2193
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2194
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setApnRestrictions([Landroid/os/Bundle;)V

    .line 2195
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2184
    :pswitch_976
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getBlockedBtProfiles()[I

    move-result-object p0

    .line 2185
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2186
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeIntArray([I)V

    goto/16 :goto_d27

    .line 2176
    :pswitch_982
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p1

    .line 2177
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2178
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setBlockedBtProfiles([I)V

    .line 2179
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2166
    :pswitch_991
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2167
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2168
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnderSingleSimSlotPolicyForSlot(I)Z

    move-result p0

    .line 2169
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2170
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2158
    :pswitch_9a4
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnderSingleSimSlotPolicy()Z

    move-result p0

    .line 2159
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2160
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2150
    :pswitch_9b0
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2151
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2152
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSingleSimSlot(Z)V

    .line 2153
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2141
    :pswitch_9bf
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2142
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2143
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->removeShortcuts([Landroid/os/Bundle;)V

    .line 2144
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2130
    :pswitch_9d2
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2132
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2133
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2134
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setShortcutsByCustomization([Landroid/os/Bundle;I)V

    .line 2135
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2119
    :pswitch_9e9
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2121
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2122
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2123
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setShortcuts([Landroid/os/Bundle;I)V

    .line 2124
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2110
    :pswitch_a00
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2111
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2112
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setHomeScreenLock(Z)V

    .line 2113
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2101
    :pswitch_a0f
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2102
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2103
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->deleteLauncherItemsByCustomization([Landroid/os/Bundle;)V

    .line 2104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2092
    :pswitch_a22
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/os/Bundle;

    .line 2093
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2094
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->deleteLauncherItems([Landroid/os/Bundle;)V

    .line 2095
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2082
    :pswitch_a35
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2083
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2084
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->applySimPinLockPolicy(I)Z

    move-result p0

    .line 2085
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2086
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2072
    :pswitch_a48
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2073
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2074
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSimPinUnlock(I)I

    move-result p0

    .line 2075
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2076
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2058
    :pswitch_a5b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2060
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2062
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 2063
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2064
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 2065
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2066
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2047
    :pswitch_a76
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2049
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2050
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2051
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRestrictionState(II)V

    .line 2052
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2037
    :pswitch_a89
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2038
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2039
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getRestriction(I)Z

    move-result p0

    .line 2040
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2041
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 2026
    :pswitch_a9c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2028
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 2029
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2030
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRestriction(IZ)V

    .line 2031
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2017
    :pswitch_aaf
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2018
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2019
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDeviceLanguage(Ljava/lang/String;)V

    .line 2020
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 2009
    :pswitch_abe
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getProvisioningType()I

    move-result p0

    .line 2010
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2011
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 2002
    :pswitch_aca
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getThinkshieldMobileVersion()Ljava/lang/String;

    move-result-object p0

    .line 2003
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2004
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_d27

    .line 1993
    :pswitch_ad6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1994
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1995
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->remoteControlServiceBindCheck(Ljava/lang/String;)Z

    move-result p0

    .line 1996
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1997
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1983
    :pswitch_ae9
    sget-object p1, Landroid/view/MotionEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/MotionEvent;

    .line 1984
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1985
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyMotion(Landroid/view/MotionEvent;)Z

    move-result p0

    .line 1986
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1987
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1973
    :pswitch_b00
    sget-object p1, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/KeyEvent;

    .line 1974
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1975
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyInput(Landroid/view/KeyEvent;)Z

    move-result p0

    .line 1976
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1977
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1961
    :pswitch_b17
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1963
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 1964
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1965
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyEvent(II)Z

    move-result p0

    .line 1966
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1967
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1948
    :pswitch_b2e
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1950
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 1952
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 1953
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1954
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V

    .line 1955
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1939
    :pswitch_b45
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1940
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1941
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSoftwareUpdatePreventionForAsc(Z)V

    .line 1942
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1931
    :pswitch_b54
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isFotaAutoUpdateOverAnyDataNetworkEnabled()Z

    move-result p0

    .line 1932
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1933
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1923
    :pswitch_b60
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1924
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1925
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V

    .line 1926
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1915
    :pswitch_b6f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isOtaUpdateDisabled()Z

    move-result p0

    .line 1916
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1917
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1907
    :pswitch_b7b
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1908
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1909
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setOtaUpdateDisabled(Z)V

    .line 1910
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1899
    :pswitch_b8a
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getReadyForScreenTimeout()I

    move-result p0

    .line 1900
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1901
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 1891
    :pswitch_b96
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1892
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1893
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setReadyForScreenTimeout(I)V

    .line 1894
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1882
    :pswitch_ba5
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1883
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1884
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFOTAPreventionState(Z)V

    .line 1885
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1874
    :pswitch_bb4
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getFOTAPreventionState()Z

    move-result p0

    .line 1875
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1876
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1862
    :pswitch_bc0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1864
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 1866
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 1867
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1868
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFirewallByAppConnection(IILjava/util/List;)V

    .line 1869
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1854
    :pswitch_bd7
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getNonBatteryOptimizedAppList()Ljava/util/List;

    move-result-object p0

    .line 1855
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1856
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    goto/16 :goto_d27

    .line 1846
    :pswitch_be3
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p1

    .line 1847
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1848
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setNonBatteryOptimizedAppList(Ljava/util/List;)V

    .line 1849
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1838
    :pswitch_bf2
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSafeModeDisabled()Z

    move-result p0

    .line 1839
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1840
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1830
    :pswitch_bfe
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1831
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1832
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSafeModeDisabled(Z)V

    .line 1833
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1822
    :pswitch_c0d
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEmergencyDialerDisabled()Z

    move-result p0

    .line 1823
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1824
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1814
    :pswitch_c19
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1815
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1816
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setEmergencyDialerDisabled(Z)V

    .line 1817
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1806
    :pswitch_c28
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPowerOffDisabled()Z

    move-result p0

    .line 1807
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1808
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1798
    :pswitch_c34
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1799
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1800
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPowerOffDisabled(Z)V

    .line 1801
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1790
    :pswitch_c43
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnsecureNetworksAllowed()Z

    move-result p0

    .line 1791
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1792
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1782
    :pswitch_c4f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1783
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1784
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisallowUnsecureNetworks(Z)V

    .line 1785
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1771
    :pswitch_c5e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1773
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p4

    .line 1774
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1775
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiRestrictionBySsid(ILjava/util/List;)V

    .line 1776
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1761
    :pswitch_c71
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1762
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1763
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->createMotoAdminSupportIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 1764
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1765
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_d27

    .line 1751
    :pswitch_c84
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1752
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1753
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->hasUserRestriction(Ljava/lang/String;)Z

    move-result p0

    .line 1754
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1755
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_d27

    .line 1742
    :pswitch_c97
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 1743
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1744
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setNFCState(I)V

    .line 1745
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_d27

    .line 1734
    :pswitch_ca6
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getNFCState()I

    move-result p0

    .line 1735
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1736
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_d27

    .line 1726
    :pswitch_cb2
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 1727
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1728
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFDRPreventionState(Z)V

    .line 1729
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_d27

    .line 1718
    :pswitch_cc0
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getFDRPreventionState()Z

    move-result p0

    .line 1719
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1720
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_d27

    .line 1712
    :pswitch_ccb
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->clearLicensedPackageName()V

    .line 1713
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_d27

    .line 1704
    :pswitch_cd2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1705
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1706
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->storeLicensedPackageName(Ljava/lang/String;)V

    .line 1707
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_d27

    .line 1695
    :pswitch_ce0
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p1

    .line 1696
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1697
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->enforceLicense(Ljava/util/List;)V

    .line 1698
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_d27

    .line 1686
    :pswitch_cee
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1687
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1688
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->enroll(Ljava/lang/String;)V

    .line 1689
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_d27

    .line 1678
    :pswitch_cfc
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getRevision()J

    move-result-wide p0

    .line 1679
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1680
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_d27

    .line 1671
    :pswitch_d07
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getMinor()J

    move-result-wide p0

    .line 1672
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1673
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_d27

    .line 1664
    :pswitch_d12
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getMajor()J

    move-result-wide p0

    .line 1665
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1666
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_d27

    .line 1657
    :pswitch_d1d
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getVersion()J

    move-result-wide p0

    .line 1658
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1659
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    :goto_d27
    return v1

    :pswitch_data_d28
    .packed-switch 0x1
        :pswitch_d1d
        :pswitch_d12
        :pswitch_d07
        :pswitch_cfc
        :pswitch_cee
        :pswitch_ce0
        :pswitch_cd2
        :pswitch_ccb
        :pswitch_cc0
        :pswitch_cb2
        :pswitch_ca6
        :pswitch_c97
        :pswitch_c84
        :pswitch_c71
        :pswitch_c5e
        :pswitch_c4f
        :pswitch_c43
        :pswitch_c34
        :pswitch_c28
        :pswitch_c19
        :pswitch_c0d
        :pswitch_bfe
        :pswitch_bf2
        :pswitch_be3
        :pswitch_bd7
        :pswitch_bc0
        :pswitch_bb4
        :pswitch_ba5
        :pswitch_b96
        :pswitch_b8a
        :pswitch_b7b
        :pswitch_b6f
        :pswitch_b60
        :pswitch_b54
        :pswitch_b45
        :pswitch_b2e
        :pswitch_b17
        :pswitch_b00
        :pswitch_ae9
        :pswitch_ad6
        :pswitch_aca
        :pswitch_abe
        :pswitch_aaf
        :pswitch_a9c
        :pswitch_a89
        :pswitch_a76
        :pswitch_a5b
        :pswitch_a48
        :pswitch_a35
        :pswitch_a22
        :pswitch_a0f
        :pswitch_a00
        :pswitch_9e9
        :pswitch_9d2
        :pswitch_9bf
        :pswitch_9b0
        :pswitch_9a4
        :pswitch_991
        :pswitch_982
        :pswitch_976
        :pswitch_963
        :pswitch_950
        :pswitch_941
        :pswitch_935
        :pswitch_91e
        :pswitch_903
        :pswitch_8f7
        :pswitch_8ef
        :pswitch_8e7
        :pswitch_8df
        :pswitch_8bf
        :pswitch_8b0
        :pswitch_8a1
        :pswitch_895
        :pswitch_889
        :pswitch_87d
        :pswitch_871
        :pswitch_865
        :pswitch_859
        :pswitch_84a
        :pswitch_83e
        :pswitch_823
        :pswitch_817
        :pswitch_80b
        :pswitch_7ff
        :pswitch_7f3
        :pswitch_7e4
        :pswitch_7d8
        :pswitch_7c9
        :pswitch_7bd
        :pswitch_7a6
        :pswitch_793
        :pswitch_778
        :pswitch_76c
        :pswitch_759
        :pswitch_742
        :pswitch_733
        :pswitch_727
        :pswitch_718
        :pswitch_70c
        :pswitch_6fd
        :pswitch_6f1
        :pswitch_6e9
        :pswitch_6e1
        :pswitch_6d9
        :pswitch_6ca
        :pswitch_6be
        :pswitch_6af
        :pswitch_6a3
        :pswitch_694
        :pswitch_688
        :pswitch_679
        :pswitch_66d
        :pswitch_65a
        :pswitch_64e
        :pswitch_63b
        :pswitch_62f
        :pswitch_623
        :pswitch_617
        :pswitch_604
        :pswitch_5f8
        :pswitch_5ec
        :pswitch_5e0
        :pswitch_5d1
        :pswitch_5c2
        :pswitch_5b6
        :pswitch_5a7
        :pswitch_59b
        :pswitch_588
        :pswitch_575
        :pswitch_566
        :pswitch_557
        :pswitch_54b
        :pswitch_538
        :pswitch_525
        :pswitch_519
        :pswitch_502
        :pswitch_4e7
        :pswitch_4db
        :pswitch_4cf
        :pswitch_4c0
        :pswitch_4b4
        :pswitch_4a5
        :pswitch_499
        :pswitch_482
        :pswitch_46f
        :pswitch_45c
        :pswitch_449
        :pswitch_432
        :pswitch_41b
        :pswitch_408
        :pswitch_3f1
        :pswitch_3de
        :pswitch_3cf
        :pswitch_3c3
        :pswitch_3b4
        :pswitch_3a8
        :pswitch_395
        :pswitch_37e
        :pswitch_36f
        :pswitch_354
        :pswitch_341
        :pswitch_32e
        :pswitch_317
        :pswitch_300
        :pswitch_2ed
        :pswitch_2da
        :pswitch_2ce
        :pswitch_2c2
        :pswitch_2b6
        :pswitch_2aa
        :pswitch_29b
        :pswitch_28f
        :pswitch_27c
        :pswitch_274
        :pswitch_265
        :pswitch_259
        :pswitch_24a
        :pswitch_23e
        :pswitch_22f
        :pswitch_223
        :pswitch_217
        :pswitch_204
        :pswitch_1ed
        :pswitch_1da
        :pswitch_1c3
        :pswitch_1b0
        :pswitch_199
        :pswitch_17a
        :pswitch_16b
        :pswitch_15f
        :pswitch_150
        :pswitch_144
        :pswitch_131
        :pswitch_11e
        :pswitch_10f
        :pswitch_103
        :pswitch_f0
        :pswitch_dd
        :pswitch_ca
        :pswitch_b7
        :pswitch_a0
        :pswitch_91
        :pswitch_82
        :pswitch_73
        :pswitch_60
        :pswitch_54
        :pswitch_3d
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
