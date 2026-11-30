.class public abstract Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub;
.super Landroid/os/Binder;
.source "IMotoDevicePolicyAdapterService.java"

# interfaces
.implements Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addFolderToAppTray:I = 0x70

.field static final blacklist TRANSACTION_createAppShortcut:I = 0x38

.field static final blacklist TRANSACTION_createBookmarkShortcut:I = 0x3a

.field static final blacklist TRANSACTION_createFolder:I = 0x3f

.field static final blacklist TRANSACTION_createPermanentThinkshieldRules:I = 0x25

.field static final blacklist TRANSACTION_createWidget:I = 0x3d

.field static final blacklist TRANSACTION_deleteAppShortcut:I = 0x39

.field static final blacklist TRANSACTION_deleteBookmarkShortcut:I = 0x3b

.field static final blacklist TRANSACTION_deleteWidget:I = 0x3e

.field static final blacklist TRANSACTION_getActionDeviceOwnerChangedName:I = 0xb

.field static final blacklist TRANSACTION_getActionProfileOwnerChangedName:I = 0xc

.field static final blacklist TRANSACTION_getAddDeviceAdminComponentName:I = 0xd

.field static final blacklist TRANSACTION_getAirplaneModeCustomPropertyName:I = 0x1

.field static final blacklist TRANSACTION_getAirplaneModeGooglePropertyName:I = 0x2

.field static final blacklist TRANSACTION_getAvailableDisplayDensityValues:I = 0x6a

.field static final blacklist TRANSACTION_getAvailableFontSizeValues:I = 0x6b

.field static final blacklist TRANSACTION_getBusinessEditionFlagCustomPropertyName:I = 0x3

.field static final blacklist TRANSACTION_getCallAndMessageCustomPropertyName:I = 0x71

.field static final blacklist TRANSACTION_getClipboardProperty:I = 0x56

.field static final blacklist TRANSACTION_getDefaultCell:I = 0x33

.field static final blacklist TRANSACTION_getDefaultHotSeatIndex:I = 0x37

.field static final blacklist TRANSACTION_getDefaultScreen:I = 0x36

.field static final blacklist TRANSACTION_getDefaultSpan:I = 0x35

.field static final blacklist TRANSACTION_getDesktopMaxScreenTimeoutPropertyName:I = 0x4e

.field static final blacklist TRANSACTION_getDesktopModePropertyName:I = 0x50

.field static final blacklist TRANSACTION_getDeviceOwnerComponentOnAnyUser:I = 0x15

.field static final blacklist TRANSACTION_getDeviceOwnerComponentOnCallingUser:I = 0x1a

.field static final blacklist TRANSACTION_getDeviceOwnerUserId:I = 0x18

.field static final blacklist TRANSACTION_getDisableRecentAppsPropertyName:I = 0x6e

.field static final blacklist TRANSACTION_getDisallowBatterySaverPropertyName:I = 0x8

.field static final blacklist TRANSACTION_getDisallowBluetoothSharingCustomPropertyName:I = 0x6

.field static final blacklist TRANSACTION_getDisallowBluetoothSharingGooglePropertyName:I = 0x7

.field static final blacklist TRANSACTION_getDisplayPropertyName:I = 0x49

.field static final blacklist TRANSACTION_getDomainAccountsControlToastString:I = 0x6c

.field static final blacklist TRANSACTION_getDomesticDataRoamingProperty:I = 0x74

.field static final blacklist TRANSACTION_getExemptPackages:I = 0x24

.field static final blacklist TRANSACTION_getFdrCustomPropertyName:I = 0x20

.field static final blacklist TRANSACTION_getFdrGooglePropertyName:I = 0x21

.field static final blacklist TRANSACTION_getFdrProtection:I = 0x23

.field static final blacklist TRANSACTION_getFileTransferPropertyName:I = 0x4b

.field static final blacklist TRANSACTION_getFotaProtection:I = 0x28

.field static final blacklist TRANSACTION_getGameModePropertyName:I = 0x53

.field static final blacklist TRANSACTION_getGlobalSettingInt:I = 0x2a

.field static final blacklist TRANSACTION_getGlobalSettingString:I = 0x2b

.field static final blacklist TRANSACTION_getGlobalSettingUriFor:I = 0x2d

.field static final blacklist TRANSACTION_getGridSize:I = 0x32

.field static final blacklist TRANSACTION_getHotspotSecuritySecurePropertyName:I = 0x30

.field static final blacklist TRANSACTION_getInternationalDataRoamingProperty:I = 0x75

.field static final blacklist TRANSACTION_getInvalidCell:I = 0x34

.field static final blacklist TRANSACTION_getKeyRemappingSecurePropertyName:I = 0x31

.field static final blacklist TRANSACTION_getMajorVersion:I = 0x64

.field static final blacklist TRANSACTION_getMinorVersion:I = 0x65

.field static final blacklist TRANSACTION_getMirrorModePropertyName:I = 0x55

.field static final blacklist TRANSACTION_getOptzChargControlPropertyName:I = 0x5

.field static final blacklist TRANSACTION_getOverChargProtControlPropertyName:I = 0x4

.field static final blacklist TRANSACTION_getPatchVersion:I = 0x66

.field static final blacklist TRANSACTION_getPhishingDetectionCustomPropertyName:I = 0x40

