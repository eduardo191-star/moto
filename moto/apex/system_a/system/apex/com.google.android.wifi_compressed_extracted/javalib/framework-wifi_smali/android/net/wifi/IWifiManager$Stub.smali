.class public abstract Landroid/net/wifi/IWifiManager$Stub;
.super Landroid/os/Binder;
.source "IWifiManager.java"

# interfaces
.implements Landroid/net/wifi/IWifiManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/IWifiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/IWifiManager$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.net.wifi.IWifiManager"

.field static final greylist-max-o TRANSACTION_acquireMulticastLock:I = 0x43

.field static final greylist-max-o TRANSACTION_acquireWifiLock:I = 0x3e

.field static final blacklist TRANSACTION_addCustomDhcpOptions:I = 0xb4

.field static final blacklist TRANSACTION_addLocalOnlyConnectionStatusListener:I = 0x89

.field static final blacklist TRANSACTION_addLocalOnlyDisconnectionStatusListener:I = 0x8b

.field static final blacklist TRANSACTION_addNetworkSuggestions:I = 0x78

.field static final blacklist TRANSACTION_addOnWifiUsabilityStatsListener:I = 0x72

.field static final greylist-max-o TRANSACTION_addOrUpdateNetwork:I = 0x10

.field static final blacklist TRANSACTION_addOrUpdateNetworkPrivileged:I = 0x11

.field static final greylist-max-o TRANSACTION_addOrUpdatePasspointConfiguration:I = 0x12

.field static final blacklist TRANSACTION_addQosPolicies:I = 0xb8

.field static final blacklist TRANSACTION_addRestrictAutoJoinToSubIdCallback:I = 0x9d

.field static final blacklist TRANSACTION_addSuggestionUserApprovalStatusListener:I = 0xa4

.field static final blacklist TRANSACTION_addWifiLowLatencyLockListener:I = 0xbf

.field static final blacklist TRANSACTION_addWifiNetworkStateChangedListener:I = 0x30

.field static final blacklist TRANSACTION_addWifiStateChangedListener:I = 0x2c

.field static final blacklist TRANSACTION_addWifiVerboseLoggingStatusChangedListener:I = 0x70

.field static final blacklist TRANSACTION_allowAutojoin:I = 0x1e

.field static final blacklist TRANSACTION_allowAutojoinGlobal:I = 0x1c

.field static final blacklist TRANSACTION_allowAutojoinPasspoint:I = 0x1f

.field static final blacklist TRANSACTION_calculateSignalLevel:I = 0x8d

.field static final blacklist TRANSACTION_clearExternalPnoScanRequest:I = 0x93

.field static final blacklist TRANSACTION_clearOverrideCountryCode:I = 0x34

.field static final blacklist TRANSACTION_clearWifiConnectedNetworkScorer:I = 0x90

.field static final blacklist TRANSACTION_connect:I = 0x82

.field static final greylist-max-o TRANSACTION_disableEphemeralNetwork:I = 0x65

.field static final blacklist TRANSACTION_disableMscs:I = 0xc7

.field static final greylist-max-o TRANSACTION_disableNetwork:I = 0x1b

.field static final blacklist TRANSACTION_disallowCurrentSuggestedNetwork:I = 0xd8

.field static final greylist-max-o TRANSACTION_disconnect:I = 0x26

.field static final blacklist TRANSACTION_enableMscs:I = 0xc6

.field static final greylist-max-o TRANSACTION_enableNetwork:I = 0x1a

.field static final greylist-max-o TRANSACTION_enableTdls:I = 0x5b

.field static final greylist-max-o TRANSACTION_enableTdlsWithMacAddress:I = 0x5d

.field static final blacklist TRANSACTION_enableTdlsWithRemoteIpAddress:I = 0x5c

.field static final blacklist TRANSACTION_enableTdlsWithRemoteMacAddress:I = 0x5e

.field static final greylist-max-o TRANSACTION_enableVerboseLogging:I = 0x63

.field static final greylist-max-o TRANSACTION_factoryReset:I = 0x66

.field static final blacklist TRANSACTION_flushPasspointAnqpCache:I = 0xa9

.field static final blacklist TRANSACTION_forget:I = 0x84

.field static final blacklist TRANSACTION_getAllMatchingPasspointProfilesForScanResults:I = 0x98

.field static final blacklist TRANSACTION_getAutojoinDisallowedSecurityTypes:I = 0xd7

.field static final blacklist TRANSACTION_getBssidBlocklist:I = 0x25

.field static final blacklist TRANSACTION_getChannelData:I = 0x24

.field static final greylist-max-o TRANSACTION_getConfiguredNetworks:I = 0x9

.field static final greylist-max-o TRANSACTION_getConnectionInfo:I = 0x29

.field static final greylist-max-o TRANSACTION_getCountryCode:I = 0x32

.field static final greylist-max-o TRANSACTION_getCurrentNetwork:I = 0x67

.field static final greylist-max-o TRANSACTION_getCurrentNetworkWpsNfcConfigurationToken:I = 0x62

.field static final greylist-max-o TRANSACTION_getDhcpInfo:I = 0x3b

.field static final blacklist TRANSACTION_getFactoryMacAddresses:I = 0x7b

.field static final blacklist TRANSACTION_getLastCallerInfoForApi:I = 0x94

.field static final blacklist TRANSACTION_getLinkLayerStatsPollingInterval:I = 0xbc

.field static final greylist-max-o TRANSACTION_getMatchingOsuProviders:I = 0xe

.field static final blacklist TRANSACTION_getMatchingPasspointConfigsForOsuProviders:I = 0xf

.field static final blacklist TRANSACTION_getMatchingScanResults:I = 0x95

.field static final blacklist TRANSACTION_getMaxMloAssociationLinkCount:I = 0xc1

.field static final blacklist TRANSACTION_getMaxMloStrLinkCount:I = 0xc2

.field static final blacklist TRANSACTION_getMaxNumberOfChannelsPerRequest:I = 0xb7

.field static final blacklist TRANSACTION_getMaxSupportedConcurrentTdlsSessions:I = 0x60

.field static final blacklist TRANSACTION_getMloMode:I = 0xbe

.field static final blacklist TRANSACTION_getNetworkSelectionConfig:I = 0x4

.field static final blacklist TRANSACTION_getNetworkSuggestions:I = 0x7a

.field static final blacklist TRANSACTION_getNumberOfEnabledTdlsSessions:I = 0x61

.field static final blacklist TRANSACTION_getOemPrivilegedWifiAdminPackages:I = 0xb1

.field static final greylist-max-o TRANSACTION_getPasspointConfigurations:I = 0x14

.field static final blacklist TRANSACTION_getPerSsidRoamingModes:I = 0xcc

.field static final greylist-max-o TRANSACTION_getPrivilegedConfiguredNetworks:I = 0xa

.field static final blacklist TRANSACTION_getPrivilegedConnectedNetwork:I = 0xb

.field static final greylist-max-r TRANSACTION_getScanResults:I = 0x23

.field static final blacklist TRANSACTION_getSoftApConfiguration:I = 0x57

.field static final blacklist TRANSACTION_getSsidsAllowlist:I = 0xd

.field static final blacklist TRANSACTION_getStaConcurrencyForMultiInternetMode:I = 0xad

.field static final blacklist TRANSACTION_getStatsTwtSession:I = 0xcf

.field static final blacklist TRANSACTION_getSupportedInterfaceNames:I = 0xe1

.field static final blacklist TRANSACTION_getSupportedSimultaneousBandCombinations:I = 0xc3

.field static final blacklist TRANSACTION_getTwtCapabilities:I = 0xcd

.field static final blacklist TRANSACTION_getUsableChannels:I = 0xaa

.field static final greylist-max-o TRANSACTION_getVerboseLoggingLevel:I = 0x64

.field static final blacklist TRANSACTION_getWifiActivityEnergyInfoAsync:I = 0x2

.field static final greylist-max-o TRANSACTION_getWifiApConfiguration:I = 0x56

.field static final greylist-max-o TRANSACTION_getWifiApEnabledState:I = 0x55

.field static final blacklist TRANSACTION_getWifiConfigForMatchedNetworkSuggestionsSharedWithUser:I = 0x8e

.field static final blacklist TRANSACTION_getWifiConfigsForPasspointProfiles:I = 0x15

.field static final greylist-max-o TRANSACTION_getWifiEnabledState:I = 0x2b

.field static final greylist-max-o TRANSACTION_initializeMulticastFiltering:I = 0x41

.field static final blacklist TRANSACTION_is24GHzBandSupported:I = 0x36

.field static final blacklist TRANSACTION_is5GHzBandSupported:I = 0x37

.field static final blacklist TRANSACTION_is60GHzBandSupported:I = 0x39

.field static final blacklist TRANSACTION_is6GHzBandSupported:I = 0x38

.field static final blacklist TRANSACTION_isAutoWakeupEnabled:I = 0x9a

.field static final blacklist TRANSACTION_isCarrierNetworkOffloadEnabled:I = 0xa0

.field static final blacklist TRANSACTION_isDefaultCoexAlgorithmEnabled:I = 0x46

.field static final blacklist TRANSACTION_isFeatureSupported:I = 0x1

.field static final greylist-max-o TRANSACTION_isMulticastEnabled:I = 0x42

.field static final blacklist TRANSACTION_isOpenNetworkNotifierEnabled:I = 0xe0

.field static final blacklist TRANSACTION_isPnoSupported:I = 0xd5

.field static final greylist-max-o TRANSACTION_isScanAlwaysAvailable:I = 0x3d

.field static final blacklist TRANSACTION_isScanThrottleEnabled:I = 0x97

.field static final blacklist TRANSACTION_isTdlsOperationCurrentlyAvailable:I = 0x5f

.field static final blacklist TRANSACTION_isThirdPartyAppEnablingWifiConfirmationDialogEnabled:I = 0x6

.field static final blacklist TRANSACTION_isUsdPublisherSupported:I = 0xdc

.field static final blacklist TRANSACTION_isUsdSubscriberSupported:I = 0xdb

.field static final blacklist TRANSACTION_isWifiPasspointEnabled:I = 0xab

.field static final blacklist TRANSACTION_isWifiStandardSupported:I = 0x3a

.field static final greylist-max-o TRANSACTION_matchProviderWithCurrentNetwork:I = 0x17

.field static final blacklist TRANSACTION_notifyMinimumRequiredWifiSecurityLevelChanged:I = 0xaf

.field static final blacklist TRANSACTION_notifyWifiSsidPolicyChanged:I = 0xb0

.field static final blacklist TRANSACTION_queryAutojoinGlobal:I = 0x1d

.field static final blacklist TRANSACTION_queryD2dAllowedWhenInfraStaDisabled:I = 0xd2

.field static final blacklist TRANSACTION_queryLastConfiguredTetheredApPassphraseSinceBoot:I = 0x58

.field static final greylist-max-o TRANSACTION_queryPasspointIcon:I = 0x16

.field static final blacklist TRANSACTION_queryPrivilegedConfiguredNetworks:I = 0xdd

.field static final blacklist TRANSACTION_querySendDhcpHostnameRestriction:I = 0xc9

.field static final blacklist TRANSACTION_queryWepAllowed:I = 0xc5

.field static final greylist-max-o TRANSACTION_reassociate:I = 0x28

.field static final greylist-max-o TRANSACTION_reconnect:I = 0x27

.field static final blacklist TRANSACTION_refreshMacRandomization:I = 0xde

.field static final blacklist TRANSACTION_registerCoexCallback:I = 0x48

.field static final blacklist TRANSACTION_registerDriverCountryCodeChangedListener:I = 0x2e

.field static final blacklist TRANSACTION_registerLocalOnlyHotspotSoftApCallback:I = 0x51

.field static final blacklist TRANSACTION_registerNetworkRequestMatchCallback:I = 0x76

.field static final blacklist TRANSACTION_registerScanResultsCallback:I = 0x85

.field static final greylist-max-o TRANSACTION_registerSoftApCallback:I = 0x6e

.field static final blacklist TRANSACTION_registerSubsystemRestartCallback:I = 0xa1

.field static final blacklist TRANSACTION_registerSuggestionConnectionStatusListener:I = 0x87

.field static final blacklist TRANSACTION_registerTrafficStateCallback:I = 0x74

.field static final greylist-max-o TRANSACTION_releaseMulticastLock:I = 0x44

.field static final greylist-max-o TRANSACTION_releaseWifiLock:I = 0x40

.field static final blacklist TRANSACTION_removeAllQosPolicies:I = 0xba

.field static final blacklist TRANSACTION_removeAppState:I = 0xa7

.field static final blacklist TRANSACTION_removeCustomDhcpOptions:I = 0xb5

.field static final blacklist TRANSACTION_removeLocalOnlyConnectionStatusListener:I = 0x8a

.field static final blacklist TRANSACTION_removeLocalOnlyDisconnectionStatusListener:I = 0x8c

.field static final greylist-max-o TRANSACTION_removeNetwork:I = 0x18

.field static final blacklist TRANSACTION_removeNetworkSuggestions:I = 0x79

.field static final blacklist TRANSACTION_removeNonCallerConfiguredNetworks:I = 0x19

.field static final blacklist TRANSACTION_removeOnWifiUsabilityStatsListener:I = 0x73

.field static final greylist-max-o TRANSACTION_removePasspointConfiguration:I = 0x13

.field static final blacklist TRANSACTION_removePerSsidRoamingMode:I = 0xcb

.field static final blacklist TRANSACTION_removeQosPolicies:I = 0xb9

.field static final blacklist TRANSACTION_removeRestrictAutoJoinToSubIdCallback:I = 0x9e

.field static final blacklist TRANSACTION_removeSuggestionUserApprovalStatusListener:I = 0xa5

.field static final blacklist TRANSACTION_removeWifiLowLatencyLockListener:I = 0xc0

.field static final blacklist TRANSACTION_removeWifiNetworkStateChangedListener:I = 0x31

.field static final blacklist TRANSACTION_removeWifiStateChangedListener:I = 0x2d

.field static final blacklist TRANSACTION_removeWifiVerboseLoggingStatusChangedListener:I = 0x71

.field static final blacklist TRANSACTION_replyToP2pInvitationReceivedDialog:I = 0xb2

.field static final blacklist TRANSACTION_replyToSimpleDialog:I = 0xb3

.field static final blacklist TRANSACTION_reportCreateInterfaceImpact:I = 0xb6

.field static final blacklist TRANSACTION_restartWifiSubsystem:I = 0xa3

.field static final greylist-max-o TRANSACTION_restoreBackupData:I = 0x69

.field static final blacklist TRANSACTION_restoreSoftApBackupData:I = 0x6b

.field static final greylist-max-o TRANSACTION_restoreSupplicantBackupData:I = 0x6c

.field static final blacklist TRANSACTION_restoreWifiBackupData:I = 0xd4

.field static final greylist-max-o TRANSACTION_retrieveBackupData:I = 0x68

.field static final blacklist TRANSACTION_retrieveSoftApBackupData:I = 0x6a

.field static final blacklist TRANSACTION_retrieveWifiBackupData:I = 0xd3

.field static final blacklist TRANSACTION_save:I = 0x83

.field static final blacklist TRANSACTION_setAutoWakeupEnabled:I = 0x99

.field static final blacklist TRANSACTION_setAutojoinDisallowedSecurityTypes:I = 0xd6

.field static final blacklist TRANSACTION_setCarrierNetworkOffloadEnabled:I = 0x9f

.field static final blacklist TRANSACTION_setCoexUnsafeChannels:I = 0x47

.field static final blacklist TRANSACTION_setD2dAllowedWhenInfraStaDisabled:I = 0xd1

.field static final blacklist TRANSACTION_setDefaultCountryCode:I = 0x35

.field static final blacklist TRANSACTION_setDeviceMobilityState:I = 0x7c

.field static final blacklist TRANSACTION_setEmergencyScanRequestInProgress:I = 0xa6

.field static final blacklist TRANSACTION_setExternalPnoScanRequest:I = 0x91

.field static final blacklist TRANSACTION_setLinkLayerStatsPollingInterval:I = 0xbb

.field static final blacklist TRANSACTION_setMacRandomizationSettingPasspointEnabled:I = 0x20

.field static final blacklist TRANSACTION_setMloMode:I = 0xbd

.field static final blacklist TRANSACTION_setNetworkSelectionConfig:I = 0x3

.field static final blacklist TRANSACTION_setOneShotScreenOnConnectivityScanDelayMillis:I = 0x8

