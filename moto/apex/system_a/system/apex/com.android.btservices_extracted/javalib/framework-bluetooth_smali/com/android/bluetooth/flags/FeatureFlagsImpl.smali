.class public final Lcom/android/bluetooth/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/bluetooth/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public greylist a2dpConcurrentSourceSink()Z
    .registers 2

    .line 10
    const/4 v0, 0x1

    return v0
.end method

.method public greylist a2dpOffloadCodecExtensibility()Z
    .registers 2

    .line 17
    const/4 v0, 0x1

    return v0
.end method

.method public greylist airplaneRessourcesInApp()Z
    .registers 2

    .line 24
    const/4 v0, 0x0

    return v0
.end method

.method public greylist allowSwitchingHidAndHogp()Z
    .registers 2

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public greylist apiGetConnectionStateSyncOnMain()Z
    .registers 2

    .line 38
    const/4 v0, 0x0

    return v0
.end method

.method public greylist apiGetConnectionStateUsingIdentityAddress()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public greylist ashaAsrc()Z
    .registers 2

    .line 52
    const/4 v0, 0x1

    return v0
.end method

.method public greylist asymmetricPhyForUnidirectionalCis()Z
    .registers 2

    .line 59
    const/4 v0, 0x1

    return v0
.end method

.method public greylist audioPortBinderInheritRt()Z
    .registers 2

    .line 66
    const/4 v0, 0x0

    return v0
.end method

.method public greylist audioRoutingCentralization()Z
    .registers 2

    .line 73
    const/4 v0, 0x0

    return v0
.end method

.method public greylist autoConnectOnHfpWhenNoA2dpDevice()Z
    .registers 2

    .line 80
    const/4 v0, 0x1

    return v0
.end method

.method public greylist autoConnectOnMultipleHfpWhenNoA2dpDevice()Z
    .registers 2

    .line 87
    const/4 v0, 0x0

    return v0
.end method

.method public greylist autoOnFeature()Z
    .registers 2

    .line 94
    const/4 v0, 0x1

    return v0
.end method

.method public greylist bleContextMapRemoveFix()Z
    .registers 2

    .line 101
    const/4 v0, 0x0

    return v0
.end method

.method public greylist bleScanAdvMetricsRedesign()Z
    .registers 2

    .line 108
    const/4 v0, 0x0

    return v0
.end method

.method public greylist brcmBetterLeScanParams()Z
    .registers 2

    .line 115
    const/4 v0, 0x0

    return v0
.end method

.method public greylist breakUhidPollingEarly()Z
    .registers 2

    .line 122
    const/4 v0, 0x1

    return v0
.end method

.method public greylist btSocketApiL2capCid()Z
    .registers 2

    .line 129
    const/4 v0, 0x0

    return v0
.end method

.method public greylist btSystemContextReport()Z
    .registers 2

    .line 136
    const/4 v0, 0x1

    return v0
.end method

.method public greylist btaDmDeferDeviceDiscoveryStateChangeUntilRnrComplete()Z
    .registers 2

    .line 143
    const/4 v0, 0x0

    return v0
.end method

.method public greylist btaDmDiscStuckInCancellingFix()Z
    .registers 2

    .line 150
    const/4 v0, 0x1

    return v0
.end method

.method public greylist channelSounding()Z
    .registers 2

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method public greylist channelSoundingInStack()Z
    .registers 2

    .line 164
    const/4 v0, 0x0

    return v0
.end method

.method public greylist clearCollisionStateOnPairingComplete()Z
    .registers 2

    .line 171
    const/4 v0, 0x0

    return v0
.end method

.method public greylist closeRfcommInsteadOfReset()Z
    .registers 2

    .line 178
    const/4 v0, 0x1

    return v0
.end method

.method public greylist connectHidAfterServiceDiscovery()Z
    .registers 2

    .line 185
    const/4 v0, 0x1

    return v0
.end method