.field static final blacklist TRANSACTION_getPinScrambleSystemPropertyName:I = 0x41

.field static final blacklist TRANSACTION_getPolicyDisabledState:I = 0x9

.field static final blacklist TRANSACTION_getPolicyEnabledState:I = 0xa

.field static final blacklist TRANSACTION_getPowerOffCustomPropertyName:I = 0x42

.field static final blacklist TRANSACTION_getPowerOffGooglePropertyName:I = 0x43

.field static final blacklist TRANSACTION_getPowerSaveSecMaxPropertyName:I = 0x4d

.field static final blacklist TRANSACTION_getProfileOwner:I = 0x14

.field static final blacklist TRANSACTION_getProfileOwnerAsUser:I = 0x13

.field static final blacklist TRANSACTION_getProtectedLockScreenSecurePropertyName:I = 0x45

.field static final blacklist TRANSACTION_getProtectedPackages:I = 0x46

.field static final blacklist TRANSACTION_getRDPPropertyName:I = 0x4a

.field static final blacklist TRANSACTION_getReadyForAllProperty:I = 0x57

.field static final blacklist TRANSACTION_getReadyForCrossControlProperty:I = 0x59

.field static final blacklist TRANSACTION_getReadyForPcLockProperty:I = 0x58

.field static final blacklist TRANSACTION_getSafeModeCustomPropertyName:I = 0x5a

.field static final blacklist TRANSACTION_getSafeModeGooglePropertyName:I = 0x5b

.field static final blacklist TRANSACTION_getSecureSettingUriFor:I = 0x5c

.field static final blacklist TRANSACTION_getSerialNumber:I = 0x2f

.field static final blacklist TRANSACTION_getServiceProxyName:I = 0x63

.field static final blacklist TRANSACTION_getShareMobileDataPropertyName:I = 0x4c

.field static final blacklist TRANSACTION_getStreamingPropertyName:I = 0x4f

.field static final blacklist TRANSACTION_getSystemSettingUriFor:I = 0x60

.field static final blacklist TRANSACTION_getTvModePropertyName:I = 0x51

.field static final blacklist TRANSACTION_getVideoChatModePropertyName:I = 0x52

.field static final blacklist TRANSACTION_getW365ModePropertyName:I = 0x54

.field static final blacklist TRANSACTION_getWebcamPropertyName:I = 0x48

.field static final blacklist TRANSACTION_getWifiBlocklistGlobalPropertyName:I = 0x67

.field static final blacklist TRANSACTION_getWifiCallingTilesToBeHidden:I = 0x72

.field static final blacklist TRANSACTION_getWifiSecuritySecurePropertyName:I = 0x69

.field static final blacklist TRANSACTION_isDeviceManaged:I = 0x19

.field static final blacklist TRANSACTION_isDeviceOwnerApp:I = 0x17

.field static final blacklist TRANSACTION_isEnhancedDataRoamingEnabled:I = 0x73

.field static final blacklist TRANSACTION_isOrganizationOwnedDeviceWithManagedProfile:I = 0x12

.field static final blacklist TRANSACTION_isProfileOwnerApp:I = 0x16

.field static final blacklist TRANSACTION_isSecureHardware:I = 0x2e

.field static final blacklist TRANSACTION_isSupported:I = 0x47

.field static final blacklist TRANSACTION_putGlobalSettingInt:I = 0x29

.field static final blacklist TRANSACTION_putGlobalSettingString:I = 0x2c

.field static final blacklist TRANSACTION_putSecureSettingInt:I = 0x5e

.field static final blacklist TRANSACTION_putSecureSettingIntForUser:I = 0x5d

.field static final blacklist TRANSACTION_putSecureSettingString:I = 0x5f

.field static final blacklist TRANSACTION_putSystemSettingIntForUser:I = 0x61

.field static final blacklist TRANSACTION_redirectTcpTraffic:I = 0x62

.field static final blacklist TRANSACTION_resetMinimumRequiredWifiSecurityLevelByMotoDpms:I = 0x1f

.field static final blacklist TRANSACTION_resetParentUserRestrictionSetByMotoDpms:I = 0x11

.field static final blacklist TRANSACTION_resetUserRestrictionSetByMotoDpms:I = 0x10

.field static final blacklist TRANSACTION_resetWifiSsidPolicyByMotoDpms:I = 0x1d

.field static final blacklist TRANSACTION_setActiveAdmin:I = 0x1b

.field static final blacklist TRANSACTION_setAppConnectionRestrictions:I = 0x26

.field static final blacklist TRANSACTION_setFdrProtection:I = 0x22

.field static final blacklist TRANSACTION_setFotaProtection:I = 0x27

.field static final blacklist TRANSACTION_setGridLayout:I = 0x6f

.field static final blacklist TRANSACTION_setHomeScreenLock:I = 0x3c

.field static final blacklist TRANSACTION_setMinimumRequiredWifiSecurityLevelByMotoDpms:I = 0x1e

.field static final blacklist TRANSACTION_setParentUserRestrictionByMotoDpms:I = 0xf

.field static final blacklist TRANSACTION_setPowerOff:I = 0x44

.field static final blacklist TRANSACTION_setProfileTabNamesInLauncher:I = 0x6d

.field static final blacklist TRANSACTION_setUidBlockedOnUnsecureNetworks:I = 0x68