.field static final blacklist TRANSACTION_setOpenNetworkNotifierEnabled:I = 0xdf

.field static final blacklist TRANSACTION_setOverrideCountryCode:I = 0x33

.field static final blacklist TRANSACTION_setPasspointMeteredOverride:I = 0x21

.field static final blacklist TRANSACTION_setPerSsidRoamingMode:I = 0xca

.field static final blacklist TRANSACTION_setPnoScanEnabled:I = 0x92

.field static final blacklist TRANSACTION_setScanAlwaysAvailable:I = 0x3c

.field static final blacklist TRANSACTION_setScanThrottleEnabled:I = 0x96

.field static final blacklist TRANSACTION_setScreenOffScanSchedule:I = 0xda

.field static final blacklist TRANSACTION_setScreenOnScanSchedule:I = 0x7

.field static final blacklist TRANSACTION_setSendDhcpHostnameRestriction:I = 0xc8

.field static final blacklist TRANSACTION_setSoftApConfiguration:I = 0x5a

.field static final blacklist TRANSACTION_setSsidsAllowlist:I = 0xc

.field static final blacklist TRANSACTION_setStaConcurrencyForMultiInternetMode:I = 0xae

.field static final blacklist TRANSACTION_setThirdPartyAppEnablingWifiConfirmationDialogEnabled:I = 0x5

.field static final blacklist TRANSACTION_setWepAllowed:I = 0xc4

.field static final greylist-max-o TRANSACTION_setWifiApConfiguration:I = 0x59

.field static final blacklist TRANSACTION_setWifiConnectedNetworkScorer:I = 0x8f

.field static final greylist-max-o TRANSACTION_setWifiEnabled:I = 0x2a

.field static final blacklist TRANSACTION_setWifiPasspointEnabled:I = 0xac

.field static final blacklist TRANSACTION_setWifiScoringEnabled:I = 0xa8

.field static final blacklist TRANSACTION_setupTwtSession:I = 0xce

.field static final blacklist TRANSACTION_startDppAsConfiguratorInitiator:I = 0x7d

.field static final blacklist TRANSACTION_startDppAsEnrolleeInitiator:I = 0x7e

.field static final blacklist TRANSACTION_startDppAsEnrolleeResponder:I = 0x7f

.field static final greylist-max-o TRANSACTION_startLocalOnlyHotspot:I = 0x4f

.field static final blacklist TRANSACTION_startRestrictingAutoJoinToSubscriptionId:I = 0x9b

.field static final greylist-max-o TRANSACTION_startScan:I = 0x22

.field static final greylist-max-o TRANSACTION_startSoftAp:I = 0x4a

.field static final greylist-max-o TRANSACTION_startSubscriptionProvisioning:I = 0x6d

.field static final blacklist TRANSACTION_startTetheredHotspot:I = 0x4b

.field static final blacklist TRANSACTION_startTetheredHotspotRequest:I = 0x4c

.field static final greylist-max-o TRANSACTION_startWatchLocalOnlyHotspot:I = 0x53

.field static final blacklist TRANSACTION_stopDppSession:I = 0x80

.field static final greylist-max-o TRANSACTION_stopLocalOnlyHotspot:I = 0x50

.field static final blacklist TRANSACTION_stopRestrictingAutoJoinToSubscriptionId:I = 0x9c

.field static final greylist-max-o TRANSACTION_stopSoftAp:I = 0x4d

.field static final greylist-max-o TRANSACTION_stopWatchLocalOnlyHotspot:I = 0x54

.field static final blacklist TRANSACTION_storeCapturedData:I = 0xd9

.field static final blacklist TRANSACTION_teardownTwtSession:I = 0xd0

.field static final blacklist TRANSACTION_unregisterCoexCallback:I = 0x49

.field static final blacklist TRANSACTION_unregisterDriverCountryCodeChangedListener:I = 0x2f

.field static final blacklist TRANSACTION_unregisterLocalOnlyHotspotSoftApCallback:I = 0x52

.field static final blacklist TRANSACTION_unregisterNetworkRequestMatchCallback:I = 0x77

.field static final blacklist TRANSACTION_unregisterScanResultsCallback:I = 0x86

.field static final greylist-max-o TRANSACTION_unregisterSoftApCallback:I = 0x6f

.field static final blacklist TRANSACTION_unregisterSubsystemRestartCallback:I = 0xa2

.field static final blacklist TRANSACTION_unregisterSuggestionConnectionStatusListener:I = 0x88

.field static final blacklist TRANSACTION_unregisterTrafficStateCallback:I = 0x75

.field static final greylist-max-o TRANSACTION_updateInterfaceIpState:I = 0x45

.field static final greylist-max-o TRANSACTION_updateWifiLockWorkSource:I = 0x3f

.field static final blacklist TRANSACTION_updateWifiUsabilityScore:I = 0x81

.field static final blacklist TRANSACTION_validateSoftApConfiguration:I = 0x4e


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 784
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 785
    const-string v0, "android.net.wifi.IWifiManager"

    invoke-virtual {p0, p0, v0}, Landroid/net/wifi/IWifiManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 786
    return-void
.end method