.method public greylist correctBondTypeOfLoadedDevices()Z
    .registers 2

    .line 192
    const/4 v0, 0x1

    return v0
.end method

.method public greylist delayBondingWhenBusy()Z
    .registers 2

    .line 199
    const/4 v0, 0x1

    return v0
.end method

.method public greylist divideLongSingleGapData()Z
    .registers 2

    .line 206
    const/4 v0, 0x1

    return v0
.end method

.method public greylist dumpsysUsePassedInFd()Z
    .registers 2

    .line 213
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableSniffOffload()Z
    .registers 2

    .line 220
    const/4 v0, 0x0

    return v0
.end method

.method public greylist encryptedAdvertisingData()Z
    .registers 2

    .line 227
    const/4 v0, 0x0

    return v0
.end method

.method public greylist enumerateGattErrors()Z
    .registers 2

    .line 234
    const/4 v0, 0x1

    return v0
.end method

.method public greylist fastBindToApp()Z
    .registers 2

    .line 241
    const/4 v0, 0x0

    return v0
.end method

.method public greylist fixLeOobPairingBypass()Z
    .registers 2

    .line 248
    const/4 v0, 0x1

    return v0
.end method

.method public greylist fixLePairingPasskeyEntryBypass()Z
    .registers 2

    .line 255
    const/4 v0, 0x1

    return v0
.end method

.method public greylist fixNonconnectableScannableAdvertisement()Z
    .registers 2

    .line 262
    const/4 v0, 0x1

    return v0
.end method

.method public greylist fixPairingFailureReasonFromRemote()Z
    .registers 2

    .line 269
    const/4 v0, 0x1

    return v0
.end method

.method public greylist forceBredrForSdpRetry()Z
    .registers 2

    .line 276
    const/4 v0, 0x1

    return v0
.end method

.method public greylist gattCleanupRestrictedHandles()Z
    .registers 2

    .line 283
    const/4 v0, 0x1

    return v0
.end method

.method public greylist gattDropAclOnOutOfResourcesFix()Z
    .registers 2

    .line 290
    const/4 v0, 0x1

    return v0
.end method

.method public greylist gattFixDeviceBusy()Z
    .registers 2

    .line 297
    const/4 v0, 0x1

    return v0
.end method

.method public greylist gattReconnectOnBtOnFix()Z
    .registers 2

    .line 304
    const/4 v0, 0x1

    return v0
.end method

.method public greylist gdxDeviceDiscovery()Z
    .registers 2

    .line 311
    const/4 v0, 0x0

    return v0
.end method

.method public greylist gdxServiceDiscovery()Z
    .registers 2

    .line 318
    const/4 v0, 0x0

    return v0
.end method

.method public greylist getAddressTypeApi()Z
    .registers 2

    .line 325
    const/4 v0, 0x1

    return v0
.end method

.method public greylist handleDeliverySendingFailureEvents()Z
    .registers 2

    .line 332
    const/4 v0, 0x0

    return v0
.end method

.method public greylist hfpCodecAptxVoice()Z
    .registers 2

    .line 339
    const/4 v0, 0x1

    return v0
.end method

.method public greylist higherL2capFlushThreshold()Z
    .registers 2

    .line 346
    const/4 v0, 0x0

    return v0
.end method

.method public greylist identityAddressNullIfUnknown()Z
    .registers 2

    .line 353
    const/4 v0, 0x0

    return v0
.end method

.method public greylist ignoreBondTypeForLe()Z
    .registers 2

    .line 360
    const/4 v0, 0x1

    return v0
.end method

.method public greylist isScoManagedByAudio()Z
    .registers 2

    .line 367
    const/4 v0, 0x0

    return v0
.end method

.method public greylist keepStoppedMediaBrowserService()Z
    .registers 2

    .line 374
    const/4 v0, 0x1

    return v0
.end method

.method public greylist keyMissingBroadcast()Z
    .registers 2

    .line 381
    const/4 v0, 0x1

    return v0
.end method