.field static final blacklist TRANSACTION_setUserRestrictionByMotoDpms:I = 0xe

.field static final blacklist TRANSACTION_setWifiSsidPolicyByMotoDpms:I = 0x1c


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 1286
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 1287
    const-string v0, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static whitelist asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1298
    :cond_4
    const-string v0, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1299
    instance-of v1, v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    if-eqz v1, :cond_13

    .line 1300
    check-cast v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    return-object v0

    .line 1302
    :cond_13
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_164

    const/4 p0, 0x0

    return-object p0

    .line 1779
    :pswitch_5
    const-string p0, "getInternationalDataRoamingProperty"

    return-object p0

    .line 1775
    :pswitch_8
    const-string p0, "getDomesticDataRoamingProperty"

    return-object p0

    .line 1771
    :pswitch_b
    const-string p0, "isEnhancedDataRoamingEnabled"

    return-object p0

    .line 1767
    :pswitch_e
    const-string p0, "getWifiCallingTilesToBeHidden"

    return-object p0

    .line 1763
    :pswitch_11
    const-string p0, "getCallAndMessageCustomPropertyName"

    return-object p0

    .line 1759
    :pswitch_14
    const-string p0, "addFolderToAppTray"

    return-object p0

    .line 1755
    :pswitch_17
    const-string p0, "setGridLayout"

    return-object p0

    .line 1751
    :pswitch_1a
    const-string p0, "getDisableRecentAppsPropertyName"

    return-object p0

    .line 1747
    :pswitch_1d
    const-string p0, "setProfileTabNamesInLauncher"

    return-object p0

    .line 1743
    :pswitch_20
    const-string p0, "getDomainAccountsControlToastString"

    return-object p0

    .line 1739
    :pswitch_23
    const-string p0, "getAvailableFontSizeValues"

    return-object p0

    .line 1735
    :pswitch_26
    const-string p0, "getAvailableDisplayDensityValues"

    return-object p0

    .line 1731
    :pswitch_29
    const-string p0, "getWifiSecuritySecurePropertyName"

    return-object p0

    .line 1727
    :pswitch_2c
    const-string p0, "setUidBlockedOnUnsecureNetworks"

    return-object p0

    .line 1723
    :pswitch_2f
    const-string p0, "getWifiBlocklistGlobalPropertyName"

    return-object p0

    .line 1719
    :pswitch_32
    const-string p0, "getPatchVersion"

    return-object p0

    .line 1715
    :pswitch_35
    const-string p0, "getMinorVersion"

    return-object p0

    .line 1711
    :pswitch_38
    const-string p0, "getMajorVersion"

    return-object p0

    .line 1707
    :pswitch_3b
    const-string p0, "getServiceProxyName"

    return-object p0

    .line 1703
    :pswitch_3e
    const-string p0, "redirectTcpTraffic"

    return-object p0

    .line 1699
    :pswitch_41
    const-string p0, "putSystemSettingIntForUser"

    return-object p0

    .line 1695
    :pswitch_44
    const-string p0, "getSystemSettingUriFor"

    return-object p0

    .line 1691
    :pswitch_47
    const-string p0, "putSecureSettingString"

    return-object p0

    .line 1687
    :pswitch_4a
    const-string p0, "putSecureSettingInt"

    return-object p0

    .line 1683
    :pswitch_4d
    const-string p0, "putSecureSettingIntForUser"

    return-object p0

    .line 1679
    :pswitch_50
    const-string p0, "getSecureSettingUriFor"

    return-object p0

    .line 1675
    :pswitch_53
    const-string p0, "getSafeModeGooglePropertyName"

    return-object p0

    .line 1671
    :pswitch_56
    const-string p0, "getSafeModeCustomPropertyName"

    return-object p0

    .line 1667
    :pswitch_59
    const-string p0, "getReadyForCrossControlProperty"

    return-object p0

    .line 1663
    :pswitch_5c
    const-string p0, "getReadyForPcLockProperty"

    return-object p0

    .line 1659
    :pswitch_5f
    const-string p0, "getReadyForAllProperty"

    return-object p0

    .line 1655
    :pswitch_62
    const-string p0, "getClipboardProperty"

    return-object p0

    .line 1651
    :pswitch_65
    const-string p0, "getMirrorModePropertyName"

    return-object p0

    .line 1647
    :pswitch_68
    const-string p0, "getW365ModePropertyName"

    return-object p0

    .line 1643
    :pswitch_6b
    const-string p0, "getGameModePropertyName"

    return-object p0

    .line 1639
    :pswitch_6e
    const-string p0, "getVideoChatModePropertyName"

    return-object p0

    .line 1635
    :pswitch_71
    const-string p0, "getTvModePropertyName"

    return-object p0

    .line 1631
    :pswitch_74
    const-string p0, "getDesktopModePropertyName"

    return-object p0

    .line 1627
    :pswitch_77
    const-string p0, "getStreamingPropertyName"

    return-object p0

    .line 1623
    :pswitch_7a
    const-string p0, "getDesktopMaxScreenTimeoutPropertyName"

    return-object p0

    .line 1619
    :pswitch_7d
    const-string p0, "getPowerSaveSecMaxPropertyName"

    return-object p0

    .line 1615
    :pswitch_80
    const-string p0, "getShareMobileDataPropertyName"

    return-object p0

    .line 1611
    :pswitch_83
    const-string p0, "getFileTransferPropertyName"

    return-object p0

    .line 1607
    :pswitch_86
    const-string p0, "getRDPPropertyName"

    return-object p0

    .line 1603
    :pswitch_89
    const-string p0, "getDisplayPropertyName"

    return-object p0

    .line 1599
    :pswitch_8c
    const-string p0, "getWebcamPropertyName"

    return-object p0

    .line 1595
    :pswitch_8f
    const-string p0, "isSupported"

    return-object p0

    .line 1591
    :pswitch_92
    const-string p0, "getProtectedPackages"

    return-object p0

    .line 1587
    :pswitch_95
    const-string p0, "getProtectedLockScreenSecurePropertyName"

    return-object p0

    .line 1583
    :pswitch_98
    const-string p0, "setPowerOff"

    return-object p0

    .line 1579
    :pswitch_9b
    const-string p0, "getPowerOffGooglePropertyName"

    return-object p0

    .line 1575
    :pswitch_9e
    const-string p0, "getPowerOffCustomPropertyName"

    return-object p0

    .line 1571
    :pswitch_a1
    const-string p0, "getPinScrambleSystemPropertyName"

    return-object p0

    .line 1567
    :pswitch_a4
    const-string p0, "getPhishingDetectionCustomPropertyName"

    return-object p0

    .line 1563
    :pswitch_a7
    const-string p0, "createFolder"

    return-object p0

    .line 1559
    :pswitch_aa
    const-string p0, "deleteWidget"

    return-object p0

    .line 1555
    :pswitch_ad
    const-string p0, "createWidget"

    return-object p0

    .line 1551
    :pswitch_b0
    const-string p0, "setHomeScreenLock"

    return-object p0

    .line 1547
    :pswitch_b3
    const-string p0, "deleteBookmarkShortcut"

    return-object p0

    .line 1543
    :pswitch_b6
    const-string p0, "createBookmarkShortcut"

    return-object p0

    .line 1539
    :pswitch_b9
    const-string p0, "deleteAppShortcut"

    return-object p0

    .line 1535
    :pswitch_bc
    const-string p0, "createAppShortcut"

    return-object p0

    .line 1531
    :pswitch_bf
    const-string p0, "getDefaultHotSeatIndex"

    return-object p0

    .line 1527
    :pswitch_c2
    const-string p0, "getDefaultScreen"

    return-object p0

    .line 1523
    :pswitch_c5
    const-string p0, "getDefaultSpan"

    return-object p0

    .line 1519
    :pswitch_c8
    const-string p0, "getInvalidCell"

    return-object p0

    .line 1515
    :pswitch_cb
    const-string p0, "getDefaultCell"

    return-object p0

    .line 1511
    :pswitch_ce
    const-string p0, "getGridSize"

    return-object p0

    .line 1507
    :pswitch_d1
    const-string p0, "getKeyRemappingSecurePropertyName"

    return-object p0

    .line 1503
    :pswitch_d4
    const-string p0, "getHotspotSecuritySecurePropertyName"

    return-object p0

    .line 1499
    :pswitch_d7
    const-string p0, "getSerialNumber"

    return-object p0

    .line 1495
    :pswitch_da
    const-string p0, "isSecureHardware"

    return-object p0

    .line 1491
    :pswitch_dd
    const-string p0, "getGlobalSettingUriFor"

    return-object p0

    .line 1487
    :pswitch_e0
    const-string p0, "putGlobalSettingString"

    return-object p0

    .line 1483
    :pswitch_e3
    const-string p0, "getGlobalSettingString"

    return-object p0

    .line 1479
    :pswitch_e6
    const-string p0, "getGlobalSettingInt"

    return-object p0

    .line 1475
    :pswitch_e9
    const-string p0, "putGlobalSettingInt"

    return-object p0

    .line 1471
    :pswitch_ec
    const-string p0, "getFotaProtection"

    return-object p0

    .line 1467
    :pswitch_ef
    const-string p0, "setFotaProtection"

    return-object p0

    .line 1463
    :pswitch_f2
    const-string p0, "setAppConnectionRestrictions"

    return-object p0

    .line 1459
    :pswitch_f5
    const-string p0, "createPermanentThinkshieldRules"

    return-object p0

    .line 1455
    :pswitch_f8
    const-string p0, "getExemptPackages"

    return-object p0

    .line 1451
    :pswitch_fb
    const-string p0, "getFdrProtection"

    return-object p0

    .line 1447
    :pswitch_fe
    const-string p0, "setFdrProtection"

    return-object p0

    .line 1443
    :pswitch_101
    const-string p0, "getFdrGooglePropertyName"

    return-object p0

    .line 1439
    :pswitch_104
    const-string p0, "getFdrCustomPropertyName"

    return-object p0

    .line 1435
    :pswitch_107
    const-string p0, "resetMinimumRequiredWifiSecurityLevelByMotoDpms"

    return-object p0

    .line 1431
    :pswitch_10a
    const-string p0, "setMinimumRequiredWifiSecurityLevelByMotoDpms"

    return-object p0

    .line 1427
    :pswitch_10d
    const-string p0, "resetWifiSsidPolicyByMotoDpms"

    return-object p0

    .line 1423
    :pswitch_110
    const-string p0, "setWifiSsidPolicyByMotoDpms"

    return-object p0

    .line 1419
    :pswitch_113
    const-string p0, "setActiveAdmin"

    return-object p0

    .line 1415
    :pswitch_116
    const-string p0, "getDeviceOwnerComponentOnCallingUser"

    return-object p0

    .line 1411
    :pswitch_119
    const-string p0, "isDeviceManaged"

    return-object p0

    .line 1407
    :pswitch_11c
    const-string p0, "getDeviceOwnerUserId"

    return-object p0

    .line 1403
    :pswitch_11f
    const-string p0, "isDeviceOwnerApp"

    return-object p0

    .line 1399
    :pswitch_122
    const-string p0, "isProfileOwnerApp"

    return-object p0

    .line 1395
    :pswitch_125
    const-string p0, "getDeviceOwnerComponentOnAnyUser"

    return-object p0

    .line 1391
    :pswitch_128
    const-string p0, "getProfileOwner"

    return-object p0

    .line 1387
    :pswitch_12b
    const-string p0, "getProfileOwnerAsUser"

    return-object p0

    .line 1383
    :pswitch_12e
    const-string p0, "isOrganizationOwnedDeviceWithManagedProfile"

    return-object p0

    .line 1379
    :pswitch_131
    const-string p0, "resetParentUserRestrictionSetByMotoDpms"

    return-object p0

    .line 1375
    :pswitch_134
    const-string p0, "resetUserRestrictionSetByMotoDpms"

    return-object p0

    .line 1371
    :pswitch_137
    const-string p0, "setParentUserRestrictionByMotoDpms"

    return-object p0

    .line 1367
    :pswitch_13a
    const-string p0, "setUserRestrictionByMotoDpms"

    return-object p0

    .line 1363
    :pswitch_13d
    const-string p0, "getAddDeviceAdminComponentName"

    return-object p0

    .line 1359
    :pswitch_140
    const-string p0, "getActionProfileOwnerChangedName"

    return-object p0

    .line 1355
    :pswitch_143
    const-string p0, "getActionDeviceOwnerChangedName"

    return-object p0

    .line 1351
    :pswitch_146
    const-string p0, "getPolicyEnabledState"

    return-object p0

    .line 1347
    :pswitch_149
    const-string p0, "getPolicyDisabledState"

    return-object p0

    .line 1343
    :pswitch_14c
    const-string p0, "getDisallowBatterySaverPropertyName"

    return-object p0

    .line 1339
    :pswitch_14f
    const-string p0, "getDisallowBluetoothSharingGooglePropertyName"

    return-object p0

    .line 1335
    :pswitch_152
    const-string p0, "getDisallowBluetoothSharingCustomPropertyName"

    return-object p0

    .line 1331
    :pswitch_155
    const-string p0, "getOptzChargControlPropertyName"

    return-object p0

    .line 1327
    :pswitch_158
    const-string p0, "getOverChargProtControlPropertyName"

    return-object p0

    .line 1323
    :pswitch_15b
    const-string p0, "getBusinessEditionFlagCustomPropertyName"

    return-object p0

    .line 1319
    :pswitch_15e
    const-string p0, "getAirplaneModeGooglePropertyName"

    return-object p0

    .line 1315
    :pswitch_161
    const-string p0, "getAirplaneModeCustomPropertyName"

    return-object p0

    :pswitch_data_164
    .packed-switch 0x1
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
    const/16 p0, 0x74

    return p0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 2

    .line 1790
    invoke-static {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1795
    const-string v0, "com.motorola.internal.enterprise.devicepolicyadapter.IMotoDevicePolicyAdapterService"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 1796
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 1799
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    packed-switch p1, :pswitch_data_716

    .line 2819
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 2812
    :pswitch_1e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getInternationalDataRoamingProperty()Ljava/lang/String;

    move-result-object p0

    .line 2813
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2814
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2805
    :pswitch_2a
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDomesticDataRoamingProperty()Ljava/lang/String;

    move-result-object p0

    .line 2806
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2807
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2798
    :pswitch_36
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isEnhancedDataRoamingEnabled()Z

    move-result p0

    .line 2799
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2800
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 2791
    :pswitch_42
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getWifiCallingTilesToBeHidden()Ljava/util/List;

    move-result-object p0

    .line 2792
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2793
    invoke-static {p3, p0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    goto/16 :goto_715

    .line 2782
    :pswitch_4e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2783
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2784
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getCallAndMessageCustomPropertyName(I)Ljava/lang/String;

    move-result-object p0

    .line 2785
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2786
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2773
    :pswitch_61
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 2774
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2775
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->addFolderToAppTray(Landroid/os/Bundle;)V

    .line 2776
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2764
    :pswitch_74
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2765
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2766
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setGridLayout(Ljava/lang/String;)V

    .line 2767
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2756
    :pswitch_83
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDisableRecentAppsPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2757
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2758
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2748
    :pswitch_8f
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    .line 2749
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2750
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setProfileTabNamesInLauncher(Landroid/os/Bundle;)V

    .line 2751
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2740
    :pswitch_a2
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDomainAccountsControlToastString()Ljava/lang/String;

    move-result-object p0

    .line 2741
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2742
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2733
    :pswitch_ae
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getAvailableFontSizeValues()[Ljava/lang/String;

    move-result-object p0

    .line 2734
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2735
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2726
    :pswitch_ba
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getAvailableDisplayDensityValues()[I

    move-result-object p0

    .line 2727
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2728
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeIntArray([I)V

    goto/16 :goto_715

    .line 2719
    :pswitch_c6
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getWifiSecuritySecurePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2720
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2721
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2709
    :pswitch_d2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2711
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 2712
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2713
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setUidBlockedOnUnsecureNetworks(IZ)V

    .line 2714
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2701
    :pswitch_e5
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getWifiBlocklistGlobalPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2702
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2703
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2694
    :pswitch_f1
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPatchVersion()J

    move-result-wide p0

    .line 2695
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2696
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_715

    .line 2687
    :pswitch_fd
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getMinorVersion()J

    move-result-wide p0

    .line 2688
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2689
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_715

    .line 2680
    :pswitch_109
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getMajorVersion()J

    move-result-wide p0

    .line 2681
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2682
    invoke-virtual {p3, p0, p1}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_715

    .line 2673
    :pswitch_115
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getServiceProxyName()Ljava/lang/String;

    move-result-object p0

    .line 2674
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2675
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2657
    :pswitch_121
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 2659
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 2661
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 2663
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v6

    .line 2665
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 2666
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 2667
    invoke-interface/range {v2 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->redirectTcpTraffic(ZLjava/lang/String;I[II)V

    .line 2668
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2644
    :pswitch_141
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2646
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2648
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2649
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2650
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSystemSettingIntForUser(Ljava/lang/String;II)V

    .line 2651
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2634
    :pswitch_158
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2635
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2636
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getSystemSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 2637
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2638
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 2623
    :pswitch_16b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2625
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2626
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2627
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSecureSettingString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2628
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2612
    :pswitch_17e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2614
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2615
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2616
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSecureSettingInt(Ljava/lang/String;I)V

    .line 2617
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2599
    :pswitch_191
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2601
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2603
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2604
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2605
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSecureSettingIntForUser(Ljava/lang/String;II)V

    .line 2606
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2589
    :pswitch_1a8
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2590
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2591
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 2592
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2593
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 2581
    :pswitch_1bb
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getSafeModeGooglePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2582
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2583
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2574
    :pswitch_1c7
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getSafeModeCustomPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2575
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2576
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2567
    :pswitch_1d3
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getReadyForCrossControlProperty()Ljava/lang/String;

    move-result-object p0

    .line 2568
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2569
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2560
    :pswitch_1df
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getReadyForPcLockProperty()Ljava/lang/String;

    move-result-object p0

    .line 2561
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2562
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2553
    :pswitch_1eb
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getReadyForAllProperty()Ljava/lang/String;

    move-result-object p0

    .line 2554
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2555
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2546
    :pswitch_1f7
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getClipboardProperty()Ljava/lang/String;

    move-result-object p0

    .line 2547
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2548
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2539
    :pswitch_203
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getMirrorModePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2540
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2541
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2532
    :pswitch_20f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getW365ModePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2533
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2534
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2525
    :pswitch_21b
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGameModePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2526
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2527
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2518
    :pswitch_227
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getVideoChatModePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2519
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2520
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2511
    :pswitch_233
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getTvModePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2512
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2513
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2504
    :pswitch_23f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDesktopModePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2505
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2506
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2497
    :pswitch_24b
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getStreamingPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2498
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2499
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2490
    :pswitch_257
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDesktopMaxScreenTimeoutPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2491
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2492
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2483
    :pswitch_263
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPowerSaveSecMaxPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2484
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2485
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2476
    :pswitch_26f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getShareMobileDataPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2477
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2478
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2469
    :pswitch_27b
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getFileTransferPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2470
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2471
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2462
    :pswitch_287
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getRDPPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2463
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2464
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2455
    :pswitch_293
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDisplayPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2456
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2457
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2448
    :pswitch_29f
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getWebcamPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2449
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2450
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2441
    :pswitch_2ab
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isSupported()Z

    move-result p0

    .line 2442
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2443
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 2434
    :pswitch_2b7
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getProtectedPackages()Ljava/util/List;

    move-result-object p0

    .line 2435
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2436
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    goto/16 :goto_715

    .line 2427
    :pswitch_2c3
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getProtectedLockScreenSecurePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2428
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2429
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2419
    :pswitch_2cf
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2420
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2421
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setPowerOff(Z)V

    .line 2422
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2411
    :pswitch_2de
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPowerOffGooglePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2412
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2413
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2404
    :pswitch_2ea
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPowerOffCustomPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2405
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2406
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2397
    :pswitch_2f6
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPinScrambleSystemPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2398
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2399
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2390
    :pswitch_302
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPhishingDetectionCustomPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2391
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2392
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2372
    :pswitch_30e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2374
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 2376
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 2378
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 2380
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 2382
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 2383
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 2384
    invoke-interface/range {v2 .. v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V

    .line 2385
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2359
    :pswitch_332
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2361
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2363
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2364
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2365
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V

    .line 2366
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2338
    :pswitch_349
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2340
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 2342
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 2344
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 2346
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 2348
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 2350
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 2351
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 2352
    invoke-interface/range {v2 .. v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V

    .line 2353
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2329
    :pswitch_371
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2330
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2331
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setHomeScreenLock(Z)V

    .line 2332
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2318
    :pswitch_380
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2320
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2321
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2322
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->deleteBookmarkShortcut(Ljava/lang/String;I)V

    .line 2323
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2297
    :pswitch_393
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2299
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 2301
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 2303
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 2305
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 2307
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 2309
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 2310
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 2311
    invoke-interface/range {v2 .. v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V

    .line 2312
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2284
    :pswitch_3bb
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2286
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2288
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2289
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2290
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V

    .line 2291
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2263
    :pswitch_3d2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2265
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 2267
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 2269
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 2271
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v7

    .line 2273
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 2275
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 2276
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 2277
    invoke-interface/range {v2 .. v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createAppShortcut(Ljava/lang/String;IIIZZI)V

    .line 2278
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2255
    :pswitch_3fa
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDefaultHotSeatIndex()I

    move-result p0

    .line 2256
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2257
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_715

    .line 2248
    :pswitch_406
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDefaultScreen()I

    move-result p0

    .line 2249
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2250
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_715

    .line 2241
    :pswitch_412
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDefaultSpan()I

    move-result p0

    .line 2242
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2243
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_715

    .line 2234
    :pswitch_41e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getInvalidCell()I

    move-result p0

    .line 2235
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2236
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_715

    .line 2227
    :pswitch_42a
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDefaultCell()I

    move-result p0

    .line 2228
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2229
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_715

    .line 2220
    :pswitch_436
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object p0

    .line 2221
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2222
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 2213
    :pswitch_442
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getKeyRemappingSecurePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2214
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2215
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2206
    :pswitch_44e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getHotspotSecuritySecurePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2207
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2208
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2199
    :pswitch_45a
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getSerialNumber()Ljava/lang/String;

    move-result-object p0

    .line 2200
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2201
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2192
    :pswitch_466
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isSecureHardware()Z

    move-result p0

    .line 2193
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2194
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 2183
    :pswitch_472
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2184
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2185
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 2186
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2187
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 2171
    :pswitch_485
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2173
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2174
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2175
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 2176
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2177
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 2159
    :pswitch_49c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2161
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 2162
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2163
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2164
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2165
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2147
    :pswitch_4b3
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2149
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2150
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2151
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result p0

    .line 2152
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2153
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_715

    .line 2136
    :pswitch_4ca
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 2138
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 2139
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2140
    invoke-interface {p0, p1, p4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putGlobalSettingInt(Ljava/lang/String;I)V

    .line 2141
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2128
    :pswitch_4dd
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getFotaProtection()Z

    move-result p0

    .line 2129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2130
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 2120
    :pswitch_4e9
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2121
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2122
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setFotaProtection(Z)V

    .line 2123
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2103
    :pswitch_4f8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 2105
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 2107
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v5

    .line 2109
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v6

    .line 2111
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 2112
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v2, p0

    .line 2113
    invoke-interface/range {v2 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setAppConnectionRestrictions(II[IZI)V

    .line 2114
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2094
    :pswitch_518
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p1

    .line 2095
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2096
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createPermanentThinkshieldRules([I)V

    .line 2097
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2086
    :pswitch_527
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getExemptPackages()Ljava/util/List;

    move-result-object p0

    .line 2087
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2088
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    goto/16 :goto_715

    .line 2079
    :pswitch_533
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getFdrProtection()Z

    move-result p0

    .line 2080
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2081
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 2071
    :pswitch_53f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 2072
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2073
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setFdrProtection(Z)V

    .line 2074
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2063
    :pswitch_54e
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getFdrGooglePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2064
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2065
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2056
    :pswitch_55a
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getFdrCustomPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 2057
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2058
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 2050
    :pswitch_566
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->resetMinimumRequiredWifiSecurityLevelByMotoDpms()V

    .line 2051
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2042
    :pswitch_56e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 2043
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2044
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V

    .line 2045
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2035
    :pswitch_57d
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->resetWifiSsidPolicyByMotoDpms()V

    .line 2036
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2027
    :pswitch_585
    sget-object p1, Landroid/app/admin/WifiSsidPolicy;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/admin/WifiSsidPolicy;

    .line 2028
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2029
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V

    .line 2030
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2014
    :pswitch_598
    sget-object p1, Landroid/content/ComponentName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ComponentName;

    .line 2016
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 2018
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2019
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2020
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setActiveAdmin(Landroid/content/ComponentName;ZI)V

    .line 2021
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 2006
    :pswitch_5b3
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;

    move-result-object p0

    .line 2007
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2008
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 1999
    :pswitch_5bf
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isDeviceManaged()Z

    move-result p0

    .line 2000
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2001
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 1992
    :pswitch_5cb
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDeviceOwnerUserId()I

    move-result p0

    .line 1993
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1994
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_715

    .line 1983
    :pswitch_5d7
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1984
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1985
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isDeviceOwnerApp(Ljava/lang/String;)Z

    move-result p0

    .line 1986
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1987
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 1973
    :pswitch_5ea
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1974
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1975
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result p0

    .line 1976
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1977
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 1965
    :pswitch_5fd
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;

    move-result-object p0

    .line 1966
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1967
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 1958
    :pswitch_609
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getProfileOwner()Landroid/content/ComponentName;

    move-result-object p0

    .line 1959
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1960
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 1949
    :pswitch_615
    sget-object p1, Landroid/os/UserHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    .line 1950
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1951
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object p0

    .line 1952
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1953
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_715

    .line 1941
    :pswitch_62c
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result p0

    .line 1942
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1943
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto/16 :goto_715

    .line 1933
    :pswitch_638
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1934
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1935
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    .line 1936
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 1924
    :pswitch_647
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1925
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1926
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    .line 1927
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 1911
    :pswitch_656
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1913
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 1915
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 1916
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1917
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 1918
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 1898
    :pswitch_66d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1900
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p4

    .line 1902
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 1903
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1904
    invoke-interface {p0, p1, p4, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 1905
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_715

    .line 1890
    :pswitch_684
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getAddDeviceAdminComponentName()Ljava/lang/String;

    move-result-object p0

    .line 1891
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1892
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 1883
    :pswitch_690
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getActionProfileOwnerChangedName()Ljava/lang/String;

    move-result-object p0

    .line 1884
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1885
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 1876
    :pswitch_69c
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getActionDeviceOwnerChangedName()Ljava/lang/String;

    move-result-object p0

    .line 1877
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1878
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_715

    .line 1869
    :pswitch_6a8
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPolicyEnabledState()I

    move-result p0

    .line 1870
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1871
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_715

    .line 1862
    :pswitch_6b3
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getPolicyDisabledState()I

    move-result p0

    .line 1863
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1864
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_715

    .line 1855
    :pswitch_6be
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDisallowBatterySaverPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1856
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1857
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_715

    .line 1848
    :pswitch_6c9
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDisallowBluetoothSharingGooglePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1849
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1850
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_715

    .line 1841
    :pswitch_6d4
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getDisallowBluetoothSharingCustomPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1842
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1843
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_715

    .line 1834
    :pswitch_6df
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getOptzChargControlPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1835
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1836
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_715

    .line 1827
    :pswitch_6ea
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getOverChargProtControlPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1828
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1829
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_715

    .line 1820
    :pswitch_6f5
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getBusinessEditionFlagCustomPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1821
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1822
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_715

    .line 1813
    :pswitch_700
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getAirplaneModeGooglePropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1814
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1815
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_715

    .line 1806
    :pswitch_70b
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getAirplaneModeCustomPropertyName()Ljava/lang/String;

    move-result-object p0

    .line 1807
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1808
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :goto_715
    return v1

    :pswitch_data_716
    .packed-switch 0x1
        :pswitch_70b
        :pswitch_700
        :pswitch_6f5
        :pswitch_6ea
        :pswitch_6df
        :pswitch_6d4
        :pswitch_6c9
        :pswitch_6be
        :pswitch_6b3
        :pswitch_6a8
        :pswitch_69c
        :pswitch_690
        :pswitch_684
        :pswitch_66d
        :pswitch_656
        :pswitch_647
        :pswitch_638
        :pswitch_62c
        :pswitch_615
        :pswitch_609
        :pswitch_5fd
        :pswitch_5ea
        :pswitch_5d7
        :pswitch_5cb
        :pswitch_5bf
        :pswitch_5b3
        :pswitch_598
        :pswitch_585
        :pswitch_57d
        :pswitch_56e
        :pswitch_566
        :pswitch_55a
        :pswitch_54e
        :pswitch_53f
        :pswitch_533
        :pswitch_527
        :pswitch_518
        :pswitch_4f8
        :pswitch_4e9
        :pswitch_4dd
        :pswitch_4ca
        :pswitch_4b3
        :pswitch_49c
        :pswitch_485
        :pswitch_472
        :pswitch_466
        :pswitch_45a
        :pswitch_44e
        :pswitch_442
        :pswitch_436
        :pswitch_42a
        :pswitch_41e
        :pswitch_412
        :pswitch_406
        :pswitch_3fa
        :pswitch_3d2
        :pswitch_3bb
        :pswitch_393
        :pswitch_380
        :pswitch_371
        :pswitch_349
        :pswitch_332
        :pswitch_30e
        :pswitch_302
        :pswitch_2f6
        :pswitch_2ea
        :pswitch_2de
        :pswitch_2cf
        :pswitch_2c3
        :pswitch_2b7
        :pswitch_2ab
        :pswitch_29f
        :pswitch_293
        :pswitch_287
        :pswitch_27b
        :pswitch_26f
        :pswitch_263
        :pswitch_257
        :pswitch_24b
        :pswitch_23f
        :pswitch_233
        :pswitch_227
        :pswitch_21b
        :pswitch_20f
        :pswitch_203
        :pswitch_1f7
        :pswitch_1eb
        :pswitch_1df
        :pswitch_1d3
        :pswitch_1c7
        :pswitch_1bb
        :pswitch_1a8
        :pswitch_191
        :pswitch_17e
        :pswitch_16b
        :pswitch_158
        :pswitch_141
        :pswitch_121
        :pswitch_115
        :pswitch_109
        :pswitch_fd
        :pswitch_f1
        :pswitch_e5
        :pswitch_d2
        :pswitch_c6
        :pswitch_ba
        :pswitch_ae
        :pswitch_a2
        :pswitch_8f
        :pswitch_83
        :pswitch_74
        :pswitch_61
        :pswitch_4e
        :pswitch_42
        :pswitch_36
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
