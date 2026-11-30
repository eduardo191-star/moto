.class public interface abstract Lcom/android/bluetooth/flags/FeatureFlags;
.super Ljava/lang/Object;
.source "FeatureFlags.java"


# virtual methods
.method public abstract greylist a2dpConcurrentSourceSink()Z
.end method

.method public abstract greylist a2dpOffloadCodecExtensibility()Z
.end method

.method public abstract greylist airplaneRessourcesInApp()Z
.end method

.method public abstract greylist allowSwitchingHidAndHogp()Z
.end method

.method public abstract greylist apiGetConnectionStateSyncOnMain()Z
.end method

.method public abstract greylist apiGetConnectionStateUsingIdentityAddress()Z
.end method

.method public abstract greylist ashaAsrc()Z
.end method

.method public abstract greylist asymmetricPhyForUnidirectionalCis()Z
.end method

.method public abstract greylist audioPortBinderInheritRt()Z
.end method

.method public abstract greylist audioRoutingCentralization()Z
.end method

.method public abstract greylist autoConnectOnHfpWhenNoA2dpDevice()Z
.end method

.method public abstract greylist autoConnectOnMultipleHfpWhenNoA2dpDevice()Z
.end method

.method public abstract greylist autoOnFeature()Z
.end method

.method public abstract greylist bleContextMapRemoveFix()Z
.end method

.method public abstract greylist bleScanAdvMetricsRedesign()Z
.end method

.method public abstract greylist brcmBetterLeScanParams()Z
.end method

.method public abstract greylist breakUhidPollingEarly()Z
.end method

.method public abstract greylist btSocketApiL2capCid()Z
.end method

.method public abstract greylist btSystemContextReport()Z
.end method

.method public abstract greylist btaDmDeferDeviceDiscoveryStateChangeUntilRnrComplete()Z
.end method

.method public abstract greylist btaDmDiscStuckInCancellingFix()Z
.end method

.method public abstract greylist channelSounding()Z
.end method

.method public abstract greylist channelSoundingInStack()Z
.end method

.method public abstract greylist clearCollisionStateOnPairingComplete()Z
.end method

.method public abstract greylist closeRfcommInsteadOfReset()Z
.end method

.method public abstract greylist connectHidAfterServiceDiscovery()Z
.end method

.method public abstract greylist correctBondTypeOfLoadedDevices()Z
.end method

.method public abstract greylist delayBondingWhenBusy()Z
.end method

.method public abstract greylist divideLongSingleGapData()Z
.end method

.method public abstract greylist dumpsysUsePassedInFd()Z
.end method

.method public abstract greylist enableSniffOffload()Z
.end method

.method public abstract greylist encryptedAdvertisingData()Z
.end method

.method public abstract greylist enumerateGattErrors()Z
.end method

.method public abstract greylist fastBindToApp()Z
.end method

.method public abstract greylist fixLeOobPairingBypass()Z
.end method

.method public abstract greylist fixLePairingPasskeyEntryBypass()Z
.end method

.method public abstract greylist fixNonconnectableScannableAdvertisement()Z
.end method

.method public abstract greylist fixPairingFailureReasonFromRemote()Z
.end method

.method public abstract greylist forceBredrForSdpRetry()Z
.end method

.method public abstract greylist gattCleanupRestrictedHandles()Z
.end method

.method public abstract greylist gattDropAclOnOutOfResourcesFix()Z
.end method

.method public abstract greylist gattFixDeviceBusy()Z
.end method

.method public abstract greylist gattReconnectOnBtOnFix()Z
.end method

.method public abstract greylist gdxDeviceDiscovery()Z
.end method

.method public abstract greylist gdxServiceDiscovery()Z
.end method

.method public abstract greylist getAddressTypeApi()Z
.end method

.method public abstract greylist handleDeliverySendingFailureEvents()Z
.end method

.method public abstract greylist hfpCodecAptxVoice()Z
.end method

.method public abstract greylist higherL2capFlushThreshold()Z
.end method

.method public abstract greylist identityAddressNullIfUnknown()Z
.end method

.method public abstract greylist ignoreBondTypeForLe()Z
.end method

.method public abstract greylist isScoManagedByAudio()Z
.end method

.method public abstract greylist keepStoppedMediaBrowserService()Z
.end method

.method public abstract greylist keyMissingBroadcast()Z
.end method

.method public abstract greylist l2capPCcbCheckRewrite()Z
.end method

.method public abstract greylist l2capTxCompleteCbInfo()Z
.end method

.method public abstract greylist leAudioDevTypeDetectionFix()Z
.end method

.method public abstract greylist leAudioFastBondParams()Z
.end method