.method public greylist l2capPCcbCheckRewrite()Z
    .registers 2

    .line 388
    const/4 v0, 0x0

    return v0
.end method

.method public greylist l2capTxCompleteCbInfo()Z
    .registers 2

    .line 395
    const/4 v0, 0x0

    return v0
.end method

.method public greylist leAudioDevTypeDetectionFix()Z
    .registers 2

    .line 402
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leAudioFastBondParams()Z
    .registers 2

    .line 409
    const/4 v0, 0x1

    return v0
.end method

.method public greylist lePeriodicScanningReassembler()Z
    .registers 2

    .line 416
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leScanFixRemoteException()Z
    .registers 2

    .line 423
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leScanParametersFix()Z
    .registers 2

    .line 430
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioActiveDeviceManagerGroupHandlingFix()Z
    .registers 2

    .line 437
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioAddSamplingFrequencies()Z
    .registers 2

    .line 444
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioAllowLeaudioOnlyDevices()Z
    .registers 2

    .line 451
    const/4 v0, 0x0

    return v0
.end method

.method public greylist leaudioApiSynchronizedBlockFix()Z
    .registers 2

    .line 458
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioBroadcastAudioHandoverPolicies()Z
    .registers 2

    .line 465
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioBroadcastExtractPeriodicScannerFromStateMachine()Z
    .registers 2

    .line 472
    const/4 v0, 0x0

    return v0
.end method

.method public greylist leaudioBroadcastFeatureSupport()Z
    .registers 2

    .line 479
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioBroadcastMonitorSourceSyncStatus()Z
    .registers 2

    .line 486
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioBroadcastVolumeControlForConnectedDevices()Z
    .registers 2

    .line 493
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioCallbackOnGroupStreamStatus()Z
    .registers 2

    .line 500
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioCodecConfigCallbackOrderFix()Z
    .registers 2

    .line 507
    const/4 v0, 0x0

    return v0
.end method

.method public greylist leaudioDynamicSpatialAudio()Z
    .registers 2

    .line 514
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioEnableHealthBasedActions()Z
    .registers 2

    .line 521
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioHalClientAsrc()Z
    .registers 2

    .line 528
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioMcsTbsAuthorizationRebondFix()Z
    .registers 2

    .line 535
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioMulticodecAidlSupport()Z
    .registers 2

    .line 542
    const/4 v0, 0x0

    return v0
.end method

.method public greylist leaudioMultipleVocsInstancesApi()Z
    .registers 2

    .line 549
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioStartStreamRaceFix()Z
    .registers 2

    .line 556
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioUnicastInactivateDeviceBasedOnContext()Z
    .registers 2

    .line 563
    const/4 v0, 0x1

    return v0
.end method

.method public greylist leaudioVolumeChangeOnRingtoneFix()Z
    .registers 2

    .line 570
    const/4 v0, 0x1

    return v0
.end method

.method public greylist loadDidConfigFromSysprops()Z
    .registers 2

    .line 577
    const/4 v0, 0x1

    return v0
.end method

.method public greylist mapLimitNotification()Z
    .registers 2

    .line 584
    const/4 v0, 0x0

    return v0
.end method

.method public greylist metadataApiInactiveAudioDeviceUponConnection()Z
    .registers 2

    .line 591
    const/4 v0, 0x1

    return v0
.end method

.method public greylist mfiHasUuid()Z
    .registers 2

    .line 598
    const/4 v0, 0x1

    return v0
.end method

.method public greylist nrpaNonConnectableAdv()Z
    .registers 2

    .line 605
    const/4 v0, 0x0

    return v0
.end method

.method public greylist oppFixMultipleNotificationsIssues()Z
    .registers 2

    .line 612
    const/4 v0, 0x1

    return v0
.end method

.method public greylist oppServiceFixIndexOutOfBoundsExceptionInUpdateThread()Z
    .registers 2

    .line 619
    const/4 v0, 0x0

    return v0
