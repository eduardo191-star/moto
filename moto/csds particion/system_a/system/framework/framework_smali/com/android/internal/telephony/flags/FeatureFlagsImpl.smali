.class public final Lcom/android/internal/telephony/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/internal/telephony/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public greylist addAnomalyWhenNotifyConfigChangedWithInvalidPhone()Z
    .registers 2

    .line 10
    const/4 v0, 0x1

    return v0
.end method

.method public greylist addRatRelatedSuggestedActionToImsRegistration()Z
    .registers 2

    .line 17
    const/4 v0, 0x0

    return v0
.end method

.method public greylist allowMmtelInNonVops()Z
    .registers 2

    .line 24
    const/4 v0, 0x1

    return v0
.end method

.method public greylist answerAudioOnlyWhenAnsweringViaMmiCode()Z
    .registers 2

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public greylist apDomainSelectionEnabled()Z
    .registers 2

    .line 38
    const/4 v0, 0x0

    return v0
.end method

.method public greylist apnSettingFieldSupportFlag()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public greylist autoDataSwitchAllowRoaming()Z
    .registers 2

    .line 52
    const/4 v0, 0x1

    return v0
.end method

.method public greylist autoDataSwitchUsesDataEnabled()Z
    .registers 2

    .line 59
    const/4 v0, 0x1

    return v0
.end method

.method public greylist backupAndRestoreForEnable2g()Z
    .registers 2

    .line 66
    const/4 v0, 0x1

    return v0
.end method

.method public greylist callExtraForNonHoldSupportedCarriers()Z
    .registers 2

    .line 73
    const/4 v0, 0x1

    return v0
.end method

.method public greylist carrierEnabledSatelliteFlag()Z
    .registers 2

    .line 80
    const/4 v0, 0x1

    return v0
.end method

.method public greylist carrierRestrictionRulesEnhancement()Z
    .registers 2

    .line 87
    const/4 v0, 0x1

    return v0
.end method

.method public greylist carrierRestrictionStatus()Z
    .registers 2

    .line 94
    const/4 v0, 0x0

    return v0
.end method

.method public greylist changeMethodOfObtainingImsRegistrationRadioTech()Z
    .registers 2

    .line 101
    const/4 v0, 0x1

    return v0
.end method

.method public greylist cleanupOpenLogicalChannelRecordOnDispose()Z
    .registers 2

    .line 108
    const/4 v0, 0x1

    return v0
.end method

.method public greylist clearCachedImsPhoneNumberWhenDeviceLostImsRegistration()Z
    .registers 2

    .line 115
    const/4 v0, 0x1

    return v0
.end method

.method public greylist combineRilDeathHandle()Z
    .registers 2

    .line 122
    const/4 v0, 0x1

    return v0
.end method

.method public greylist conferenceHoldUnholdChangedToSendMessage()Z
    .registers 2

    .line 129
    const/4 v0, 0x1

    return v0
.end method

.method public greylist dataCallSessionStatsCapturesCrossSimCalling()Z
    .registers 2

    .line 136
    const/4 v0, 0x1

    return v0
.end method

.method public greylist dataOnlyCellularService()Z
    .registers 2

    .line 143
    const/4 v0, 0x1

    return v0
.end method

.method public greylist dataOnlyServiceAllowEmergencyCallOnly()Z
    .registers 2

    .line 150
    const/4 v0, 0x1

    return v0
.end method

.method public greylist dataRatMetricEnabled()Z
    .registers 2

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method public greylist dismissNetworkSelectionNotificationOnSimDisable()Z
    .registers 2

    .line 164
    const/4 v0, 0x1

    return v0
.end method

.method public greylist doNotOverridePreciseLabel()Z
    .registers 2

    .line 171
    const/4 v0, 0x1

    return v0
.end method

.method public greylist domainSelectionMetricsEnabled()Z
    .registers 2

    .line 178
    const/4 v0, 0x0

    return v0
.end method

.method public greylist dsrsDiagnosticsEnabled()Z
    .registers 2

    .line 185
    const/4 v0, 0x1

    return v0
.end method

.method public greylist emergencyRegistrationState()Z
    .registers 2

    .line 192
    const/4 v0, 0x0

    return v0
.end method

.method public greylist enableAeadAlgorithms()Z
    .registers 2

    .line 199
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableCarrierConfigN1ControlAttempt2()Z
    .registers 2

    .line 206
    const/4 v0, 0x0

    return v0
.end method