.method public abstract greylist lePeriodicScanningReassembler()Z
.end method

.method public abstract greylist leScanFixRemoteException()Z
.end method

.method public abstract greylist leScanParametersFix()Z
.end method

.method public abstract greylist leaudioActiveDeviceManagerGroupHandlingFix()Z
.end method

.method public abstract greylist leaudioAddSamplingFrequencies()Z
.end method

.method public abstract greylist leaudioAllowLeaudioOnlyDevices()Z
.end method

.method public abstract greylist leaudioApiSynchronizedBlockFix()Z
.end method

.method public abstract greylist leaudioBroadcastAudioHandoverPolicies()Z
.end method

.method public abstract greylist leaudioBroadcastExtractPeriodicScannerFromStateMachine()Z
.end method

.method public abstract greylist leaudioBroadcastFeatureSupport()Z
.end method

.method public abstract greylist leaudioBroadcastMonitorSourceSyncStatus()Z
.end method

.method public abstract greylist leaudioBroadcastVolumeControlForConnectedDevices()Z
.end method

.method public abstract greylist leaudioCallbackOnGroupStreamStatus()Z
.end method

.method public abstract greylist leaudioCodecConfigCallbackOrderFix()Z
.end method

.method public abstract greylist leaudioDynamicSpatialAudio()Z
.end method

.method public abstract greylist leaudioEnableHealthBasedActions()Z
.end method

.method public abstract greylist leaudioHalClientAsrc()Z
.end method

.method public abstract greylist leaudioMcsTbsAuthorizationRebondFix()Z
.end method

.method public abstract greylist leaudioMulticodecAidlSupport()Z
.end method

.method public abstract greylist leaudioMultipleVocsInstancesApi()Z
.end method

.method public abstract greylist leaudioStartStreamRaceFix()Z
.end method

.method public abstract greylist leaudioUnicastInactivateDeviceBasedOnContext()Z
.end method

.method public abstract greylist leaudioVolumeChangeOnRingtoneFix()Z
.end method

.method public abstract greylist loadDidConfigFromSysprops()Z
.end method

.method public abstract greylist mapLimitNotification()Z
.end method

.method public abstract greylist metadataApiInactiveAudioDeviceUponConnection()Z
.end method

.method public abstract greylist mfiHasUuid()Z
.end method

.method public abstract greylist nrpaNonConnectableAdv()Z
.end method

.method public abstract greylist oppFixMultipleNotificationsIssues()Z
.end method

.method public abstract greylist oppServiceFixIndexOutOfBoundsExceptionInUpdateThread()Z
.end method

.method public abstract greylist oppStartActivityDirectlyFromNotification()Z
.end method

.method public abstract greylist phyToNative()Z
.end method

.method public abstract greylist pretendNetworkService()Z
.end method

.method public abstract greylist removeBondWithAddressMap()Z
.end method

.method public abstract greylist reportVscDataFromTheGdController()Z
.end method

.method public abstract greylist resetPairingOnlyForRelatedServiceDiscovery()Z
.end method

.method public abstract greylist retryEscoWithZeroRetransmissionEffort()Z
.end method

.method public abstract greylist rfcommAlwaysUseMitm()Z
.end method

.method public abstract greylist rnrCancelBeforeEventRace()Z
.end method

.method public abstract greylist rnrPresentDuringServiceDiscovery()Z
.end method

.method public abstract greylist runBleAudioTicksInWorkerThread()Z
.end method

.method public abstract greylist scanManagerRefactor()Z
.end method

.method public abstract greylist scanTimeoutReset()Z
.end method

.method public abstract greylist settingsCanControlHapPreset()Z
.end method

.method public abstract greylist skipUnknownRobustCaching()Z
.end method

.method public abstract greylist stackSdpDetectNilPropertyType()Z
.end method

.method public abstract greylist supportExclusiveManager()Z
.end method

.method public abstract greylist supportMetadataDeviceTypesApis()Z
.end method

.method public abstract greylist synchronousBtaSec()Z
.end method

.method public abstract greylist systemServerMessenger()Z
.end method

.method public abstract greylist unixFileSocketCreationFailure()Z
.end method

.method public abstract greylist useDspCodecWhenControllerDoesNotSupport()Z
.end method

.method public abstract greylist useEntireMessageHandle()Z
.end method

.method public abstract greylist useLeShimConnectionMapGuard()Z
.end method

.method public abstract greylist useNewAirplaneMode()Z
.end method

.method public abstract greylist useNewSatelliteMode()Z
.end method

.method public abstract greylist vcpMuteUnmute()Z
.end method