.end method

.method public greylist oppStartActivityDirectlyFromNotification()Z
    .registers 2

    .line 626
    const/4 v0, 0x1

    return v0
.end method

.method public greylist phyToNative()Z
    .registers 2

    .line 633
    const/4 v0, 0x0

    return v0
.end method

.method public greylist pretendNetworkService()Z
    .registers 2

    .line 640
    const/4 v0, 0x1

    return v0
.end method

.method public greylist removeBondWithAddressMap()Z
    .registers 2

    .line 647
    const/4 v0, 0x0

    return v0
.end method

.method public greylist reportVscDataFromTheGdController()Z
    .registers 2

    .line 654
    const/4 v0, 0x1

    return v0
.end method

.method public greylist resetPairingOnlyForRelatedServiceDiscovery()Z
    .registers 2

    .line 661
    const/4 v0, 0x1

    return v0
.end method

.method public greylist retryEscoWithZeroRetransmissionEffort()Z
    .registers 2

    .line 668
    const/4 v0, 0x0

    return v0
.end method

.method public greylist rfcommAlwaysUseMitm()Z
    .registers 2

    .line 675
    const/4 v0, 0x0

    return v0
.end method

.method public greylist rnrCancelBeforeEventRace()Z
    .registers 2

    .line 682
    const/4 v0, 0x1

    return v0
.end method

.method public greylist rnrPresentDuringServiceDiscovery()Z
    .registers 2

    .line 689
    const/4 v0, 0x1

    return v0
.end method

.method public greylist runBleAudioTicksInWorkerThread()Z
    .registers 2

    .line 696
    const/4 v0, 0x0

    return v0
.end method

.method public greylist scanManagerRefactor()Z
    .registers 2

    .line 703
    const/4 v0, 0x0

    return v0
.end method

.method public greylist scanTimeoutReset()Z
    .registers 2

    .line 710
    const/4 v0, 0x0

    return v0
.end method

.method public greylist settingsCanControlHapPreset()Z
    .registers 2

    .line 717
    const/4 v0, 0x1

    return v0
.end method

.method public greylist skipUnknownRobustCaching()Z
    .registers 2

    .line 724
    const/4 v0, 0x0

    return v0
.end method

.method public greylist stackSdpDetectNilPropertyType()Z
    .registers 2

    .line 731
    const/4 v0, 0x0

    return v0
.end method

.method public greylist supportExclusiveManager()Z
    .registers 2

    .line 738
    const/4 v0, 0x1

    return v0
.end method

.method public greylist supportMetadataDeviceTypesApis()Z
    .registers 2

    .line 745
    const/4 v0, 0x0

    return v0
.end method

.method public greylist synchronousBtaSec()Z
    .registers 2

    .line 752
    const/4 v0, 0x1

    return v0
.end method

.method public greylist systemServerMessenger()Z
    .registers 2

    .line 759
    const/4 v0, 0x0

    return v0
.end method

.method public greylist unixFileSocketCreationFailure()Z
    .registers 2

    .line 766
    const/4 v0, 0x1

    return v0
.end method

.method public greylist useDspCodecWhenControllerDoesNotSupport()Z
    .registers 2

    .line 773
    const/4 v0, 0x1

    return v0
.end method

.method public greylist useEntireMessageHandle()Z
    .registers 2

    .line 780
    const/4 v0, 0x0

    return v0
.end method

.method public greylist useLeShimConnectionMapGuard()Z
    .registers 2

    .line 787
    const/4 v0, 0x0

    return v0
.end method

.method public greylist useNewAirplaneMode()Z
    .registers 2

    .line 794
    const/4 v0, 0x0

    return v0
.end method

.method public greylist useNewSatelliteMode()Z
    .registers 2

    .line 801
    const/4 v0, 0x0

    return v0
.end method

.method public greylist vcpMuteUnmute()Z
    .registers 2

    .line 808
    const/4 v0, 0x0

    return v0
.end method