.method public greylist enableIdentifierDisclosureTransparency()Z
    .registers 2

    .line 213
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableIdentifierDisclosureTransparencyUnsolEvents()Z
    .registers 2

    .line 220
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableModemCipherTransparency()Z
    .registers 2

    .line 227
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableModemCipherTransparencyUnsolEvents()Z
    .registers 2

    .line 234
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableMultipleSaProposals()Z
    .registers 2

    .line 241
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableSipSubscribeRetry()Z
    .registers 2

    .line 248
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableTelephonyAnalytics()Z
    .registers 2

    .line 255
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableWpsCheckApiFlag()Z
    .registers 2

    .line 262
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enforceSubscriptionUserFilter()Z
    .registers 2

    .line 269
    const/4 v0, 0x0

    return v0
.end method

.method public greylist enforceTelephonyFeatureMapping()Z
    .registers 2

    .line 276
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enforceTelephonyFeatureMappingForPublicApis()Z
    .registers 2

    .line 283
    const/4 v0, 0x1

    return v0
.end method

.method public greylist ensureAccessToCallSettingsIsRestricted()Z
    .registers 2

    .line 290
    const/4 v0, 0x0

    return v0
.end method

.method public greylist esimAvailableMemory()Z
    .registers 2

    .line 297
    const/4 v0, 0x1

    return v0
.end method

.method public greylist esimBootstrapProvisioningFlag()Z
    .registers 2

    .line 304
    const/4 v0, 0x1

    return v0
.end method

.method public greylist fixCrashOnGettingConfigWhenPhoneIsGone()Z
    .registers 2

    .line 311
    const/4 v0, 0x1

    return v0
.end method

.method public greylist forceIwlanMms()Z
    .registers 2

    .line 318
    const/4 v0, 0x1

    return v0
.end method

.method public greylist hidePrefer3gItem()Z
    .registers 2

    .line 325
    const/4 v0, 0x1

    return v0
.end method

.method public greylist hidePreinstalledCarrierAppAtMostOnce()Z
    .registers 2

    .line 332
    const/4 v0, 0x1

    return v0
.end method

.method public greylist hideRoamingIcon()Z
    .registers 2

    .line 339
    const/4 v0, 0x1

    return v0
.end method

.method public greylist ignoreAlreadyTerminatedIncomingCallBeforeRegisteringListener()Z
    .registers 2

    .line 346
    const/4 v0, 0x1

    return v0
.end method

.method public greylist ignoreExistingNetworksForInternetAllowedChecking()Z
    .registers 2

    .line 353
    const/4 v0, 0x1

    return v0
.end method

.method public greylist imsiKeyRetryDownloadOnPhoneUnlock()Z
    .registers 2

    .line 360
    const/4 v0, 0x1

    return v0
.end method

.method public greylist keepEmptyRequestsNetwork()Z
    .registers 2

    .line 367
    const/4 v0, 0x1

    return v0
.end method

.method public greylist logMmsSmsDatabaseAccessInfo()Z
    .registers 2

    .line 374
    const/4 v0, 0x1

    return v0
.end method

.method public greylist meteredEmbbUrlcc()Z
    .registers 2

    .line 381
    const/4 v0, 0x1

    return v0
.end method

.method public greylist minimalTelephonyCdmCheck()Z
    .registers 2

    .line 388
    const/4 v0, 0x1

    return v0
.end method

.method public greylist minimalTelephonyManagersConditionalOnFeatures()Z
    .registers 2

    .line 395
    const/4 v0, 0x1

    return v0
.end method

.method public greylist mmsDisabledError()Z
    .registers 2

    .line 402
    const/4 v0, 0x1

    return v0
.end method

.method public greylist mmsGetApnFromPdsc()Z
    .registers 2

    .line 409
    const/4 v0, 0x0

    return v0
.end method

.method public greylist networkRegistrationInfoRejectCause()Z
    .registers 2

    .line 416
    const/4 v0, 0x1

    return v0
.end method

.method public greylist networkValidation()Z
    .registers 2

    .line 423
    const/4 v0, 0x1

    return v0
.end method

.method public greylist notifyDataActivityChangedWithSlot()Z
    .registers 2

    .line 430
    const/4 v0, 0x1

    return v0
.end method

.method public greylist notifyInitialImsProvisioningStatus()Z
    .registers 2

    .line 437
    const/4 v0, 0x1

    return v0
.end method

.method public greylist oemEnabledSatelliteFlag()Z
    .registers 2

    .line 444
    const/4 v0, 0x1

    return v0
.end method

.method public greylist preventInvocationRepeatOfRilCallWhenDeviceDoesNotSupportVoice()Z
    .registers 2

    .line 451
    const/4 v0, 0x1

    return v0
.end method

.method public greylist preventSystemServerAndPhoneDeadlock()Z
    .registers 2

    .line 458
    const/4 v0, 0x1

    return v0
.end method

.method public greylist reconnectQualifiedNetwork()Z
    .registers 2

    .line 465
    const/4 v0, 0x1

    return v0
.end method

.method public greylist refinePreferredDataProfileSelection()Z
    .registers 2

    .line 472
    const/4 v0, 0x1

    return v0