.method public static greylist asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 793
    if-nez p0, :cond_4

    .line 794
    const/4 v0, 0x0

    return-object v0

    .line 796
    :cond_4
    const-string v0, "android.net.wifi.IWifiManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 797
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/net/wifi/IWifiManager;

    if-eqz v1, :cond_14

    .line 798
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/IWifiManager;

    return-object v1

    .line 800
    :cond_14
    new-instance v1, Landroid/net/wifi/IWifiManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/net/wifi/IWifiManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 809
    packed-switch p0, :pswitch_data_2a8

    .line 1713
    const/4 v0, 0x0

    return-object v0

    .line 1709
    :pswitch_5
    const-string v0, "getSupportedInterfaceNames"

    return-object v0

    .line 1705
    :pswitch_8
    const-string v0, "isOpenNetworkNotifierEnabled"

    return-object v0

    .line 1701
    :pswitch_b
    const-string v0, "setOpenNetworkNotifierEnabled"

    return-object v0

    .line 1697
    :pswitch_e
    const-string v0, "refreshMacRandomization"

    return-object v0

    .line 1693
    :pswitch_11
    const-string v0, "queryPrivilegedConfiguredNetworks"

    return-object v0

    .line 1689
    :pswitch_14
    const-string v0, "isUsdPublisherSupported"

    return-object v0

    .line 1685
    :pswitch_17
    const-string v0, "isUsdSubscriberSupported"

    return-object v0

    .line 1681
    :pswitch_1a
    const-string v0, "setScreenOffScanSchedule"

    return-object v0

    .line 1677
    :pswitch_1d
    const-string v0, "storeCapturedData"

    return-object v0

    .line 1673
    :pswitch_20
    const-string v0, "disallowCurrentSuggestedNetwork"

    return-object v0

    .line 1669
    :pswitch_23
    const-string v0, "getAutojoinDisallowedSecurityTypes"

    return-object v0

    .line 1665
    :pswitch_26
    const-string v0, "setAutojoinDisallowedSecurityTypes"

    return-object v0

    .line 1661
    :pswitch_29
    const-string v0, "isPnoSupported"

    return-object v0

    .line 1657
    :pswitch_2c
    const-string v0, "restoreWifiBackupData"

    return-object v0

    .line 1653
    :pswitch_2f
    const-string v0, "retrieveWifiBackupData"

    return-object v0

    .line 1649
    :pswitch_32
    const-string v0, "queryD2dAllowedWhenInfraStaDisabled"

    return-object v0

    .line 1645
    :pswitch_35
    const-string v0, "setD2dAllowedWhenInfraStaDisabled"

    return-object v0

    .line 1641
    :pswitch_38
    const-string v0, "teardownTwtSession"

    return-object v0

    .line 1637
    :pswitch_3b
    const-string v0, "getStatsTwtSession"

    return-object v0

    .line 1633
    :pswitch_3e
    const-string v0, "setupTwtSession"

    return-object v0

    .line 1629
    :pswitch_41
    const-string v0, "getTwtCapabilities"

    return-object v0

    .line 1625
    :pswitch_44
    const-string v0, "getPerSsidRoamingModes"

    return-object v0

    .line 1621
    :pswitch_47
    const-string v0, "removePerSsidRoamingMode"

    return-object v0

    .line 1617
    :pswitch_4a
    const-string v0, "setPerSsidRoamingMode"

    return-object v0

    .line 1613
    :pswitch_4d
    const-string v0, "querySendDhcpHostnameRestriction"

    return-object v0

    .line 1609
    :pswitch_50
    const-string v0, "setSendDhcpHostnameRestriction"

    return-object v0

    .line 1605
    :pswitch_53
    const-string v0, "disableMscs"

    return-object v0

    .line 1601
    :pswitch_56
    const-string v0, "enableMscs"

    return-object v0

    .line 1597
    :pswitch_59
    const-string v0, "queryWepAllowed"

    return-object v0

    .line 1593
    :pswitch_5c
    const-string v0, "setWepAllowed"

    return-object v0

    .line 1589
    :pswitch_5f
    const-string v0, "getSupportedSimultaneousBandCombinations"

    return-object v0

    .line 1585
    :pswitch_62
    const-string v0, "getMaxMloStrLinkCount"

    return-object v0

    .line 1581
    :pswitch_65
    const-string v0, "getMaxMloAssociationLinkCount"

    return-object v0

    .line 1577
    :pswitch_68
    const-string v0, "removeWifiLowLatencyLockListener"

    return-object v0

    .line 1573
    :pswitch_6b
    const-string v0, "addWifiLowLatencyLockListener"

    return-object v0

    .line 1569
    :pswitch_6e
    const-string v0, "getMloMode"

    return-object v0

    .line 1565
    :pswitch_71
    const-string v0, "setMloMode"

    return-object v0

    .line 1561
    :pswitch_74
    const-string v0, "getLinkLayerStatsPollingInterval"

    return-object v0

    .line 1557
    :pswitch_77
    const-string v0, "setLinkLayerStatsPollingInterval"

    return-object v0

    .line 1553
    :pswitch_7a
    const-string v0, "removeAllQosPolicies"

    return-object v0

    .line 1549
    :pswitch_7d
    const-string v0, "removeQosPolicies"

    return-object v0

    .line 1545
    :pswitch_80
    const-string v0, "addQosPolicies"

    return-object v0

    .line 1541
    :pswitch_83
    const-string v0, "getMaxNumberOfChannelsPerRequest"

    return-object v0

    .line 1537
    :pswitch_86
    const-string v0, "reportCreateInterfaceImpact"

    return-object v0

    .line 1533
    :pswitch_89
    const-string v0, "removeCustomDhcpOptions"

    return-object v0

    .line 1529
    :pswitch_8c
    const-string v0, "addCustomDhcpOptions"

    return-object v0

    .line 1525
    :pswitch_8f
    const-string v0, "replyToSimpleDialog"

    return-object v0

    .line 1521
    :pswitch_92
    const-string v0, "replyToP2pInvitationReceivedDialog"

    return-object v0

    .line 1517
    :pswitch_95
    const-string v0, "getOemPrivilegedWifiAdminPackages"

    return-object v0

    .line 1513
    :pswitch_98
    const-string v0, "notifyWifiSsidPolicyChanged"

    return-object v0

    .line 1509
    :pswitch_9b
    const-string v0, "notifyMinimumRequiredWifiSecurityLevelChanged"

    return-object v0

    .line 1505
    :pswitch_9e
    const-string v0, "setStaConcurrencyForMultiInternetMode"

    return-object v0

    .line 1501
    :pswitch_a1
    const-string v0, "getStaConcurrencyForMultiInternetMode"

    return-object v0

    .line 1497
    :pswitch_a4
    const-string v0, "setWifiPasspointEnabled"

    return-object v0

    .line 1493
    :pswitch_a7
    const-string v0, "isWifiPasspointEnabled"

    return-object v0

    .line 1489
    :pswitch_aa
    const-string v0, "getUsableChannels"

    return-object v0

    .line 1485
    :pswitch_ad
    const-string v0, "flushPasspointAnqpCache"

    return-object v0

    .line 1481
    :pswitch_b0
    const-string v0, "setWifiScoringEnabled"

    return-object v0

    .line 1477
    :pswitch_b3
    const-string v0, "removeAppState"

    return-object v0

    .line 1473
    :pswitch_b6
    const-string v0, "setEmergencyScanRequestInProgress"

    return-object v0

    .line 1469
    :pswitch_b9
    const-string v0, "removeSuggestionUserApprovalStatusListener"

    return-object v0

    .line 1465
    :pswitch_bc
    const-string v0, "addSuggestionUserApprovalStatusListener"

    return-object v0

    .line 1461
    :pswitch_bf
    const-string v0, "restartWifiSubsystem"

    return-object v0

    .line 1457
    :pswitch_c2
    const-string v0, "unregisterSubsystemRestartCallback"

    return-object v0

    .line 1453
    :pswitch_c5
    const-string v0, "registerSubsystemRestartCallback"

    return-object v0

    .line 1449
    :pswitch_c8
    const-string v0, "isCarrierNetworkOffloadEnabled"

    return-object v0

    .line 1445
    :pswitch_cb
    const-string v0, "setCarrierNetworkOffloadEnabled"

    return-object v0

    .line 1441
    :pswitch_ce
    const-string v0, "removeRestrictAutoJoinToSubIdCallback"

    return-object v0

    .line 1437
    :pswitch_d1
    const-string v0, "addRestrictAutoJoinToSubIdCallback"

    return-object v0

    .line 1433
    :pswitch_d4
    const-string v0, "stopRestrictingAutoJoinToSubscriptionId"

    return-object v0

    .line 1429
    :pswitch_d7
    const-string v0, "startRestrictingAutoJoinToSubscriptionId"

    return-object v0

    .line 1425
    :pswitch_da
    const-string v0, "isAutoWakeupEnabled"

    return-object v0

    .line 1421
    :pswitch_dd
    const-string v0, "setAutoWakeupEnabled"

    return-object v0

    .line 1417
    :pswitch_e0
    const-string v0, "getAllMatchingPasspointProfilesForScanResults"

    return-object v0

    .line 1413
    :pswitch_e3
    const-string v0, "isScanThrottleEnabled"

    return-object v0

    .line 1409
    :pswitch_e6
    const-string v0, "setScanThrottleEnabled"

    return-object v0

    .line 1405
    :pswitch_e9
    const-string v0, "getMatchingScanResults"

    return-object v0

    .line 1401
    :pswitch_ec
    const-string v0, "getLastCallerInfoForApi"

    return-object v0

    .line 1397
    :pswitch_ef
    const-string v0, "clearExternalPnoScanRequest"

    return-object v0

    .line 1393
    :pswitch_f2
    const-string v0, "setPnoScanEnabled"

    return-object v0

    .line 1389
    :pswitch_f5
    const-string v0, "setExternalPnoScanRequest"

    return-object v0

    .line 1385
    :pswitch_f8
    const-string v0, "clearWifiConnectedNetworkScorer"

    return-object v0

    .line 1381
    :pswitch_fb
    const-string v0, "setWifiConnectedNetworkScorer"

    return-object v0

    .line 1377
    :pswitch_fe
    const-string v0, "getWifiConfigForMatchedNetworkSuggestionsSharedWithUser"

    return-object v0

    .line 1373
    :pswitch_101
    const-string v0, "calculateSignalLevel"

    return-object v0

    .line 1369
    :pswitch_104
    const-string v0, "removeLocalOnlyDisconnectionStatusListener"

    return-object v0

    .line 1365
    :pswitch_107
    const-string v0, "addLocalOnlyDisconnectionStatusListener"

    return-object v0

    .line 1361
    :pswitch_10a
    const-string v0, "removeLocalOnlyConnectionStatusListener"

    return-object v0

    .line 1357
    :pswitch_10d
    const-string v0, "addLocalOnlyConnectionStatusListener"

    return-object v0

    .line 1353
    :pswitch_110
    const-string v0, "unregisterSuggestionConnectionStatusListener"

    return-object v0

    .line 1349
    :pswitch_113
    const-string v0, "registerSuggestionConnectionStatusListener"

    return-object v0

    .line 1345
    :pswitch_116
    const-string v0, "unregisterScanResultsCallback"

    return-object v0

    .line 1341
    :pswitch_119
    const-string v0, "registerScanResultsCallback"

    return-object v0

    .line 1337
    :pswitch_11c
    const-string v0, "forget"

    return-object v0

    .line 1333
    :pswitch_11f
    const-string v0, "save"

    return-object v0

    .line 1329
    :pswitch_122
    const-string v0, "connect"

    return-object v0

    .line 1325
    :pswitch_125
    const-string v0, "updateWifiUsabilityScore"

    return-object v0

    .line 1321
    :pswitch_128
    const-string v0, "stopDppSession"

    return-object v0

    .line 1317
    :pswitch_12b
    const-string v0, "startDppAsEnrolleeResponder"

    return-object v0

    .line 1313
    :pswitch_12e
    const-string v0, "startDppAsEnrolleeInitiator"

    return-object v0

    .line 1309
    :pswitch_131
    const-string v0, "startDppAsConfiguratorInitiator"

    return-object v0

    .line 1305
    :pswitch_134
    const-string v0, "setDeviceMobilityState"

    return-object v0

    .line 1301
    :pswitch_137
    const-string v0, "getFactoryMacAddresses"

    return-object v0

    .line 1297
    :pswitch_13a
    const-string v0, "getNetworkSuggestions"

    return-object v0

    .line 1293
    :pswitch_13d
    const-string v0, "removeNetworkSuggestions"

    return-object v0

    .line 1289
    :pswitch_140
    const-string v0, "addNetworkSuggestions"

    return-object v0

    .line 1285
    :pswitch_143
    const-string v0, "unregisterNetworkRequestMatchCallback"

    return-object v0

    .line 1281
    :pswitch_146
    const-string v0, "registerNetworkRequestMatchCallback"

    return-object v0

    .line 1277
    :pswitch_149
    const-string v0, "unregisterTrafficStateCallback"

    return-object v0

    .line 1273
    :pswitch_14c
    const-string v0, "registerTrafficStateCallback"

    return-object v0

    .line 1269
    :pswitch_14f
    const-string v0, "removeOnWifiUsabilityStatsListener"

    return-object v0

    .line 1265
    :pswitch_152
    const-string v0, "addOnWifiUsabilityStatsListener"

    return-object v0

    .line 1261
    :pswitch_155
    const-string v0, "removeWifiVerboseLoggingStatusChangedListener"

    return-object v0

    .line 1257
    :pswitch_158
    const-string v0, "addWifiVerboseLoggingStatusChangedListener"

    return-object v0

    .line 1253
    :pswitch_15b
    const-string v0, "unregisterSoftApCallback"

    return-object v0

    .line 1249
    :pswitch_15e
    const-string v0, "registerSoftApCallback"

    return-object v0

    .line 1245
    :pswitch_161
    const-string v0, "startSubscriptionProvisioning"

    return-object v0

    .line 1241
    :pswitch_164
    const-string v0, "restoreSupplicantBackupData"

    return-object v0

    .line 1237
    :pswitch_167
    const-string v0, "restoreSoftApBackupData"

    return-object v0

    .line 1233
    :pswitch_16a
    const-string v0, "retrieveSoftApBackupData"

    return-object v0

    .line 1229
    :pswitch_16d
    const-string v0, "restoreBackupData"

    return-object v0

    .line 1225
    :pswitch_170
    const-string v0, "retrieveBackupData"

    return-object v0

    .line 1221
    :pswitch_173
    const-string v0, "getCurrentNetwork"

    return-object v0

    .line 1217
    :pswitch_176
    const-string v0, "factoryReset"

    return-object v0

    .line 1213
    :pswitch_179
    const-string v0, "disableEphemeralNetwork"

    return-object v0

    .line 1209
    :pswitch_17c
    const-string v0, "getVerboseLoggingLevel"

    return-object v0

    .line 1205
    :pswitch_17f
    const-string v0, "enableVerboseLogging"

    return-object v0

    .line 1201
    :pswitch_182
    const-string v0, "getCurrentNetworkWpsNfcConfigurationToken"

    return-object v0

    .line 1197
    :pswitch_185
    const-string v0, "getNumberOfEnabledTdlsSessions"

    return-object v0

    .line 1193
    :pswitch_188
    const-string v0, "getMaxSupportedConcurrentTdlsSessions"

    return-object v0

    .line 1189
    :pswitch_18b
    const-string v0, "isTdlsOperationCurrentlyAvailable"

    return-object v0

    .line 1185
    :pswitch_18e
    const-string v0, "enableTdlsWithRemoteMacAddress"

    return-object v0

    .line 1181
    :pswitch_191
    const-string v0, "enableTdlsWithMacAddress"

    return-object v0

    .line 1177
    :pswitch_194
    const-string v0, "enableTdlsWithRemoteIpAddress"

    return-object v0

    .line 1173
    :pswitch_197
    const-string v0, "enableTdls"

    return-object v0

    .line 1169
    :pswitch_19a
    const-string v0, "setSoftApConfiguration"

    return-object v0

    .line 1165
    :pswitch_19d
    const-string v0, "setWifiApConfiguration"

    return-object v0

    .line 1161
    :pswitch_1a0
    const-string v0, "queryLastConfiguredTetheredApPassphraseSinceBoot"

    return-object v0

    .line 1157
    :pswitch_1a3
    const-string v0, "getSoftApConfiguration"

    return-object v0

    .line 1153
    :pswitch_1a6
    const-string v0, "getWifiApConfiguration"

    return-object v0

    .line 1149
    :pswitch_1a9
    const-string v0, "getWifiApEnabledState"

    return-object v0

    .line 1145
    :pswitch_1ac
    const-string v0, "stopWatchLocalOnlyHotspot"

    return-object v0

    .line 1141
    :pswitch_1af
    const-string v0, "startWatchLocalOnlyHotspot"

    return-object v0

    .line 1137
    :pswitch_1b2
    const-string v0, "unregisterLocalOnlyHotspotSoftApCallback"

    return-object v0

    .line 1133
    :pswitch_1b5
    const-string v0, "registerLocalOnlyHotspotSoftApCallback"

    return-object v0

    .line 1129
    :pswitch_1b8
    const-string v0, "stopLocalOnlyHotspot"

    return-object v0

    .line 1125
    :pswitch_1bb
    const-string v0, "startLocalOnlyHotspot"

    return-object v0

    .line 1121
    :pswitch_1be
    const-string v0, "validateSoftApConfiguration"

    return-object v0

    .line 1117
    :pswitch_1c1
    const-string v0, "stopSoftAp"

    return-object v0

    .line 1113
    :pswitch_1c4
    const-string v0, "startTetheredHotspotRequest"

    return-object v0

    .line 1109
    :pswitch_1c7
    const-string v0, "startTetheredHotspot"

    return-object v0

    .line 1105
    :pswitch_1ca
    const-string v0, "startSoftAp"

    return-object v0

    .line 1101
    :pswitch_1cd
    const-string v0, "unregisterCoexCallback"

    return-object v0

    .line 1097
    :pswitch_1d0
    const-string v0, "registerCoexCallback"

    return-object v0

    .line 1093
    :pswitch_1d3
    const-string v0, "setCoexUnsafeChannels"

    return-object v0

    .line 1089
    :pswitch_1d6
    const-string v0, "isDefaultCoexAlgorithmEnabled"

    return-object v0

    .line 1085
    :pswitch_1d9
    const-string v0, "updateInterfaceIpState"

    return-object v0

    .line 1081
    :pswitch_1dc
    const-string v0, "releaseMulticastLock"

    return-object v0

    .line 1077
    :pswitch_1df
    const-string v0, "acquireMulticastLock"

    return-object v0

    .line 1073
    :pswitch_1e2
    const-string v0, "isMulticastEnabled"

    return-object v0

    .line 1069
    :pswitch_1e5
    const-string v0, "initializeMulticastFiltering"

    return-object v0

    .line 1065
    :pswitch_1e8
    const-string v0, "releaseWifiLock"

    return-object v0

    .line 1061
    :pswitch_1eb
    const-string v0, "updateWifiLockWorkSource"

    return-object v0

    .line 1057
    :pswitch_1ee
    const-string v0, "acquireWifiLock"

    return-object v0

    .line 1053
    :pswitch_1f1
    const-string v0, "isScanAlwaysAvailable"

    return-object v0

    .line 1049
    :pswitch_1f4
    const-string v0, "setScanAlwaysAvailable"

    return-object v0

    .line 1045
    :pswitch_1f7
    const-string v0, "getDhcpInfo"

    return-object v0

    .line 1041
    :pswitch_1fa
    const-string v0, "isWifiStandardSupported"

    return-object v0

    .line 1037
    :pswitch_1fd
    const-string v0, "is60GHzBandSupported"

    return-object v0

    .line 1033
    :pswitch_200
    const-string v0, "is6GHzBandSupported"

    return-object v0

    .line 1029
    :pswitch_203
    const-string v0, "is5GHzBandSupported"

    return-object v0

    .line 1025
    :pswitch_206
    const-string v0, "is24GHzBandSupported"

    return-object v0

    .line 1021
    :pswitch_209
    const-string v0, "setDefaultCountryCode"

    return-object v0

    .line 1017
    :pswitch_20c
    const-string v0, "clearOverrideCountryCode"

    return-object v0

    .line 1013
    :pswitch_20f
    const-string v0, "setOverrideCountryCode"

    return-object v0

    .line 1009
    :pswitch_212
    const-string v0, "getCountryCode"

    return-object v0

    .line 1005
    :pswitch_215
    const-string v0, "removeWifiNetworkStateChangedListener"

    return-object v0

    .line 1001
    :pswitch_218
    const-string v0, "addWifiNetworkStateChangedListener"

    return-object v0

    .line 997
    :pswitch_21b
    const-string v0, "unregisterDriverCountryCodeChangedListener"

    return-object v0

    .line 993
    :pswitch_21e
    const-string v0, "registerDriverCountryCodeChangedListener"

    return-object v0

    .line 989
    :pswitch_221
    const-string v0, "removeWifiStateChangedListener"

    return-object v0

    .line 985
    :pswitch_224
    const-string v0, "addWifiStateChangedListener"

    return-object v0

    .line 981
    :pswitch_227
    const-string v0, "getWifiEnabledState"

    return-object v0

    .line 977
    :pswitch_22a
    const-string v0, "setWifiEnabled"

    return-object v0

    .line 973
    :pswitch_22d
    const-string v0, "getConnectionInfo"

    return-object v0

    .line 969
    :pswitch_230
    const-string v0, "reassociate"

    return-object v0

    .line 965
    :pswitch_233
    const-string v0, "reconnect"

    return-object v0

    .line 961
    :pswitch_236
    const-string v0, "disconnect"

    return-object v0

    .line 957
    :pswitch_239
    const-string v0, "getBssidBlocklist"

    return-object v0

    .line 953
    :pswitch_23c
    const-string v0, "getChannelData"

    return-object v0

    .line 949
    :pswitch_23f
    const-string v0, "getScanResults"

    return-object v0

    .line 945
    :pswitch_242
    const-string v0, "startScan"

    return-object v0

    .line 941
    :pswitch_245
    const-string v0, "setPasspointMeteredOverride"

    return-object v0

    .line 937
    :pswitch_248
    const-string v0, "setMacRandomizationSettingPasspointEnabled"

    return-object v0

    .line 933
    :pswitch_24b
    const-string v0, "allowAutojoinPasspoint"

    return-object v0

    .line 929
    :pswitch_24e
    const-string v0, "allowAutojoin"

    return-object v0

    .line 925
    :pswitch_251
    const-string v0, "queryAutojoinGlobal"

    return-object v0

    .line 921
    :pswitch_254
    const-string v0, "allowAutojoinGlobal"

    return-object v0

    .line 917
    :pswitch_257
    const-string v0, "disableNetwork"

    return-object v0

    .line 913
    :pswitch_25a
    const-string v0, "enableNetwork"

    return-object v0

    .line 909
    :pswitch_25d
    const-string v0, "removeNonCallerConfiguredNetworks"

    return-object v0

    .line 905
    :pswitch_260
    const-string v0, "removeNetwork"

    return-object v0

    .line 901
    :pswitch_263
    const-string v0, "matchProviderWithCurrentNetwork"

    return-object v0

    .line 897
    :pswitch_266
    const-string v0, "queryPasspointIcon"

    return-object v0

    .line 893
    :pswitch_269
    const-string v0, "getWifiConfigsForPasspointProfiles"

    return-object v0

    .line 889
    :pswitch_26c
    const-string v0, "getPasspointConfigurations"

    return-object v0

    .line 885
    :pswitch_26f
    const-string v0, "removePasspointConfiguration"

    return-object v0

    .line 881
    :pswitch_272
    const-string v0, "addOrUpdatePasspointConfiguration"

    return-object v0

    .line 877
    :pswitch_275
    const-string v0, "addOrUpdateNetworkPrivileged"

    return-object v0

    .line 873
    :pswitch_278
    const-string v0, "addOrUpdateNetwork"

    return-object v0

    .line 869
    :pswitch_27b
    const-string v0, "getMatchingPasspointConfigsForOsuProviders"

    return-object v0

    .line 865
    :pswitch_27e
    const-string v0, "getMatchingOsuProviders"

    return-object v0

    .line 861
    :pswitch_281
    const-string v0, "getSsidsAllowlist"

    return-object v0

    .line 857
    :pswitch_284
    const-string v0, "setSsidsAllowlist"

    return-object v0

    .line 853
    :pswitch_287
    const-string v0, "getPrivilegedConnectedNetwork"

    return-object v0

    .line 849
    :pswitch_28a
    const-string v0, "getPrivilegedConfiguredNetworks"

    return-object v0

    .line 845
    :pswitch_28d
    const-string v0, "getConfiguredNetworks"

    return-object v0

    .line 841
    :pswitch_290
    const-string v0, "setOneShotScreenOnConnectivityScanDelayMillis"

    return-object v0

    .line 837
    :pswitch_293
    const-string v0, "setScreenOnScanSchedule"

    return-object v0

    .line 833
    :pswitch_296
    const-string v0, "isThirdPartyAppEnablingWifiConfirmationDialogEnabled"

    return-object v0

    .line 829
    :pswitch_299
    const-string v0, "setThirdPartyAppEnablingWifiConfirmationDialogEnabled"

    return-object v0

    .line 825
    :pswitch_29c
    const-string v0, "getNetworkSelectionConfig"

    return-object v0

    .line 821
    :pswitch_29f
    const-string v0, "setNetworkSelectionConfig"

    return-object v0

    .line 817
    :pswitch_2a2
    const-string v0, "getWifiActivityEnergyInfoAsync"

    return-object v0

    .line 813
    :pswitch_2a5
    const-string v0, "isFeatureSupported"

    return-object v0

    :pswitch_data_2a8
    .packed-switch 0x1
        :pswitch_2a5
        :pswitch_2a2
        :pswitch_29f
        :pswitch_29c
        :pswitch_299
        :pswitch_296
        :pswitch_293
        :pswitch_290
        :pswitch_28d
        :pswitch_28a
        :pswitch_287
        :pswitch_284
        :pswitch_281
        :pswitch_27e
        :pswitch_27b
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

    .line 804
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 7840
    const/16 v0, 0xe0

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 1720
    invoke-static {p1}, Landroid/net/wifi/IWifiManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 16
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1724
    move-object v8, p3

    const-string v9, "android.net.wifi.IWifiManager"

    .line 1725
    .local v9, "descriptor":Ljava/lang/String;
    const/4 v10, 0x1

    if-lt p1, v10, :cond_e

    const v1, 0xffffff

    if-gt p1, v1, :cond_e

    .line 1726
    invoke-virtual {p2, v9}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 1728
    :cond_e
    const v1, 0x5f4e5446

    if-ne p1, v1, :cond_17

    .line 1729
    invoke-virtual {p3, v9}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1730
    return v10

    .line 1732
    :cond_17
    packed-switch p1, :pswitch_data_1002

    .line 3863
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 3856
    :pswitch_1f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IListListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IListListener;

    move-result-object v1

    .line 3857
    .local v1, "_arg0":Landroid/net/wifi/IListListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getSupportedInterfaceNames(Landroid/net/wifi/IListListener;)V

    .line 3858
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3859
    goto/16 :goto_1001

    .line 3848
    .end local v1    # "_arg0":Landroid/net/wifi/IListListener;
    :pswitch_2f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v1

    .line 3849
    .local v1, "_arg0":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->isOpenNetworkNotifierEnabled(Landroid/net/wifi/IBooleanListener;)V

    .line 3850
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3851
    goto/16 :goto_1001

    .line 3840
    .end local v1    # "_arg0":Landroid/net/wifi/IBooleanListener;
    :pswitch_3f
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3841
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setOpenNetworkNotifierEnabled(Z)V

    .line 3842
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3843
    goto/16 :goto_1001

    .line 3832
    .end local v1    # "_arg0":Z
    :pswitch_4b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3833
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->refreshMacRandomization(I)V

    .line 3834
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3835
    goto/16 :goto_1001

    .line 3822
    .end local v1    # "_arg0":I
    :pswitch_57
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IPrivilegedConfiguredNetworksListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IPrivilegedConfiguredNetworksListener;

    move-result-object v1

    .line 3824
    .local v1, "_arg0":Landroid/net/wifi/IPrivilegedConfiguredNetworksListener;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3825
    .local v2, "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->queryPrivilegedConfiguredNetworks(Landroid/net/wifi/IPrivilegedConfiguredNetworksListener;Landroid/os/Bundle;)V

    .line 3826
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3827
    goto/16 :goto_1001

    .line 3814
    .end local v1    # "_arg0":Landroid/net/wifi/IPrivilegedConfiguredNetworksListener;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_6f
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isUsdPublisherSupported()Z

    move-result v1

    .line 3815
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3816
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3817
    goto/16 :goto_1001

    .line 3807
    .end local v1    # "_result":Z
    :pswitch_7b
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isUsdSubscriberSupported()Z

    move-result v1

    .line 3808
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3809
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3810
    goto/16 :goto_1001

    .line 3794
    .end local v1    # "_result":Z
    :pswitch_87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3796
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3798
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 3800
    .local v3, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 3801
    .local v4, "_arg3":I
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager$Stub;->setScreenOffScanSchedule(IIII)V

    .line 3802
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3803
    goto/16 :goto_1001

    .line 3778
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    :pswitch_9f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3780
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 3782
    .local v2, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 3784
    .local v3, "_arg2":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    .line 3786
    .local v5, "_arg3":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v7

    invoke-static {v7}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v7

    .line 3787
    .local v7, "_arg4":Landroid/net/wifi/IIntegerListener;
    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/net/wifi/IWifiManager$Stub;->storeCapturedData(IZJJLandroid/net/wifi/IIntegerListener;)V

    .line 3788
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3789
    goto/16 :goto_1001

    .line 3768
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":J
    .end local v5    # "_arg3":J
    .end local v7    # "_arg4":Landroid/net/wifi/IIntegerListener;
    :pswitch_c0
    sget-object v1, Landroid/net/wifi/BlockingOption;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/BlockingOption;

    .line 3770
    .local v1, "_arg0":Landroid/net/wifi/BlockingOption;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3771
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->disallowCurrentSuggestedNetwork(Landroid/net/wifi/BlockingOption;Ljava/lang/String;)V

    .line 3772
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3773
    goto/16 :goto_1001

    .line 3758
    .end local v1    # "_arg0":Landroid/net/wifi/BlockingOption;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_d4
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v1

    .line 3760
    .local v1, "_arg0":Landroid/net/wifi/IIntegerListener;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3761
    .local v2, "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getAutojoinDisallowedSecurityTypes(Landroid/net/wifi/IIntegerListener;Landroid/os/Bundle;)V

    .line 3762
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3763
    goto/16 :goto_1001

    .line 3748
    .end local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_ec
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3750
    .local v1, "_arg0":I
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3751
    .restart local v2    # "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setAutojoinDisallowedSecurityTypes(ILandroid/os/Bundle;)V

    .line 3752
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3753
    goto/16 :goto_1001

    .line 3740
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_100
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isPnoSupported()Z

    move-result v1

    .line 3741
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3742
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3743
    goto/16 :goto_1001

    .line 3733
    .end local v1    # "_result":Z
    :pswitch_10c
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 3734
    .local v1, "_arg0":[B
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->restoreWifiBackupData([B)V

    .line 3735
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3736
    goto/16 :goto_1001

    .line 3725
    .end local v1    # "_arg0":[B
    :pswitch_118
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IByteArrayListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IByteArrayListener;

    move-result-object v1

    .line 3726
    .local v1, "_arg0":Landroid/net/wifi/IByteArrayListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->retrieveWifiBackupData(Landroid/net/wifi/IByteArrayListener;)V

    .line 3727
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3728
    goto/16 :goto_1001

    .line 3717
    .end local v1    # "_arg0":Landroid/net/wifi/IByteArrayListener;
    :pswitch_128
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v1

    .line 3718
    .local v1, "_arg0":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->queryD2dAllowedWhenInfraStaDisabled(Landroid/net/wifi/IBooleanListener;)V

    .line 3719
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3720
    goto/16 :goto_1001

    .line 3709
    .end local v1    # "_arg0":Landroid/net/wifi/IBooleanListener;
    :pswitch_138
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3710
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setD2dAllowedWhenInfraStaDisabled(Z)V

    .line 3711
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3712
    goto/16 :goto_1001

    .line 3699
    .end local v1    # "_arg0":Z
    :pswitch_144
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3701
    .local v1, "_arg0":I
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3702
    .restart local v2    # "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->teardownTwtSession(ILandroid/os/Bundle;)V

    .line 3703
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3704
    goto/16 :goto_1001

    .line 3687
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_158
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3689
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/ITwtStatsListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ITwtStatsListener;

    move-result-object v2

    .line 3691
    .local v2, "_arg1":Landroid/net/wifi/ITwtStatsListener;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 3692
    .local v3, "_arg2":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->getStatsTwtSession(ILandroid/net/wifi/ITwtStatsListener;Landroid/os/Bundle;)V

    .line 3693
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3694
    goto/16 :goto_1001

    .line 3675
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/net/wifi/ITwtStatsListener;
    .end local v3    # "_arg2":Landroid/os/Bundle;
    :pswitch_174
    sget-object v1, Landroid/net/wifi/twt/TwtRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/twt/TwtRequest;

    .line 3677
    .local v1, "_arg0":Landroid/net/wifi/twt/TwtRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/ITwtCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ITwtCallback;

    move-result-object v2

    .line 3679
    .local v2, "_arg1":Landroid/net/wifi/ITwtCallback;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 3680
    .restart local v3    # "_arg2":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->setupTwtSession(Landroid/net/wifi/twt/TwtRequest;Landroid/net/wifi/ITwtCallback;Landroid/os/Bundle;)V

    .line 3681
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3682
    goto/16 :goto_1001

    .line 3665
    .end local v1    # "_arg0":Landroid/net/wifi/twt/TwtRequest;
    .end local v2    # "_arg1":Landroid/net/wifi/ITwtCallback;
    .end local v3    # "_arg2":Landroid/os/Bundle;
    :pswitch_194
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ITwtCapabilitiesListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ITwtCapabilitiesListener;

    move-result-object v1

    .line 3667
    .local v1, "_arg0":Landroid/net/wifi/ITwtCapabilitiesListener;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3668
    .local v2, "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getTwtCapabilities(Landroid/net/wifi/ITwtCapabilitiesListener;Landroid/os/Bundle;)V

    .line 3669
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3670
    goto/16 :goto_1001

    .line 3655
    .end local v1    # "_arg0":Landroid/net/wifi/ITwtCapabilitiesListener;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_1ac
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 3657
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IMapListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IMapListener;

    move-result-object v2

    .line 3658
    .local v2, "_arg1":Landroid/net/wifi/IMapListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getPerSsidRoamingModes(Ljava/lang/String;Landroid/net/wifi/IMapListener;)V

    .line 3659
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3660
    goto/16 :goto_1001

    .line 3645
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Landroid/net/wifi/IMapListener;
    :pswitch_1c0
    sget-object v1, Landroid/net/wifi/WifiSsid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiSsid;

    .line 3647
    .local v1, "_arg0":Landroid/net/wifi/WifiSsid;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3648
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removePerSsidRoamingMode(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)V

    .line 3649
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3650
    goto/16 :goto_1001

    .line 3633
    .end local v1    # "_arg0":Landroid/net/wifi/WifiSsid;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_1d4
    sget-object v1, Landroid/net/wifi/WifiSsid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiSsid;

    .line 3635
    .restart local v1    # "_arg0":Landroid/net/wifi/WifiSsid;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3637
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 3638
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->setPerSsidRoamingMode(Landroid/net/wifi/WifiSsid;ILjava/lang/String;)V

    .line 3639
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3640
    goto/16 :goto_1001

    .line 3623
    .end local v1    # "_arg0":Landroid/net/wifi/WifiSsid;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_1ec
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 3625
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v2

    .line 3626
    .local v2, "_arg1":Landroid/net/wifi/IIntegerListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->querySendDhcpHostnameRestriction(Ljava/lang/String;Landroid/net/wifi/IIntegerListener;)V

    .line 3627
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3628
    goto/16 :goto_1001

    .line 3613
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Landroid/net/wifi/IIntegerListener;
    :pswitch_200
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 3615
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3616
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setSendDhcpHostnameRestriction(Ljava/lang/String;I)V

    .line 3617
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3618
    goto/16 :goto_1001

    .line 3606
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    :pswitch_210
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->disableMscs()V

    .line 3607
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3608
    goto/16 :goto_1001

    .line 3599
    :pswitch_218
    sget-object v1, Landroid/net/wifi/MscsParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/MscsParams;

    .line 3600
    .local v1, "_arg0":Landroid/net/wifi/MscsParams;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->enableMscs(Landroid/net/wifi/MscsParams;)V

    .line 3601
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3602
    goto/16 :goto_1001

    .line 3591
    .end local v1    # "_arg0":Landroid/net/wifi/MscsParams;
    :pswitch_228
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v1

    .line 3592
    .local v1, "_arg0":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->queryWepAllowed(Landroid/net/wifi/IBooleanListener;)V

    .line 3593
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3594
    goto/16 :goto_1001

    .line 3583
    .end local v1    # "_arg0":Landroid/net/wifi/IBooleanListener;
    :pswitch_238
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3584
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setWepAllowed(Z)V

    .line 3585
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3586
    goto/16 :goto_1001

    .line 3573
    .end local v1    # "_arg0":Z
    :pswitch_244
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiBandsListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiBandsListener;

    move-result-object v1

    .line 3575
    .local v1, "_arg0":Landroid/net/wifi/IWifiBandsListener;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3576
    .local v2, "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getSupportedSimultaneousBandCombinations(Landroid/net/wifi/IWifiBandsListener;Landroid/os/Bundle;)V

    .line 3577
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3578
    goto/16 :goto_1001

    .line 3563
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiBandsListener;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_25c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v1

    .line 3565
    .local v1, "_arg0":Landroid/net/wifi/IIntegerListener;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3566
    .restart local v2    # "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getMaxMloStrLinkCount(Landroid/net/wifi/IIntegerListener;Landroid/os/Bundle;)V

    .line 3567
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3568
    goto/16 :goto_1001

    .line 3553
    .end local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_274
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v1

    .line 3555
    .restart local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 3556
    .restart local v2    # "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getMaxMloAssociationLinkCount(Landroid/net/wifi/IIntegerListener;Landroid/os/Bundle;)V

    .line 3557
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3558
    goto/16 :goto_1001

    .line 3545
    .end local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_28c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiLowLatencyLockListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiLowLatencyLockListener;

    move-result-object v1

    .line 3546
    .local v1, "_arg0":Landroid/net/wifi/IWifiLowLatencyLockListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeWifiLowLatencyLockListener(Landroid/net/wifi/IWifiLowLatencyLockListener;)V

    .line 3547
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3548
    goto/16 :goto_1001

    .line 3537
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiLowLatencyLockListener;
    :pswitch_29c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiLowLatencyLockListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiLowLatencyLockListener;

    move-result-object v1

    .line 3538
    .restart local v1    # "_arg0":Landroid/net/wifi/IWifiLowLatencyLockListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->addWifiLowLatencyLockListener(Landroid/net/wifi/IWifiLowLatencyLockListener;)V

    .line 3539
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3540
    goto/16 :goto_1001

    .line 3529
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiLowLatencyLockListener;
    :pswitch_2ac
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v1

    .line 3530
    .local v1, "_arg0":Landroid/net/wifi/IIntegerListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getMloMode(Landroid/net/wifi/IIntegerListener;)V

    .line 3531
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3532
    goto/16 :goto_1001

    .line 3519
    .end local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    :pswitch_2bc
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3521
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v2

    .line 3522
    .local v2, "_arg1":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setMloMode(ILandroid/net/wifi/IBooleanListener;)V

    .line 3523
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3524
    goto/16 :goto_1001

    .line 3511
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/net/wifi/IBooleanListener;
    :pswitch_2d0
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v1

    .line 3512
    .local v1, "_arg0":Landroid/net/wifi/IIntegerListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getLinkLayerStatsPollingInterval(Landroid/net/wifi/IIntegerListener;)V

    .line 3513
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3514
    goto/16 :goto_1001

    .line 3503
    .end local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    :pswitch_2e0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3504
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setLinkLayerStatsPollingInterval(I)V

    .line 3505
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3506
    goto/16 :goto_1001

    .line 3495
    .end local v1    # "_arg0":I
    :pswitch_2ec
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 3496
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeAllQosPolicies(Ljava/lang/String;)V

    .line 3497
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3498
    goto/16 :goto_1001

    .line 3485
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_2f8
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 3487
    .local v1, "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3488
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removeQosPolicies([ILjava/lang/String;)V

    .line 3489
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3490
    goto/16 :goto_1001

    .line 3471
    .end local v1    # "_arg0":[I
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_308
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 3473
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/QosPolicyParams;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 3475
    .local v2, "_arg1":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 3477
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/net/wifi/IListListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IListListener;

    move-result-object v4

    .line 3478
    .local v4, "_arg3":Landroid/net/wifi/IListListener;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager$Stub;->addQosPolicies(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/os/IBinder;Ljava/lang/String;Landroid/net/wifi/IListListener;)V

    .line 3479
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3480
    goto/16 :goto_1001

    .line 3463
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/QosPolicyParams;>;"
    .end local v2    # "_arg1":Landroid/os/IBinder;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/net/wifi/IListListener;
    :pswitch_328
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getMaxNumberOfChannelsPerRequest()I

    move-result v1

    .line 3464
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3465
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3466
    goto/16 :goto_1001

    .line 3450
    .end local v1    # "_result":I
    :pswitch_334
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 3452
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3454
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 3456
    .local v3, "_arg2":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/net/wifi/IInterfaceCreationInfoCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IInterfaceCreationInfoCallback;

    move-result-object v4

    .line 3457
    .local v4, "_arg3":Landroid/net/wifi/IInterfaceCreationInfoCallback;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager$Stub;->reportCreateInterfaceImpact(Ljava/lang/String;IZLandroid/net/wifi/IInterfaceCreationInfoCallback;)V

    .line 3458
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3459
    goto/16 :goto_1001

    .line 3440
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Z
    .end local v4    # "_arg3":Landroid/net/wifi/IInterfaceCreationInfoCallback;
    :pswitch_350
    sget-object v1, Landroid/net/wifi/WifiSsid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiSsid;

    .line 3442
    .local v1, "_arg0":Landroid/net/wifi/WifiSsid;
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 3443
    .local v2, "_arg1":[B
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removeCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[B)V

    .line 3444
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3445
    goto/16 :goto_1001

    .line 3428
    .end local v1    # "_arg0":Landroid/net/wifi/WifiSsid;
    .end local v2    # "_arg1":[B
    :pswitch_364
    sget-object v1, Landroid/net/wifi/WifiSsid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiSsid;

    .line 3430
    .restart local v1    # "_arg0":Landroid/net/wifi/WifiSsid;
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 3432
    .restart local v2    # "_arg1":[B
    sget-object v3, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 3433
    .local v3, "_arg2":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/DhcpOption;>;"
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->addCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[BLcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V

    .line 3434
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3435
    goto/16 :goto_1001

    .line 3418
    .end local v1    # "_arg0":Landroid/net/wifi/WifiSsid;
    .end local v2    # "_arg1":[B
    .end local v3    # "_arg2":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/DhcpOption;>;"
    :pswitch_380
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3420
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3421
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->replyToSimpleDialog(II)V

    .line 3422
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3423
    goto/16 :goto_1001

    .line 3406
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_390
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3408
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 3410
    .local v2, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 3411
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->replyToP2pInvitationReceivedDialog(IZLjava/lang/String;)V

    .line 3412
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3413
    goto/16 :goto_1001

    .line 3398
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_3a4
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getOemPrivilegedWifiAdminPackages()[Ljava/lang/String;

    move-result-object v1

    .line 3399
    .local v1, "_result":[Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3400
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 3401
    goto/16 :goto_1001

    .line 3389
    .end local v1    # "_result":[Ljava/lang/String;
    :pswitch_3b0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3391
    .local v1, "_arg0":I
    sget-object v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 3392
    .local v2, "_arg1":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiSsid;>;"
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->notifyWifiSsidPolicyChanged(ILcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V

    .line 3393
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3394
    goto/16 :goto_1001

    .line 3381
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiSsid;>;"
    :pswitch_3c4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3382
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->notifyMinimumRequiredWifiSecurityLevelChanged(I)V

    .line 3383
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3384
    goto/16 :goto_1001

    .line 3372
    .end local v1    # "_arg0":I
    :pswitch_3d0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3373
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setStaConcurrencyForMultiInternetMode(I)Z

    move-result v2

    .line 3374
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3375
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3376
    goto/16 :goto_1001

    .line 3364
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Z
    :pswitch_3e0
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getStaConcurrencyForMultiInternetMode()I

    move-result v1

    .line 3365
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3366
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3367
    goto/16 :goto_1001

    .line 3357
    .end local v1    # "_result":I
    :pswitch_3ec
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3358
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setWifiPasspointEnabled(Z)V

    .line 3359
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3360
    goto/16 :goto_1001

    .line 3349
    .end local v1    # "_arg0":Z
    :pswitch_3f8
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isWifiPasspointEnabled()Z

    move-result v1

    .line 3350
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3351
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3352
    goto/16 :goto_1001

    .line 3333
    .end local v1    # "_result":Z
    :pswitch_404
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3335
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3337
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 3339
    .local v3, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 3341
    .local v4, "_arg3":Ljava/lang/String;
    sget-object v5, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    .line 3342
    .local v5, "_arg4":Landroid/os/Bundle;
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/net/wifi/IWifiManager$Stub;->getUsableChannels(IIILjava/lang/String;Landroid/os/Bundle;)Ljava/util/List;

    move-result-object v6

    .line 3343
    .local v6, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiAvailableChannel;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3344
    invoke-static {p3, v6, v10}, Landroid/net/wifi/IWifiManager$_Parcel;->-$$Nest$smwriteTypedList(Landroid/os/Parcel;Ljava/util/List;I)V

    .line 3345
    goto/16 :goto_1001

    .line 3325
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":Landroid/os/Bundle;
    .end local v6    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiAvailableChannel;>;"
    :pswitch_429
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 3326
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->flushPasspointAnqpCache(Ljava/lang/String;)V

    .line 3327
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3328
    goto/16 :goto_1001

    .line 3316
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_435
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3317
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setWifiScoringEnabled(Z)Z

    move-result v2

    .line 3318
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3319
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3320
    goto/16 :goto_1001

    .line 3306
    .end local v1    # "_arg0":Z
    .end local v2    # "_result":Z
    :pswitch_445
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3308
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3309
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removeAppState(ILjava/lang/String;)V

    .line 3310
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3311
    goto/16 :goto_1001

    .line 3298
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_455
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3299
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setEmergencyScanRequestInProgress(Z)V

    .line 3300
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3301
    goto/16 :goto_1001

    .line 3288
    .end local v1    # "_arg0":Z
    :pswitch_461
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISuggestionUserApprovalStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISuggestionUserApprovalStatusListener;

    move-result-object v1

    .line 3290
    .local v1, "_arg0":Landroid/net/wifi/ISuggestionUserApprovalStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3291
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removeSuggestionUserApprovalStatusListener(Landroid/net/wifi/ISuggestionUserApprovalStatusListener;Ljava/lang/String;)V

    .line 3292
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3293
    goto/16 :goto_1001

    .line 3278
    .end local v1    # "_arg0":Landroid/net/wifi/ISuggestionUserApprovalStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_475
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISuggestionUserApprovalStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISuggestionUserApprovalStatusListener;

    move-result-object v1

    .line 3280
    .restart local v1    # "_arg0":Landroid/net/wifi/ISuggestionUserApprovalStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3281
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->addSuggestionUserApprovalStatusListener(Landroid/net/wifi/ISuggestionUserApprovalStatusListener;Ljava/lang/String;)V

    .line 3282
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3283
    goto/16 :goto_1001

    .line 3271
    .end local v1    # "_arg0":Landroid/net/wifi/ISuggestionUserApprovalStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_489
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->restartWifiSubsystem()V

    .line 3272
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3273
    goto/16 :goto_1001

    .line 3264
    :pswitch_491
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISubsystemRestartCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISubsystemRestartCallback;

    move-result-object v1

    .line 3265
    .local v1, "_arg0":Landroid/net/wifi/ISubsystemRestartCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->unregisterSubsystemRestartCallback(Landroid/net/wifi/ISubsystemRestartCallback;)V

    .line 3266
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3267
    goto/16 :goto_1001

    .line 3256
    .end local v1    # "_arg0":Landroid/net/wifi/ISubsystemRestartCallback;
    :pswitch_4a1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISubsystemRestartCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISubsystemRestartCallback;

    move-result-object v1

    .line 3257
    .restart local v1    # "_arg0":Landroid/net/wifi/ISubsystemRestartCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->registerSubsystemRestartCallback(Landroid/net/wifi/ISubsystemRestartCallback;)V

    .line 3258
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3259
    goto/16 :goto_1001

    .line 3245
    .end local v1    # "_arg0":Landroid/net/wifi/ISubsystemRestartCallback;
    :pswitch_4b1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3247
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 3248
    .local v2, "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->isCarrierNetworkOffloadEnabled(IZ)Z

    move-result v3

    .line 3249
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3250
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3251
    goto/16 :goto_1001

    .line 3233
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_result":Z
    :pswitch_4c5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3235
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 3237
    .restart local v2    # "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 3238
    .local v3, "_arg2":Z
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->setCarrierNetworkOffloadEnabled(IZZ)V

    .line 3239
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3240
    goto/16 :goto_1001

    .line 3225
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Z
    :pswitch_4d9
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;

    move-result-object v1

    .line 3226
    .local v1, "_arg0":Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeRestrictAutoJoinToSubIdCallback(Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;)V

    .line 3227
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3228
    goto/16 :goto_1001

    .line 3217
    .end local v1    # "_arg0":Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;
    :pswitch_4e9
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;

    move-result-object v1

    .line 3218
    .restart local v1    # "_arg0":Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->addRestrictAutoJoinToSubIdCallback(Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;)V

    .line 3219
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3220
    goto/16 :goto_1001

    .line 3210
    .end local v1    # "_arg0":Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback;
    :pswitch_4f9
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->stopRestrictingAutoJoinToSubscriptionId()V

    .line 3211
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3212
    goto/16 :goto_1001

    .line 3203
    :pswitch_501
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3204
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->startRestrictingAutoJoinToSubscriptionId(I)V

    .line 3205
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3206
    goto/16 :goto_1001

    .line 3195
    .end local v1    # "_arg0":I
    :pswitch_50d
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isAutoWakeupEnabled()Z

    move-result v1

    .line 3196
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3197
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3198
    goto/16 :goto_1001

    .line 3188
    .end local v1    # "_result":Z
    :pswitch_519
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3189
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setAutoWakeupEnabled(Z)V

    .line 3190
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3191
    goto/16 :goto_1001

    .line 3179
    .end local v1    # "_arg0":Z
    :pswitch_525
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 3180
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getAllMatchingPasspointProfilesForScanResults(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Ljava/util/Map;

    move-result-object v2

    .line 3181
    .local v2, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3182
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 3183
    goto/16 :goto_1001

    .line 3171
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    .end local v2    # "_result":Ljava/util/Map;
    :pswitch_539
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isScanThrottleEnabled()Z

    move-result v1

    .line 3172
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3173
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3174
    goto/16 :goto_1001

    .line 3164
    .end local v1    # "_result":Z
    :pswitch_545
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3165
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setScanThrottleEnabled(Z)V

    .line 3166
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3167
    goto/16 :goto_1001

    .line 3149
    .end local v1    # "_arg0":Z
    :pswitch_551
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 3151
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    sget-object v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 3153
    .local v2, "_arg1":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 3155
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 3156
    .restart local v4    # "_arg3":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager$Stub;->getMatchingScanResults(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    .line 3157
    .local v5, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3158
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 3159
    goto/16 :goto_1001

    .line 3139
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    .end local v2    # "_arg1":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_result":Ljava/util/Map;
    :pswitch_575
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3141
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/ILastCallerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ILastCallerListener;

    move-result-object v2

    .line 3142
    .local v2, "_arg1":Landroid/net/wifi/ILastCallerListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getLastCallerInfoForApi(ILandroid/net/wifi/ILastCallerListener;)V

    .line 3143
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3144
    goto/16 :goto_1001

    .line 3132
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/net/wifi/ILastCallerListener;
    :pswitch_589
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->clearExternalPnoScanRequest()V

    .line 3133
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3134
    goto/16 :goto_1001

    .line 3121
    :pswitch_591
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3123
    .local v1, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 3125
    .local v2, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 3126
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->setPnoScanEnabled(ZZLjava/lang/String;)V

    .line 3127
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3128
    goto/16 :goto_1001

    .line 3103
    .end local v1    # "_arg0":Z
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_5a5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 3105
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IPnoScanResultsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IPnoScanResultsCallback;

    move-result-object v2

    .line 3107
    .local v2, "_arg1":Landroid/net/wifi/IPnoScanResultsCallback;
    sget-object v3, Landroid/net/wifi/WifiSsid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 3109
    .local v3, "_arg2":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v4

    .line 3111
    .local v4, "_arg3":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 3113
    .local v5, "_arg4":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 3114
    .local v6, "_arg5":Ljava/lang/String;
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/IWifiManager$Stub;->setExternalPnoScanRequest(Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[ILjava/lang/String;Ljava/lang/String;)V

    .line 3115
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3116
    goto/16 :goto_1001

    .line 3096
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Landroid/net/wifi/IPnoScanResultsCallback;
    .end local v3    # "_arg2":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiSsid;>;"
    .end local v4    # "_arg3":[I
    .end local v5    # "_arg4":Ljava/lang/String;
    .end local v6    # "_arg5":Ljava/lang/String;
    :pswitch_5cc
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->clearWifiConnectedNetworkScorer()V

    .line 3097
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3098
    goto/16 :goto_1001

    .line 3086
    :pswitch_5d4
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 3088
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IWifiConnectedNetworkScorer$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiConnectedNetworkScorer;

    move-result-object v2

    .line 3089
    .local v2, "_arg1":Landroid/net/wifi/IWifiConnectedNetworkScorer;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;)Z

    move-result v3

    .line 3090
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3091
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3092
    goto/16 :goto_1001

    .line 3077
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Landroid/net/wifi/IWifiConnectedNetworkScorer;
    .end local v3    # "_result":Z
    :pswitch_5ec
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 3078
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getWifiConfigForMatchedNetworkSuggestionsSharedWithUser(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v2

    .line 3079
    .local v2, "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3080
    invoke-virtual {p3, v2, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3081
    goto/16 :goto_1001

    .line 3068
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    .end local v2    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    :pswitch_600
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3069
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->calculateSignalLevel(I)I

    move-result v2

    .line 3070
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3071
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3072
    goto/16 :goto_1001

    .line 3058
    .end local v1    # "_arg0":I
    .end local v2    # "_result":I
    :pswitch_610
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;

    move-result-object v1

    .line 3060
    .local v1, "_arg0":Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3061
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removeLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V

    .line 3062
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3063
    goto/16 :goto_1001

    .line 3048
    .end local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_624
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;

    move-result-object v1

    .line 3050
    .restart local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3051
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->addLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V

    .line 3052
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3053
    goto/16 :goto_1001

    .line 3038
    .end local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_638
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ILocalOnlyConnectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ILocalOnlyConnectionStatusListener;

    move-result-object v1

    .line 3040
    .local v1, "_arg0":Landroid/net/wifi/ILocalOnlyConnectionStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3041
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removeLocalOnlyConnectionStatusListener(Landroid/net/wifi/ILocalOnlyConnectionStatusListener;Ljava/lang/String;)V

    .line 3042
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3043
    goto/16 :goto_1001

    .line 3026
    .end local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyConnectionStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_64c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ILocalOnlyConnectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ILocalOnlyConnectionStatusListener;

    move-result-object v1

    .line 3028
    .restart local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyConnectionStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3030
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 3031
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->addLocalOnlyConnectionStatusListener(Landroid/net/wifi/ILocalOnlyConnectionStatusListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 3032
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3033
    goto/16 :goto_1001

    .line 3016
    .end local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyConnectionStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_664
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISuggestionConnectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISuggestionConnectionStatusListener;

    move-result-object v1

    .line 3018
    .local v1, "_arg0":Landroid/net/wifi/ISuggestionConnectionStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3019
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->unregisterSuggestionConnectionStatusListener(Landroid/net/wifi/ISuggestionConnectionStatusListener;Ljava/lang/String;)V

    .line 3020
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3021
    goto/16 :goto_1001

    .line 3004
    .end local v1    # "_arg0":Landroid/net/wifi/ISuggestionConnectionStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_678
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISuggestionConnectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISuggestionConnectionStatusListener;

    move-result-object v1

    .line 3006
    .restart local v1    # "_arg0":Landroid/net/wifi/ISuggestionConnectionStatusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 3008
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 3009
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->registerSuggestionConnectionStatusListener(Landroid/net/wifi/ISuggestionConnectionStatusListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 3010
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3011
    goto/16 :goto_1001

    .line 2996
    .end local v1    # "_arg0":Landroid/net/wifi/ISuggestionConnectionStatusListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_690
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IScanResultsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IScanResultsCallback;

    move-result-object v1

    .line 2997
    .local v1, "_arg0":Landroid/net/wifi/IScanResultsCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->unregisterScanResultsCallback(Landroid/net/wifi/IScanResultsCallback;)V

    .line 2998
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2999
    goto/16 :goto_1001

    .line 2988
    .end local v1    # "_arg0":Landroid/net/wifi/IScanResultsCallback;
    :pswitch_6a0
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IScanResultsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IScanResultsCallback;

    move-result-object v1

    .line 2989
    .restart local v1    # "_arg0":Landroid/net/wifi/IScanResultsCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->registerScanResultsCallback(Landroid/net/wifi/IScanResultsCallback;)V

    .line 2990
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2991
    goto/16 :goto_1001

    .line 2979
    .end local v1    # "_arg0":Landroid/net/wifi/IScanResultsCallback;
    :pswitch_6b0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2981
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IActionListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IActionListener;

    move-result-object v2

    .line 2982
    .local v2, "_arg1":Landroid/net/wifi/IActionListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->forget(ILandroid/net/wifi/IActionListener;)V

    .line 2983
    goto/16 :goto_1001

    .line 2968
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Landroid/net/wifi/IActionListener;
    :pswitch_6c1
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 2970
    .local v1, "_arg0":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IActionListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IActionListener;

    move-result-object v2

    .line 2972
    .restart local v2    # "_arg1":Landroid/net/wifi/IActionListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2973
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->save(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/IActionListener;Ljava/lang/String;)V

    .line 2974
    goto/16 :goto_1001

    .line 2953
    .end local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    .end local v2    # "_arg1":Landroid/net/wifi/IActionListener;
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_6da
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 2955
    .restart local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2957
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/IActionListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IActionListener;

    move-result-object v3

    .line 2959
    .local v3, "_arg2":Landroid/net/wifi/IActionListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 2961
    .local v4, "_arg3":Ljava/lang/String;
    sget-object v5, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    .line 2962
    .local v5, "_arg4":Landroid/os/Bundle;
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/net/wifi/IWifiManager$Stub;->connect(Landroid/net/wifi/WifiConfiguration;ILandroid/net/wifi/IActionListener;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2963
    goto/16 :goto_1001

    .line 2941
    .end local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Landroid/net/wifi/IActionListener;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":Landroid/os/Bundle;
    :pswitch_700
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2943
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2945
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 2946
    .local v3, "_arg2":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->updateWifiUsabilityScore(III)V

    .line 2947
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2948
    goto/16 :goto_1001

    .line 2934
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":I
    :pswitch_714
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->stopDppSession()V

    .line 2935
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2936
    goto/16 :goto_1001

    .line 2921
    :pswitch_71c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2923
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2925
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 2927
    .restart local v3    # "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/net/wifi/IDppCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IDppCallback;

    move-result-object v4

    .line 2928
    .local v4, "_arg3":Landroid/net/wifi/IDppCallback;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager$Stub;->startDppAsEnrolleeResponder(Landroid/os/IBinder;Ljava/lang/String;ILandroid/net/wifi/IDppCallback;)V

    .line 2929
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2930
    goto/16 :goto_1001

    .line 2909
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":Landroid/net/wifi/IDppCallback;
    :pswitch_738
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2911
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2913
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/IDppCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IDppCallback;

    move-result-object v3

    .line 2914
    .local v3, "_arg2":Landroid/net/wifi/IDppCallback;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->startDppAsEnrolleeInitiator(Landroid/os/IBinder;Ljava/lang/String;Landroid/net/wifi/IDppCallback;)V

    .line 2915
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2916
    goto/16 :goto_1001

    .line 2891
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Landroid/net/wifi/IDppCallback;
    :pswitch_750
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2893
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2895
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2897
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 2899
    .local v4, "_arg3":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 2901
    .local v5, "_arg4":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v6

    invoke-static {v6}, Landroid/net/wifi/IDppCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IDppCallback;

    move-result-object v6

    .line 2902
    .local v6, "_arg5":Landroid/net/wifi/IDppCallback;
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/IWifiManager$Stub;->startDppAsConfiguratorInitiator(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;IILandroid/net/wifi/IDppCallback;)V

    .line 2903
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2904
    goto/16 :goto_1001

    .line 2883
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":I
    .end local v6    # "_arg5":Landroid/net/wifi/IDppCallback;
    :pswitch_775
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2884
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setDeviceMobilityState(I)V

    .line 2885
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2886
    goto/16 :goto_1001

    .line 2875
    .end local v1    # "_arg0":I
    :pswitch_781
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getFactoryMacAddresses()[Ljava/lang/String;

    move-result-object v1

    .line 2876
    .local v1, "_result":[Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2877
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 2878
    goto/16 :goto_1001

    .line 2867
    .end local v1    # "_result":[Ljava/lang/String;
    :pswitch_78d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2868
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getNetworkSuggestions(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v2

    .line 2869
    .local v2, "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2870
    invoke-virtual {p3, v2, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2871
    goto/16 :goto_1001

    .line 2854
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    :pswitch_79d
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 2856
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2858
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 2859
    .local v3, "_arg2":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->removeNetworkSuggestions(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;I)I

    move-result v4

    .line 2860
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2861
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2862
    goto/16 :goto_1001

    .line 2841
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_result":I
    :pswitch_7b9
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 2843
    .restart local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2845
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2846
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->addNetworkSuggestions(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 2847
    .restart local v4    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2848
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2849
    goto/16 :goto_1001

    .line 2833
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiNetworkSuggestion;>;"
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_result":I
    :pswitch_7d5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/INetworkRequestMatchCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/INetworkRequestMatchCallback;

    move-result-object v1

    .line 2834
    .local v1, "_arg0":Landroid/net/wifi/INetworkRequestMatchCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->unregisterNetworkRequestMatchCallback(Landroid/net/wifi/INetworkRequestMatchCallback;)V

    .line 2835
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2836
    goto/16 :goto_1001

    .line 2825
    .end local v1    # "_arg0":Landroid/net/wifi/INetworkRequestMatchCallback;
    :pswitch_7e5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/INetworkRequestMatchCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/INetworkRequestMatchCallback;

    move-result-object v1

    .line 2826
    .restart local v1    # "_arg0":Landroid/net/wifi/INetworkRequestMatchCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->registerNetworkRequestMatchCallback(Landroid/net/wifi/INetworkRequestMatchCallback;)V

    .line 2827
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2828
    goto/16 :goto_1001

    .line 2817
    .end local v1    # "_arg0":Landroid/net/wifi/INetworkRequestMatchCallback;
    :pswitch_7f5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ITrafficStateCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ITrafficStateCallback;

    move-result-object v1

    .line 2818
    .local v1, "_arg0":Landroid/net/wifi/ITrafficStateCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->unregisterTrafficStateCallback(Landroid/net/wifi/ITrafficStateCallback;)V

    .line 2819
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2820
    goto/16 :goto_1001

    .line 2809
    .end local v1    # "_arg0":Landroid/net/wifi/ITrafficStateCallback;
    :pswitch_805
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ITrafficStateCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ITrafficStateCallback;

    move-result-object v1

    .line 2810
    .restart local v1    # "_arg0":Landroid/net/wifi/ITrafficStateCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->registerTrafficStateCallback(Landroid/net/wifi/ITrafficStateCallback;)V

    .line 2811
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2812
    goto/16 :goto_1001

    .line 2801
    .end local v1    # "_arg0":Landroid/net/wifi/ITrafficStateCallback;
    :pswitch_815
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IOnWifiUsabilityStatsListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IOnWifiUsabilityStatsListener;

    move-result-object v1

    .line 2802
    .local v1, "_arg0":Landroid/net/wifi/IOnWifiUsabilityStatsListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeOnWifiUsabilityStatsListener(Landroid/net/wifi/IOnWifiUsabilityStatsListener;)V

    .line 2803
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2804
    goto/16 :goto_1001

    .line 2793
    .end local v1    # "_arg0":Landroid/net/wifi/IOnWifiUsabilityStatsListener;
    :pswitch_825
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IOnWifiUsabilityStatsListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IOnWifiUsabilityStatsListener;

    move-result-object v1

    .line 2794
    .restart local v1    # "_arg0":Landroid/net/wifi/IOnWifiUsabilityStatsListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->addOnWifiUsabilityStatsListener(Landroid/net/wifi/IOnWifiUsabilityStatsListener;)V

    .line 2795
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2796
    goto/16 :goto_1001

    .line 2785
    .end local v1    # "_arg0":Landroid/net/wifi/IOnWifiUsabilityStatsListener;
    :pswitch_835
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;

    move-result-object v1

    .line 2786
    .local v1, "_arg0":Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeWifiVerboseLoggingStatusChangedListener(Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;)V

    .line 2787
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2788
    goto/16 :goto_1001

    .line 2777
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;
    :pswitch_845
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;

    move-result-object v1

    .line 2778
    .restart local v1    # "_arg0":Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->addWifiVerboseLoggingStatusChangedListener(Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;)V

    .line 2779
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2780
    goto/16 :goto_1001

    .line 2769
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiVerboseLoggingStatusChangedListener;
    :pswitch_855
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISoftApCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISoftApCallback;

    move-result-object v1

    .line 2770
    .local v1, "_arg0":Landroid/net/wifi/ISoftApCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->unregisterSoftApCallback(Landroid/net/wifi/ISoftApCallback;)V

    .line 2771
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2772
    goto/16 :goto_1001

    .line 2761
    .end local v1    # "_arg0":Landroid/net/wifi/ISoftApCallback;
    :pswitch_865
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISoftApCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISoftApCallback;

    move-result-object v1

    .line 2762
    .restart local v1    # "_arg0":Landroid/net/wifi/ISoftApCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->registerSoftApCallback(Landroid/net/wifi/ISoftApCallback;)V

    .line 2763
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2764
    goto/16 :goto_1001

    .line 2751
    .end local v1    # "_arg0":Landroid/net/wifi/ISoftApCallback;
    :pswitch_875
    sget-object v1, Landroid/net/wifi/hotspot2/OsuProvider;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/hotspot2/OsuProvider;

    .line 2753
    .local v1, "_arg0":Landroid/net/wifi/hotspot2/OsuProvider;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/hotspot2/IProvisioningCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/hotspot2/IProvisioningCallback;

    move-result-object v2

    .line 2754
    .local v2, "_arg1":Landroid/net/wifi/hotspot2/IProvisioningCallback;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->startSubscriptionProvisioning(Landroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V

    .line 2755
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2756
    goto/16 :goto_1001

    .line 2741
    .end local v1    # "_arg0":Landroid/net/wifi/hotspot2/OsuProvider;
    .end local v2    # "_arg1":Landroid/net/wifi/hotspot2/IProvisioningCallback;
    :pswitch_88d
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 2743
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    .line 2744
    .local v2, "_arg1":[B
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->restoreSupplicantBackupData([B[B)V

    .line 2745
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2746
    goto/16 :goto_1001

    .line 2732
    .end local v1    # "_arg0":[B
    .end local v2    # "_arg1":[B
    :pswitch_89d
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 2733
    .restart local v1    # "_arg0":[B
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->restoreSoftApBackupData([B)Landroid/net/wifi/SoftApConfiguration;

    move-result-object v2

    .line 2734
    .local v2, "_result":Landroid/net/wifi/SoftApConfiguration;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2735
    invoke-virtual {p3, v2, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2736
    goto/16 :goto_1001

    .line 2724
    .end local v1    # "_arg0":[B
    .end local v2    # "_result":Landroid/net/wifi/SoftApConfiguration;
    :pswitch_8ad
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->retrieveSoftApBackupData()[B

    move-result-object v1

    .line 2725
    .local v1, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2726
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 2727
    goto/16 :goto_1001

    .line 2717
    .end local v1    # "_result":[B
    :pswitch_8b9
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 2718
    .local v1, "_arg0":[B
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->restoreBackupData([B)V

    .line 2719
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2720
    goto/16 :goto_1001

    .line 2709
    .end local v1    # "_arg0":[B
    :pswitch_8c5
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->retrieveBackupData()[B

    move-result-object v1

    .line 2710
    .local v1, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2711
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 2712
    goto/16 :goto_1001

    .line 2702
    .end local v1    # "_result":[B
    :pswitch_8d1
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getCurrentNetwork()Landroid/net/Network;

    move-result-object v1

    .line 2703
    .local v1, "_result":Landroid/net/Network;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2704
    invoke-virtual {p3, v1, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2705
    goto/16 :goto_1001

    .line 2695
    .end local v1    # "_result":Landroid/net/Network;
    :pswitch_8dd
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2696
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->factoryReset(Ljava/lang/String;)V

    .line 2697
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2698
    goto/16 :goto_1001

    .line 2685
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_8e9
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2687
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2688
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->disableEphemeralNetwork(Ljava/lang/String;Ljava/lang/String;)V

    .line 2689
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2690
    goto/16 :goto_1001

    .line 2677
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_8f9
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getVerboseLoggingLevel()I

    move-result v1

    .line 2678
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2679
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2680
    goto/16 :goto_1001

    .line 2670
    .end local v1    # "_result":I
    :pswitch_905
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2671
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->enableVerboseLogging(I)V

    .line 2672
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2673
    goto/16 :goto_1001

    .line 2662
    .end local v1    # "_arg0":I
    :pswitch_911
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getCurrentNetworkWpsNfcConfigurationToken()Ljava/lang/String;

    move-result-object v1

    .line 2663
    .local v1, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2664
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2665
    goto/16 :goto_1001

    .line 2655
    .end local v1    # "_result":Ljava/lang/String;
    :pswitch_91d
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v1

    .line 2656
    .local v1, "_arg0":Landroid/net/wifi/IIntegerListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getNumberOfEnabledTdlsSessions(Landroid/net/wifi/IIntegerListener;)V

    .line 2657
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2658
    goto/16 :goto_1001

    .line 2647
    .end local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    :pswitch_92d
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IIntegerListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IIntegerListener;

    move-result-object v1

    .line 2648
    .restart local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getMaxSupportedConcurrentTdlsSessions(Landroid/net/wifi/IIntegerListener;)V

    .line 2649
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2650
    goto/16 :goto_1001

    .line 2639
    .end local v1    # "_arg0":Landroid/net/wifi/IIntegerListener;
    :pswitch_93d
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v1

    .line 2640
    .local v1, "_arg0":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->isTdlsOperationCurrentlyAvailable(Landroid/net/wifi/IBooleanListener;)V

    .line 2641
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2642
    goto/16 :goto_1001

    .line 2627
    .end local v1    # "_arg0":Landroid/net/wifi/IBooleanListener;
    :pswitch_94d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2629
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2631
    .local v2, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v3

    .line 2632
    .local v3, "_arg2":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->enableTdlsWithRemoteMacAddress(Ljava/lang/String;ZLandroid/net/wifi/IBooleanListener;)V

    .line 2633
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2634
    goto/16 :goto_1001

    .line 2617
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Landroid/net/wifi/IBooleanListener;
    :pswitch_965
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2619
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2620
    .restart local v2    # "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->enableTdlsWithMacAddress(Ljava/lang/String;Z)V

    .line 2621
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2622
    goto/16 :goto_1001

    .line 2605
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    :pswitch_975
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2607
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2609
    .restart local v2    # "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v3

    .line 2610
    .restart local v3    # "_arg2":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->enableTdlsWithRemoteIpAddress(Ljava/lang/String;ZLandroid/net/wifi/IBooleanListener;)V

    .line 2611
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2612
    goto/16 :goto_1001

    .line 2595
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Landroid/net/wifi/IBooleanListener;
    :pswitch_98d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2597
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2598
    .restart local v2    # "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->enableTdls(Ljava/lang/String;Z)V

    .line 2599
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2600
    goto/16 :goto_1001

    .line 2584
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    :pswitch_99d
    sget-object v1, Landroid/net/wifi/SoftApConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SoftApConfiguration;

    .line 2586
    .local v1, "_arg0":Landroid/net/wifi/SoftApConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2587
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;Ljava/lang/String;)Z

    move-result v3

    .line 2588
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2589
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2590
    goto/16 :goto_1001

    .line 2573
    .end local v1    # "_arg0":Landroid/net/wifi/SoftApConfiguration;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_9b5
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 2575
    .local v1, "_arg0":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2576
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setWifiApConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v3

    .line 2577
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2578
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2579
    goto/16 :goto_1001

    .line 2565
    .end local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_9cd
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IStringListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IStringListener;

    move-result-object v1

    .line 2566
    .local v1, "_arg0":Landroid/net/wifi/IStringListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->queryLastConfiguredTetheredApPassphraseSinceBoot(Landroid/net/wifi/IStringListener;)V

    .line 2567
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2568
    goto/16 :goto_1001

    .line 2557
    .end local v1    # "_arg0":Landroid/net/wifi/IStringListener;
    :pswitch_9dd
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v1

    .line 2558
    .local v1, "_result":Landroid/net/wifi/SoftApConfiguration;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2559
    invoke-virtual {p3, v1, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2560
    goto/16 :goto_1001

    .line 2550
    .end local v1    # "_result":Landroid/net/wifi/SoftApConfiguration;
    :pswitch_9e9
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getWifiApConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 2551
    .local v1, "_result":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2552
    invoke-virtual {p3, v1, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2553
    goto/16 :goto_1001

    .line 2543
    .end local v1    # "_result":Landroid/net/wifi/WifiConfiguration;
    :pswitch_9f5
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getWifiApEnabledState()I

    move-result v1

    .line 2544
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2545
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2546
    goto/16 :goto_1001

    .line 2537
    .end local v1    # "_result":I
    :pswitch_a01
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->stopWatchLocalOnlyHotspot()V

    .line 2538
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2539
    goto/16 :goto_1001

    .line 2530
    :pswitch_a09
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ILocalOnlyHotspotCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ILocalOnlyHotspotCallback;

    move-result-object v1

    .line 2531
    .local v1, "_arg0":Landroid/net/wifi/ILocalOnlyHotspotCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->startWatchLocalOnlyHotspot(Landroid/net/wifi/ILocalOnlyHotspotCallback;)V

    .line 2532
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2533
    goto/16 :goto_1001

    .line 2520
    .end local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyHotspotCallback;
    :pswitch_a19
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISoftApCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISoftApCallback;

    move-result-object v1

    .line 2522
    .local v1, "_arg0":Landroid/net/wifi/ISoftApCallback;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 2523
    .local v2, "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->unregisterLocalOnlyHotspotSoftApCallback(Landroid/net/wifi/ISoftApCallback;Landroid/os/Bundle;)V

    .line 2524
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2525
    goto/16 :goto_1001

    .line 2510
    .end local v1    # "_arg0":Landroid/net/wifi/ISoftApCallback;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_a31
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ISoftApCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISoftApCallback;

    move-result-object v1

    .line 2512
    .restart local v1    # "_arg0":Landroid/net/wifi/ISoftApCallback;
    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    .line 2513
    .restart local v2    # "_arg1":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->registerLocalOnlyHotspotSoftApCallback(Landroid/net/wifi/ISoftApCallback;Landroid/os/Bundle;)V

    .line 2514
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2515
    goto/16 :goto_1001

    .line 2503
    .end local v1    # "_arg0":Landroid/net/wifi/ISoftApCallback;
    .end local v2    # "_arg1":Landroid/os/Bundle;
    :pswitch_a49
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->stopLocalOnlyHotspot()V

    .line 2504
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2505
    goto/16 :goto_1001

    .line 2485
    :pswitch_a51
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ILocalOnlyHotspotCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ILocalOnlyHotspotCallback;

    move-result-object v1

    .line 2487
    .local v1, "_arg0":Landroid/net/wifi/ILocalOnlyHotspotCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2489
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2491
    .local v3, "_arg2":Ljava/lang/String;
    sget-object v4, Landroid/net/wifi/SoftApConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/SoftApConfiguration;

    .line 2493
    .local v4, "_arg3":Landroid/net/wifi/SoftApConfiguration;
    sget-object v5, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    .line 2495
    .local v5, "_arg4":Landroid/os/Bundle;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v6

    .line 2496
    .local v6, "_arg5":Z
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/IWifiManager$Stub;->startLocalOnlyHotspot(Landroid/net/wifi/ILocalOnlyHotspotCallback;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;Landroid/os/Bundle;Z)I

    move-result v7

    .line 2497
    .local v7, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2498
    invoke-virtual {p3, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 2499
    goto/16 :goto_1001

    .line 2476
    .end local v1    # "_arg0":Landroid/net/wifi/ILocalOnlyHotspotCallback;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/net/wifi/SoftApConfiguration;
    .end local v5    # "_arg4":Landroid/os/Bundle;
    .end local v6    # "_arg5":Z
    .end local v7    # "_result":I
    :pswitch_a82
    sget-object v1, Landroid/net/wifi/SoftApConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SoftApConfiguration;

    .line 2477
    .local v1, "_arg0":Landroid/net/wifi/SoftApConfiguration;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->validateSoftApConfiguration(Landroid/net/wifi/SoftApConfiguration;)Z

    move-result v2

    .line 2478
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2479
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2480
    goto/16 :goto_1001

    .line 2468
    .end local v1    # "_arg0":Landroid/net/wifi/SoftApConfiguration;
    .end local v2    # "_result":Z
    :pswitch_a96
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->stopSoftAp()Z

    move-result v1

    .line 2469
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2470
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2471
    goto/16 :goto_1001

    .line 2457
    .end local v1    # "_result":Z
    :pswitch_aa2
    sget-object v1, Landroid/net/TetheringManager$TetheringRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/TetheringManager$TetheringRequest;

    .line 2459
    .local v1, "_arg0":Landroid/net/TetheringManager$TetheringRequest;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/ISoftApCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ISoftApCallback;

    move-result-object v2

    .line 2461
    .local v2, "_arg1":Landroid/net/wifi/ISoftApCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2462
    .restart local v3    # "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->startTetheredHotspotRequest(Landroid/net/TetheringManager$TetheringRequest;Landroid/net/wifi/ISoftApCallback;Ljava/lang/String;)V

    .line 2463
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2464
    goto/16 :goto_1001

    .line 2446
    .end local v1    # "_arg0":Landroid/net/TetheringManager$TetheringRequest;
    .end local v2    # "_arg1":Landroid/net/wifi/ISoftApCallback;
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_abe
    sget-object v1, Landroid/net/wifi/SoftApConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SoftApConfiguration;

    .line 2448
    .local v1, "_arg0":Landroid/net/wifi/SoftApConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2449
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->startTetheredHotspot(Landroid/net/wifi/SoftApConfiguration;Ljava/lang/String;)Z

    move-result v3

    .line 2450
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2451
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2452
    goto/16 :goto_1001

    .line 2435
    .end local v1    # "_arg0":Landroid/net/wifi/SoftApConfiguration;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_ad6
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 2437
    .local v1, "_arg0":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2438
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->startSoftAp(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v3

    .line 2439
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2440
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2441
    goto/16 :goto_1001

    .line 2427
    .end local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_aee
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ICoexCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ICoexCallback;

    move-result-object v1

    .line 2428
    .local v1, "_arg0":Landroid/net/wifi/ICoexCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->unregisterCoexCallback(Landroid/net/wifi/ICoexCallback;)V

    .line 2429
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2430
    goto/16 :goto_1001

    .line 2419
    .end local v1    # "_arg0":Landroid/net/wifi/ICoexCallback;
    :pswitch_afe
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/ICoexCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/ICoexCallback;

    move-result-object v1

    .line 2420
    .restart local v1    # "_arg0":Landroid/net/wifi/ICoexCallback;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->registerCoexCallback(Landroid/net/wifi/ICoexCallback;)V

    .line 2421
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2422
    goto/16 :goto_1001

    .line 2409
    .end local v1    # "_arg0":Landroid/net/wifi/ICoexCallback;
    :pswitch_b0e
    sget-object v1, Landroid/net/wifi/CoexUnsafeChannel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    .line 2411
    .local v1, "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/CoexUnsafeChannel;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2412
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setCoexUnsafeChannels(Ljava/util/List;I)V

    .line 2413
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2414
    goto/16 :goto_1001

    .line 2401
    .end local v1    # "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/CoexUnsafeChannel;>;"
    .end local v2    # "_arg1":I
    :pswitch_b20
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isDefaultCoexAlgorithmEnabled()Z

    move-result v1

    .line 2402
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2403
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2404
    goto/16 :goto_1001

    .line 2392
    .end local v1    # "_result":Z
    :pswitch_b2c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2394
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2395
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->updateInterfaceIpState(Ljava/lang/String;I)V

    .line 2396
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2397
    goto/16 :goto_1001

    .line 2382
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    :pswitch_b3c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2384
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2385
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->releaseMulticastLock(Landroid/os/IBinder;Ljava/lang/String;)V

    .line 2386
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2387
    goto/16 :goto_1001

    .line 2368
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_b4c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2370
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2372
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2374
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 2375
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager$Stub;->acquireMulticastLock(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2376
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2377
    goto/16 :goto_1001

    .line 2360
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Ljava/lang/String;
    :pswitch_b64
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isMulticastEnabled()Z

    move-result v1

    .line 2361
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2362
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2363
    goto/16 :goto_1001

    .line 2354
    .end local v1    # "_result":Z
    :pswitch_b70
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->initializeMulticastFiltering()V

    .line 2355
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2356
    goto/16 :goto_1001

    .line 2346
    :pswitch_b78
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2347
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->releaseWifiLock(Landroid/os/IBinder;)Z

    move-result v2

    .line 2348
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2349
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2350
    goto/16 :goto_1001

    .line 2332
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_result":Z
    :pswitch_b88
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2334
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    sget-object v2, Landroid/os/WorkSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/WorkSource;

    .line 2336
    .local v2, "_arg1":Landroid/os/WorkSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2338
    .restart local v3    # "_arg2":Ljava/lang/String;
    sget-object v4, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Bundle;

    .line 2339
    .local v4, "_arg3":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/net/wifi/IWifiManager$Stub;->updateWifiLockWorkSource(Landroid/os/IBinder;Landroid/os/WorkSource;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2340
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2341
    goto/16 :goto_1001

    .line 2313
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":Landroid/os/WorkSource;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/os/Bundle;
    :pswitch_ba8
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2315
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2317
    .local v2, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2319
    .restart local v3    # "_arg2":Ljava/lang/String;
    sget-object v4, Landroid/os/WorkSource;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/WorkSource;

    .line 2321
    .local v4, "_arg3":Landroid/os/WorkSource;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    .line 2323
    .local v5, "_arg4":Ljava/lang/String;
    sget-object v6, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v6}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Bundle;

    .line 2324
    .local v6, "_arg5":Landroid/os/Bundle;
    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/net/wifi/IWifiManager$Stub;->acquireWifiLock(Landroid/os/IBinder;ILjava/lang/String;Landroid/os/WorkSource;Ljava/lang/String;Landroid/os/Bundle;)Z

    move-result v7

    .line 2325
    .local v7, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2326
    invoke-virtual {p3, v7}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2327
    goto/16 :goto_1001

    .line 2305
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":Landroid/os/WorkSource;
    .end local v5    # "_arg4":Ljava/lang/String;
    .end local v6    # "_arg5":Landroid/os/Bundle;
    .end local v7    # "_result":Z
    :pswitch_bd5
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isScanAlwaysAvailable()Z

    move-result v1

    .line 2306
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2307
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2308
    goto/16 :goto_1001

    .line 2296
    .end local v1    # "_result":Z
    :pswitch_be1
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 2298
    .local v1, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2299
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setScanAlwaysAvailable(ZLjava/lang/String;)V

    .line 2300
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2301
    goto/16 :goto_1001

    .line 2287
    .end local v1    # "_arg0":Z
    .end local v2    # "_arg1":Ljava/lang/String;
    :pswitch_bf1
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2288
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getDhcpInfo(Ljava/lang/String;)Landroid/net/DhcpInfo;

    move-result-object v2

    .line 2289
    .local v2, "_result":Landroid/net/DhcpInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2290
    invoke-virtual {p3, v2, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2291
    goto/16 :goto_1001

    .line 2278
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Landroid/net/DhcpInfo;
    :pswitch_c01
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2279
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->isWifiStandardSupported(I)Z

    move-result v2

    .line 2280
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2281
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2282
    goto/16 :goto_1001

    .line 2270
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Z
    :pswitch_c11
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->is60GHzBandSupported()Z

    move-result v1

    .line 2271
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2272
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2273
    goto/16 :goto_1001

    .line 2263
    .end local v1    # "_result":Z
    :pswitch_c1d
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->is6GHzBandSupported()Z

    move-result v1

    .line 2264
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2265
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2266
    goto/16 :goto_1001

    .line 2256
    .end local v1    # "_result":Z
    :pswitch_c29
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->is5GHzBandSupported()Z

    move-result v1

    .line 2257
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2258
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2259
    goto/16 :goto_1001

    .line 2249
    .end local v1    # "_result":Z
    :pswitch_c35
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->is24GHzBandSupported()Z

    move-result v1

    .line 2250
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2251
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2252
    goto/16 :goto_1001

    .line 2242
    .end local v1    # "_result":Z
    :pswitch_c41
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2243
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setDefaultCountryCode(Ljava/lang/String;)V

    .line 2244
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2245
    goto/16 :goto_1001

    .line 2235
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_c4d
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->clearOverrideCountryCode()V

    .line 2236
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2237
    goto/16 :goto_1001

    .line 2228
    :pswitch_c55
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2229
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setOverrideCountryCode(Ljava/lang/String;)V

    .line 2230
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2231
    goto/16 :goto_1001

    .line 2217
    .end local v1    # "_arg0":Ljava/lang/String;
    :pswitch_c61
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2219
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2220
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getCountryCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2221
    .local v3, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2222
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2223
    goto/16 :goto_1001

    .line 2209
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Ljava/lang/String;
    :pswitch_c75
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiNetworkStateChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiNetworkStateChangedListener;

    move-result-object v1

    .line 2210
    .local v1, "_arg0":Landroid/net/wifi/IWifiNetworkStateChangedListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeWifiNetworkStateChangedListener(Landroid/net/wifi/IWifiNetworkStateChangedListener;)V

    .line 2211
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2212
    goto/16 :goto_1001

    .line 2201
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiNetworkStateChangedListener;
    :pswitch_c85
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiNetworkStateChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiNetworkStateChangedListener;

    move-result-object v1

    .line 2202
    .restart local v1    # "_arg0":Landroid/net/wifi/IWifiNetworkStateChangedListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->addWifiNetworkStateChangedListener(Landroid/net/wifi/IWifiNetworkStateChangedListener;)V

    .line 2203
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2204
    goto/16 :goto_1001

    .line 2193
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiNetworkStateChangedListener;
    :pswitch_c95
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;

    move-result-object v1

    .line 2194
    .local v1, "_arg0":Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->unregisterDriverCountryCodeChangedListener(Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;)V

    .line 2195
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2196
    goto/16 :goto_1001

    .line 2181
    .end local v1    # "_arg0":Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;
    :pswitch_ca5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;

    move-result-object v1

    .line 2183
    .restart local v1    # "_arg0":Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2185
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 2186
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->registerDriverCountryCodeChangedListener(Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;Ljava/lang/String;Ljava/lang/String;)V

    .line 2187
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2188
    goto/16 :goto_1001

    .line 2173
    .end local v1    # "_arg0":Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Ljava/lang/String;
    :pswitch_cbd
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiStateChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiStateChangedListener;

    move-result-object v1

    .line 2174
    .local v1, "_arg0":Landroid/net/wifi/IWifiStateChangedListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeWifiStateChangedListener(Landroid/net/wifi/IWifiStateChangedListener;)V

    .line 2175
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2176
    goto/16 :goto_1001

    .line 2165
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiStateChangedListener;
    :pswitch_ccd
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiStateChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiStateChangedListener;

    move-result-object v1

    .line 2166
    .restart local v1    # "_arg0":Landroid/net/wifi/IWifiStateChangedListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->addWifiStateChangedListener(Landroid/net/wifi/IWifiStateChangedListener;)V

    .line 2167
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2168
    goto/16 :goto_1001

    .line 2157
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiStateChangedListener;
    :pswitch_cdd
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->getWifiEnabledState()I

    move-result v1

    .line 2158
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2159
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2160
    goto/16 :goto_1001

    .line 2147
    .end local v1    # "_result":I
    :pswitch_ce9
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2149
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2150
    .local v2, "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setWifiEnabled(Ljava/lang/String;Z)Z

    move-result v3

    .line 2151
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2152
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2153
    goto/16 :goto_1001

    .line 2136
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    .end local v3    # "_result":Z
    :pswitch_cfd
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2138
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2139
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getConnectionInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/net/wifi/WifiInfo;

    move-result-object v3

    .line 2140
    .local v3, "_result":Landroid/net/wifi/WifiInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2141
    invoke-virtual {p3, v3, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2142
    goto/16 :goto_1001

    .line 2127
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Landroid/net/wifi/WifiInfo;
    :pswitch_d11
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2128
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->reassociate(Ljava/lang/String;)Z

    move-result v2

    .line 2129
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2130
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2131
    goto/16 :goto_1001

    .line 2118
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Z
    :pswitch_d21
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2119
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->reconnect(Ljava/lang/String;)Z

    move-result v2

    .line 2120
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2121
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2122
    goto/16 :goto_1001

    .line 2109
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Z
    :pswitch_d31
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2110
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->disconnect(Ljava/lang/String;)Z

    move-result v2

    .line 2111
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2112
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2113
    goto/16 :goto_1001

    .line 2099
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Z
    :pswitch_d41
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 2101
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiSsid;>;"
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/IMacAddressListListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IMacAddressListListener;

    move-result-object v2

    .line 2102
    .local v2, "_arg1":Landroid/net/wifi/IMacAddressListListener;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getBssidBlocklist(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/net/wifi/IMacAddressListListener;)V

    .line 2103
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2104
    goto/16 :goto_1001

    .line 2087
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiSsid;>;"
    .end local v2    # "_arg1":Landroid/net/wifi/IMacAddressListListener;
    :pswitch_d59
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IListListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IListListener;

    move-result-object v1

    .line 2089
    .local v1, "_arg0":Landroid/net/wifi/IListListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2091
    .local v2, "_arg1":Ljava/lang/String;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 2092
    .local v3, "_arg2":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->getChannelData(Landroid/net/wifi/IListListener;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2093
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2094
    goto/16 :goto_1001

    .line 2076
    .end local v1    # "_arg0":Landroid/net/wifi/IListListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Landroid/os/Bundle;
    :pswitch_d75
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2078
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2079
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->getScanResults(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v3

    .line 2080
    .local v3, "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2081
    invoke-virtual {p3, v3, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2082
    goto/16 :goto_1001

    .line 2065
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    :pswitch_d89
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2067
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2068
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->startScan(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 2069
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2070
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2071
    goto/16 :goto_1001

    .line 2055
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_d9d
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2057
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2058
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setPasspointMeteredOverride(Ljava/lang/String;I)V

    .line 2059
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2060
    goto/16 :goto_1001

    .line 2045
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    :pswitch_dad
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2047
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2048
    .local v2, "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setMacRandomizationSettingPasspointEnabled(Ljava/lang/String;Z)V

    .line 2049
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2050
    goto/16 :goto_1001

    .line 2035
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    :pswitch_dbd
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2037
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2038
    .restart local v2    # "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->allowAutojoinPasspoint(Ljava/lang/String;Z)V

    .line 2039
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2040
    goto/16 :goto_1001

    .line 2025
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    :pswitch_dcd
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2027
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2028
    .restart local v2    # "_arg1":Z
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->allowAutojoin(IZ)V

    .line 2029
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2030
    goto/16 :goto_1001

    .line 2017
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    :pswitch_ddd
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IBooleanListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IBooleanListener;

    move-result-object v1

    .line 2018
    .local v1, "_arg0":Landroid/net/wifi/IBooleanListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->queryAutojoinGlobal(Landroid/net/wifi/IBooleanListener;)V

    .line 2019
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2020
    goto/16 :goto_1001

    .line 2005
    .end local v1    # "_arg0":Landroid/net/wifi/IBooleanListener;
    :pswitch_ded
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 2007
    .local v1, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2009
    .local v2, "_arg1":Ljava/lang/String;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 2010
    .local v3, "_arg2":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->allowAutojoinGlobal(ZLjava/lang/String;Landroid/os/Bundle;)V

    .line 2011
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2012
    goto/16 :goto_1001

    .line 1994
    .end local v1    # "_arg0":Z
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Landroid/os/Bundle;
    :pswitch_e05
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1996
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1997
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->disableNetwork(ILjava/lang/String;)Z

    move-result v3

    .line 1998
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1999
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2000
    goto/16 :goto_1001

    .line 1981
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_e19
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1983
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 1985
    .local v2, "_arg1":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1986
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->enableNetwork(IZLjava/lang/String;)Z

    move-result v4

    .line 1987
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1988
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1989
    goto/16 :goto_1001

    .line 1972
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Z
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_result":Z
    :pswitch_e31
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1973
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->removeNonCallerConfiguredNetworks(Ljava/lang/String;)Z

    move-result v2

    .line 1974
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1975
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1976
    goto/16 :goto_1001

    .line 1961
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Z
    :pswitch_e41
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1963
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1964
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removeNetwork(ILjava/lang/String;)Z

    move-result v3

    .line 1965
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1966
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1967
    goto/16 :goto_1001

    .line 1952
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_e55
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1953
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->matchProviderWithCurrentNetwork(Ljava/lang/String;)I

    move-result v2

    .line 1954
    .local v2, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1955
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1956
    goto/16 :goto_1001

    .line 1942
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":I
    :pswitch_e65
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    .line 1944
    .local v1, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1945
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->queryPasspointIcon(JLjava/lang/String;)V

    .line 1946
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1947
    goto/16 :goto_1001

    .line 1933
    .end local v1    # "_arg0":J
    .end local v3    # "_arg1":Ljava/lang/String;
    :pswitch_e75
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;

    .line 1934
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getWifiConfigsForPasspointProfiles(Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v2

    .line 1935
    .local v2, "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1936
    invoke-virtual {p3, v2, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1937
    goto/16 :goto_1001

    .line 1924
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/StringParceledListSlice;
    .end local v2    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    :pswitch_e89
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1925
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getPasspointConfigurations(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v2

    .line 1926
    .local v2, "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/hotspot2/PasspointConfiguration;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1927
    invoke-virtual {p3, v2, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1928
    goto/16 :goto_1001

    .line 1913
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/hotspot2/PasspointConfiguration;>;"
    :pswitch_e99
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1915
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1916
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->removePasspointConfiguration(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 1917
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1918
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1919
    goto/16 :goto_1001

    .line 1902
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_ead
    sget-object v1, Landroid/net/wifi/hotspot2/PasspointConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1904
    .local v1, "_arg0":Landroid/net/wifi/hotspot2/PasspointConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1905
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->addOrUpdatePasspointConfiguration(Landroid/net/wifi/hotspot2/PasspointConfiguration;Ljava/lang/String;)Z

    move-result v3

    .line 1906
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1907
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1908
    goto/16 :goto_1001

    .line 1891
    .end local v1    # "_arg0":Landroid/net/wifi/hotspot2/PasspointConfiguration;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_ec5
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 1893
    .local v1, "_arg0":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1894
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->addOrUpdateNetworkPrivileged(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/wifi/WifiManager$AddNetworkResult;

    move-result-object v3

    .line 1895
    .local v3, "_result":Landroid/net/wifi/WifiManager$AddNetworkResult;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1896
    invoke-virtual {p3, v3, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1897
    goto/16 :goto_1001

    .line 1878
    .end local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_result":Landroid/net/wifi/WifiManager$AddNetworkResult;
    :pswitch_edd
    sget-object v1, Landroid/net/wifi/WifiConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 1880
    .restart local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1882
    .restart local v2    # "_arg1":Ljava/lang/String;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 1883
    .local v3, "_arg2":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Landroid/os/Bundle;)I

    move-result v4

    .line 1884
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1885
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 1886
    goto/16 :goto_1001

    .line 1869
    .end local v1    # "_arg0":Landroid/net/wifi/WifiConfiguration;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Landroid/os/Bundle;
    .end local v4    # "_result":I
    :pswitch_efd
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 1870
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/hotspot2/OsuProvider;>;"
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getMatchingPasspointConfigsForOsuProviders(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Ljava/util/Map;

    move-result-object v2

    .line 1871
    .local v2, "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1872
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 1873
    goto/16 :goto_1001

    .line 1860
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/hotspot2/OsuProvider;>;"
    .end local v2    # "_result":Ljava/util/Map;
    :pswitch_f11
    sget-object v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 1861
    .local v1, "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getMatchingOsuProviders(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)Ljava/util/Map;

    move-result-object v2

    .line 1862
    .restart local v2    # "_result":Ljava/util/Map;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1863
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 1864
    goto/16 :goto_1001

    .line 1851
    .end local v1    # "_arg0":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/ScanResult;>;"
    .end local v2    # "_result":Ljava/util/Map;
    :pswitch_f25
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1852
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getSsidsAllowlist(Ljava/lang/String;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v2

    .line 1853
    .local v2, "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1854
    invoke-virtual {p3, v2, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1855
    goto/16 :goto_1001

    .line 1841
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    :pswitch_f35
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1843
    .restart local v1    # "_arg0":Ljava/lang/String;
    sget-object v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->CREATOR:Landroid/os/Parcelable$ClassLoaderCreator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    .line 1844
    .local v2, "_arg1":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiSsid;>;"
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setSsidsAllowlist(Ljava/lang/String;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V

    .line 1845
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1846
    goto/16 :goto_1001

    .line 1828
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiSsid;>;"
    :pswitch_f49
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1830
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1832
    .local v2, "_arg1":Ljava/lang/String;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 1833
    .restart local v3    # "_arg2":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->getPrivilegedConnectedNetwork(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    .line 1834
    .local v4, "_result":Landroid/net/wifi/WifiConfiguration;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1835
    invoke-virtual {p3, v4, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1836
    goto/16 :goto_1001

    .line 1815
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Landroid/os/Bundle;
    .end local v4    # "_result":Landroid/net/wifi/WifiConfiguration;
    :pswitch_f65
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1817
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1819
    .restart local v2    # "_arg1":Ljava/lang/String;
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 1820
    .restart local v3    # "_arg2":Landroid/os/Bundle;
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->getPrivilegedConfiguredNetworks(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v4

    .line 1821
    .local v4, "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1822
    invoke-virtual {p3, v4, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1823
    goto/16 :goto_1001

    .line 1802
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Landroid/os/Bundle;
    .end local v4    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    :pswitch_f81
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 1804
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 1806
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    .line 1807
    .local v3, "_arg2":Z
    invoke-virtual {p0, v1, v2, v3}, Landroid/net/wifi/IWifiManager$Stub;->getConfiguredNetworks(Ljava/lang/String;Ljava/lang/String;Z)Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    move-result-object v4

    .line 1808
    .restart local v4    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1809
    invoke-virtual {p3, v4, v10}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1810
    goto :goto_1001

    .line 1794
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":Z
    .end local v4    # "_result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    :pswitch_f98
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1795
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setOneShotScreenOnConnectivityScanDelayMillis(I)V

    .line 1796
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1797
    goto :goto_1001

    .line 1784
    .end local v1    # "_arg0":I
    :pswitch_fa3
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 1786
    .local v1, "_arg0":[I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 1787
    .local v2, "_arg1":[I
    invoke-virtual {p0, v1, v2}, Landroid/net/wifi/IWifiManager$Stub;->setScreenOnScanSchedule([I[I)V

    .line 1788
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1789
    goto :goto_1001

    .line 1776
    .end local v1    # "_arg0":[I
    .end local v2    # "_arg1":[I
    :pswitch_fb2
    invoke-virtual {p0}, Landroid/net/wifi/IWifiManager$Stub;->isThirdPartyAppEnablingWifiConfirmationDialogEnabled()Z

    move-result v1

    .line 1777
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1778
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1779
    goto :goto_1001

    .line 1769
    .end local v1    # "_result":Z
    :pswitch_fbd
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1770
    .local v1, "_arg0":Z
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setThirdPartyAppEnablingWifiConfirmationDialogEnabled(Z)V

    .line 1771
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1772
    goto :goto_1001

    .line 1761
    .end local v1    # "_arg0":Z
    :pswitch_fc8
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IWifiNetworkSelectionConfigListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IWifiNetworkSelectionConfigListener;

    move-result-object v1

    .line 1762
    .local v1, "_arg0":Landroid/net/wifi/IWifiNetworkSelectionConfigListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getNetworkSelectionConfig(Landroid/net/wifi/IWifiNetworkSelectionConfigListener;)V

    .line 1763
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1764
    goto :goto_1001

    .line 1753
    .end local v1    # "_arg0":Landroid/net/wifi/IWifiNetworkSelectionConfigListener;
    :pswitch_fd7
    sget-object v1, Landroid/net/wifi/WifiNetworkSelectionConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiNetworkSelectionConfig;

    .line 1754
    .local v1, "_arg0":Landroid/net/wifi/WifiNetworkSelectionConfig;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->setNetworkSelectionConfig(Landroid/net/wifi/WifiNetworkSelectionConfig;)V

    .line 1755
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1756
    goto :goto_1001

    .line 1746
    .end local v1    # "_arg0":Landroid/net/wifi/WifiNetworkSelectionConfig;
    :pswitch_fe6
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/IOnWifiActivityEnergyInfoListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/wifi/IOnWifiActivityEnergyInfoListener;

    move-result-object v1

    .line 1747
    .local v1, "_arg0":Landroid/net/wifi/IOnWifiActivityEnergyInfoListener;
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->getWifiActivityEnergyInfoAsync(Landroid/net/wifi/IOnWifiActivityEnergyInfoListener;)V

    .line 1748
    goto :goto_1001

    .line 1737
    .end local v1    # "_arg0":Landroid/net/wifi/IOnWifiActivityEnergyInfoListener;
    :pswitch_ff2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1738
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/net/wifi/IWifiManager$Stub;->isFeatureSupported(I)Z

    move-result v2

    .line 1739
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1740
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1741
    nop

    .line 3866
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Z
    :goto_1001
    return v10

    :pswitch_data_1002
    .packed-switch 0x1
        :pswitch_ff2
        :pswitch_fe6
        :pswitch_fd7
        :pswitch_fc8
        :pswitch_fbd
        :pswitch_fb2
        :pswitch_fa3
        :pswitch_f98
        :pswitch_f81
        :pswitch_f65
        :pswitch_f49
        :pswitch_f35
        :pswitch_f25
        :pswitch_f11
        :pswitch_efd
        :pswitch_edd
        :pswitch_ec5
        :pswitch_ead
        :pswitch_e99
        :pswitch_e89
        :pswitch_e75
        :pswitch_e65
        :pswitch_e55
        :pswitch_e41
        :pswitch_e31
        :pswitch_e19
        :pswitch_e05
        :pswitch_ded
        :pswitch_ddd
        :pswitch_dcd
        :pswitch_dbd
        :pswitch_dad
        :pswitch_d9d
        :pswitch_d89
        :pswitch_d75
        :pswitch_d59
        :pswitch_d41
        :pswitch_d31
        :pswitch_d21
        :pswitch_d11
        :pswitch_cfd
        :pswitch_ce9
        :pswitch_cdd
        :pswitch_ccd
        :pswitch_cbd
        :pswitch_ca5
        :pswitch_c95
        :pswitch_c85
        :pswitch_c75
        :pswitch_c61
        :pswitch_c55
        :pswitch_c4d
        :pswitch_c41
        :pswitch_c35
        :pswitch_c29
        :pswitch_c1d
        :pswitch_c11
        :pswitch_c01
        :pswitch_bf1
        :pswitch_be1
        :pswitch_bd5
        :pswitch_ba8
        :pswitch_b88
        :pswitch_b78
        :pswitch_b70
        :pswitch_b64
        :pswitch_b4c
        :pswitch_b3c
        :pswitch_b2c
        :pswitch_b20
        :pswitch_b0e
        :pswitch_afe
        :pswitch_aee
        :pswitch_ad6
        :pswitch_abe
        :pswitch_aa2
        :pswitch_a96
        :pswitch_a82
        :pswitch_a51
        :pswitch_a49
        :pswitch_a31
        :pswitch_a19
        :pswitch_a09
        :pswitch_a01
        :pswitch_9f5
        :pswitch_9e9
        :pswitch_9dd
        :pswitch_9cd
        :pswitch_9b5
        :pswitch_99d
        :pswitch_98d
        :pswitch_975
        :pswitch_965
        :pswitch_94d
        :pswitch_93d
        :pswitch_92d
        :pswitch_91d
        :pswitch_911
        :pswitch_905
        :pswitch_8f9
        :pswitch_8e9
        :pswitch_8dd
        :pswitch_8d1
        :pswitch_8c5
        :pswitch_8b9
        :pswitch_8ad
        :pswitch_89d
        :pswitch_88d
        :pswitch_875
        :pswitch_865
        :pswitch_855
        :pswitch_845
        :pswitch_835
        :pswitch_825
        :pswitch_815
        :pswitch_805
        :pswitch_7f5
        :pswitch_7e5
        :pswitch_7d5
        :pswitch_7b9
        :pswitch_79d
        :pswitch_78d
        :pswitch_781
        :pswitch_775
        :pswitch_750
        :pswitch_738
        :pswitch_71c
        :pswitch_714
        :pswitch_700
        :pswitch_6da
        :pswitch_6c1
        :pswitch_6b0
        :pswitch_6a0
        :pswitch_690
        :pswitch_678
        :pswitch_664
        :pswitch_64c
        :pswitch_638
        :pswitch_624
        :pswitch_610
        :pswitch_600
        :pswitch_5ec
        :pswitch_5d4
        :pswitch_5cc
        :pswitch_5a5
        :pswitch_591
        :pswitch_589
        :pswitch_575
        :pswitch_551
        :pswitch_545
        :pswitch_539
        :pswitch_525
        :pswitch_519
        :pswitch_50d
        :pswitch_501
        :pswitch_4f9
        :pswitch_4e9
        :pswitch_4d9
        :pswitch_4c5
        :pswitch_4b1
        :pswitch_4a1
        :pswitch_491
        :pswitch_489
        :pswitch_475
        :pswitch_461
        :pswitch_455
        :pswitch_445
        :pswitch_435
        :pswitch_429
        :pswitch_404
        :pswitch_3f8
        :pswitch_3ec
        :pswitch_3e0
        :pswitch_3d0
        :pswitch_3c4
        :pswitch_3b0
        :pswitch_3a4
        :pswitch_390
        :pswitch_380
        :pswitch_364
        :pswitch_350
        :pswitch_334
        :pswitch_328
        :pswitch_308
        :pswitch_2f8
        :pswitch_2ec
        :pswitch_2e0
        :pswitch_2d0
        :pswitch_2bc
        :pswitch_2ac
        :pswitch_29c
        :pswitch_28c
        :pswitch_274
        :pswitch_25c
        :pswitch_244
        :pswitch_238
        :pswitch_228
        :pswitch_218
        :pswitch_210
        :pswitch_200
        :pswitch_1ec
        :pswitch_1d4
        :pswitch_1c0
        :pswitch_1ac
        :pswitch_194
        :pswitch_174
        :pswitch_158
        :pswitch_144
        :pswitch_138
        :pswitch_128
        :pswitch_118
        :pswitch_10c
        :pswitch_100
        :pswitch_ec
        :pswitch_d4
        :pswitch_c0
        :pswitch_9f
        :pswitch_87
        :pswitch_7b
        :pswitch_6f
        :pswitch_57
        :pswitch_4b
        :pswitch_3f
        :pswitch_2f
        :pswitch_1f
    .end packed-switch
.end method