.end method

.method public greylist relaxHoTeardown()Z
    .registers 2

    .line 479
    const/4 v0, 0x1

    return v0
.end method

.method public greylist removeCountryCodeFromLocalSingaporeCalls()Z
    .registers 2

    .line 486
    const/4 v0, 0x1

    return v0
.end method

.method public greylist reorganizeRoamingNotification()Z
    .registers 2

    .line 493
    const/4 v0, 0x1

    return v0
.end method

.method public greylist resetMobileNetworkSettings()Z
    .registers 2

    .line 500
    const/4 v0, 0x1

    return v0
.end method

.method public greylist resetPrimarySimDefaultValues()Z
    .registers 2

    .line 507
    const/4 v0, 0x0

    return v0
.end method

.method public greylist roamingNotificationForSingleDataNetwork()Z
    .registers 2

    .line 514
    const/4 v0, 0x1

    return v0
.end method

.method public greylist saferGetPhoneNumber()Z
    .registers 2

    .line 521
    const/4 v0, 0x0

    return v0
.end method

.method public greylist satelliteInternet()Z
    .registers 2

    .line 528
    const/4 v0, 0x1

    return v0
.end method

.method public greylist satellitePersistentLogging()Z
    .registers 2

    .line 535
    const/4 v0, 0x0

    return v0
.end method

.method public greylist setCarrierRestrictionStatus()Z
    .registers 2

    .line 542
    const/4 v0, 0x0

    return v0
.end method

.method public greylist setNoReplyTimerForCfnry()Z
    .registers 2

    .line 549
    const/4 v0, 0x1

    return v0
.end method

.method public greylist setNumberOfSimForImsEnable()Z
    .registers 2

    .line 556
    const/4 v0, 0x1

    return v0
.end method

.method public greylist showCallFailNotificationFor2gToggle()Z
    .registers 2

    .line 563
    const/4 v0, 0x1

    return v0
.end method

.method public greylist showCallIdAndCallWaitingInAdditionalSettingsMenu()Z
    .registers 2

    .line 570
    const/4 v0, 0x1

    return v0
.end method

.method public greylist simultaneousCallingIndications()Z
    .registers 2

    .line 577
    const/4 v0, 0x1

    return v0
.end method

.method public greylist slicingAdditionalErrorCodes()Z
    .registers 2

    .line 584
    const/4 v0, 0x1

    return v0
.end method

.method public greylist smsDomainSelectionEnabled()Z
    .registers 2

    .line 591
    const/4 v0, 0x1

    return v0
.end method

.method public greylist stopSpammingEmergencyNotification()Z
    .registers 2

    .line 598
    const/4 v0, 0x0

    return v0
.end method

.method public greylist subscriptionUserAssociationQuery()Z
    .registers 2

    .line 605
    const/4 v0, 0x0

    return v0
.end method

.method public greylist supportNrSaRrcIdle()Z
    .registers 2

    .line 612
    const/4 v0, 0x1

    return v0
.end method

.method public greylist supportPsimToEsimConversion()Z
    .registers 2

    .line 619
    const/4 v0, 0x1

    return v0
.end method

.method public greylist terminateActiveVideoCallWhenAcceptingSecondVideoCallAsAudioOnly()Z
    .registers 2

    .line 626
    const/4 v0, 0x1

    return v0
.end method

.method public greylist unregisterSmsBroadcastReceiverFromCatService()Z
    .registers 2

    .line 633
    const/4 v0, 0x0

    return v0
.end method

.method public greylist unthrottleCheckTransport()Z
    .registers 2

    .line 640
    const/4 v0, 0x1

    return v0
.end method

.method public greylist updateImsServiceByGatheringProvisioningChanges()Z
    .registers 2

    .line 647
    const/4 v0, 0x1

    return v0
.end method

.method public greylist updateRoamingStateToSetWfcMode()Z
    .registers 2

    .line 654
    const/4 v0, 0x1

    return v0
.end method

.method public greylist useAlarmCallback()Z
    .registers 2

    .line 661
    const/4 v0, 0x1

    return v0
.end method

.method public greylist useAospDomainSelectionService()Z
    .registers 2

    .line 668
    const/4 v0, 0x0

    return v0
.end method

.method public greylist useOemDomainSelectionService()Z
    .registers 2

    .line 675
    const/4 v0, 0x1

    return v0
.end method

.method public greylist useRelaxedIdMatch()Z
    .registers 2

    .line 682
    const/4 v0, 0x1

    return v0
.end method

.method public greylist vonrEnabledMetric()Z
    .registers 2

    .line 689
    const/4 v0, 0x1

    return v0
.end method

.method public greylist workProfileApiSplit()Z
    .registers 2

    .line 696
    const/4 v0, 0x0

    return v0
.end method
